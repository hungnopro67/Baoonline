package controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import dao.CategoryDAO;
import dao.NewsDAO;
import dao.CommentDAO; // Thêm cái này
import entity.Comment; // Thêm cái này
import entity.News;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/news")
public class NewsServlet extends HttpServlet {
    NewsDAO dao = new NewsDAO();
    CategoryDAO cDao = new CategoryDAO();
    CommentDAO cmtDao = new CommentDAO(); // Khởi tạo để lấy bình luận

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // --- Đổ dữ liệu chung cho Header & Sidebar ---
        req.setAttribute("categories", cDao.selectAll());
        req.setAttribute("topNews", dao.selectTop5());

        String id = req.getParameter("id");
        String categoryId = req.getParameter("category");
        String keyword = req.getParameter("keyword");

        // 1. XỬ LÝ XEM CHI TIẾT BÀI VIẾT
        if (id != null && !id.isEmpty()) {
            int newsId = Integer.parseInt(id);
            News item = dao.selectById(newsId);
            
            if (item != null) {
                // Tăng lượt xem (Dùng hàm updateViewCount cho nhanh và chuẩn)
                dao.updateViewCount(newsId); 
                item.setViewCount(item.getViewCount() + 1); // Cập nhật để hiển thị lên JSP ngay

                // --- Xử lý Lịch sử xem (Session) ---
                HttpSession session = req.getSession();
                List<News> history = (List<News>) session.getAttribute("history");
                if (history == null) history = new ArrayList<>();
                
                // Xóa nếu đã tồn tại để đưa lên đầu danh sách
                history.removeIf(n -> n.getId() == item.getId());
                history.add(0, item);
                if (history.size() > 5) history.remove(5);
                session.setAttribute("history", history);

                // --- Lấy danh sách bình luận của bài báo này ---
                List<Comment> listCmt = cmtDao.selectByNewsId(newsId);
                req.setAttribute("comments", listCmt);

                req.setAttribute("item", item);
                req.setAttribute("relatedNews", dao.selectByCategory(item.getCategoryId()));
                
                // Chuyển hướng sang trang CHI TIẾT
                req.getRequestDispatcher("/views/user/news-detail.jsp").forward(req, resp);
            } else {
                resp.sendRedirect("home");
            }
        } 
        // 2. XỬ LÝ TÌM KIẾM, LỌC LOẠI TIN HOẶC XEM DANH SÁCH
        else {
            List<News> list;
            if (keyword != null && !keyword.isEmpty()) {
                list = dao.searchByTitle(keyword);
                req.setAttribute("title", "Kết quả tìm kiếm cho: " + keyword);
            } else if (categoryId != null && !categoryId.isEmpty()) {
                list = dao.selectByCategory(categoryId);
                req.setAttribute("title", "Chuyên mục: " + categoryId);
            } else {
                list = dao.selectAll();
                req.setAttribute("title", "Tất cả tin tức");
            }
            req.setAttribute("list", list);
            
            // Chuyển hướng sang trang DANH SÁCH (news-list.jsp)
            req.getRequestDispatcher("/views/user/news-list.jsp").forward(req, resp);
        }
    }
}