package controller;

import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import java.util.List;

import dao.CategoryDAO;
import dao.NewsDAO;
import entity.News;
import entity.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import org.apache.commons.beanutils.BeanUtils;

@MultipartConfig // Bắt buộc phải có dòng này để form upload được ảnh
@WebServlet("/admin/news")
public class AdminNewsController extends HttpServlet {
    NewsDAO nDao = new NewsDAO();
    CategoryDAO cDao = new CategoryDAO();

    @Override
    protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // 1. Lấy thông tin người dùng từ Session 
        // (Đoạn này đã xóa code đá văng vì mình đã có AuthFilter đứng canh cổng rồi)
        User user = (User) req.getSession().getAttribute("USER_MODEL");

        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");

        String action = req.getParameter("btnAction");
        News form = new News();

        // 2. Xử lý các nút: Thêm, Sửa, Xóa
        try {
            if ("edit".equals(action)) {
                form = nDao.selectById(Integer.parseInt(req.getParameter("id")));
            } else if ("create".equals(action) || "update".equals(action)) {
                // Ép dữ liệu từ form HTML vào object News
                try {
                    BeanUtils.populate(form, req.getParameterMap());
                } catch (Exception ignored) {}
                
                // -----------------------------------------------------
                // XỬ LÝ FILE ẢNH (ĐÃ FIX LỖI VỠ ẢNH BẰNG part.write)
                // -----------------------------------------------------
                Part part = req.getPart("image_file");
                if (part != null && part.getSize() > 0) {
                    // Lấy tên ảnh
                    String fileName = Paths.get(part.getSubmittedFileName()).getFileName().toString();
                    form.setImage(fileName);
                    
                    // Lấy đường dẫn thực tế của thư mục chứa ảnh trên Server Tomcat
                    String realPath = req.getServletContext().getRealPath("/assets/images");
                    File dir = new File(realPath);
                    if (!dir.exists()) {
                        dir.mkdirs(); // Tạo thư mục nếu chưa có
                    }
                    
                    // Lưu file vật lý vào ổ cứng (Lệnh quan trọng nhất)
                    part.write(realPath + File.separator + fileName);
                } else {
                    // Nếu không chọn ảnh mới thì giữ nguyên tên ảnh cũ
                    form.setImage(req.getParameter("image")); 
                }
                // -----------------------------------------------------

                // Gắn tác giả là ID của người đang đăng nhập
                form.setAuthor(user.getId()); 
                
                // Lưu vào Database
                if ("create".equals(action)) {
                    form.setViewCount(0); // Tin mới mặc định 0 view
                    nDao.insert(form);
                } else {
                    nDao.update(form);
                }
                form = new News(); // Xóa sạch form sau khi làm xong
            } else if ("delete".equals(action)) {
                nDao.delete(Integer.parseInt(req.getParameter("id")));
            }
        } catch (Exception e) { 
            e.printStackTrace(); 
        }

        // 3. Phân Quyền Đổ Dữ Liệu Ra Bảng
        List<News> list;
        if (user.isRole()) { 
            // Nếu Role = true (Admin) => Quét toàn bộ bảng News
            list = nDao.selectAll(); 
        } else {
            // Nếu Role = false (Phóng viên) => Chỉ quét bài của ông Phóng viên đó
            list = nDao.selectByAuthor(user.getId()); 
        }
        
        // 4. Gửi dữ liệu ra giao diện
        req.setAttribute("form", form);
        req.setAttribute("myNews", list);
        req.setAttribute("categories", cDao.selectAll());
        
        req.getRequestDispatcher("/views/admin/news-crud.jsp").forward(req, resp);
    }
}