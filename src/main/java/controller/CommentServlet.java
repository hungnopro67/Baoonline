package controller;

import dao.CommentDAO;
import entity.Comment;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/comment")
public class CommentServlet extends HttpServlet {
    
    CommentDAO cmtDao = new CommentDAO();

    // 1. XỬ LÝ XÓA BÌNH LUẬN (Dùng doGet)
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        String newsId = req.getParameter("newsId");
        
        if ("delete".equals(action)) {
            try {
                int id = Integer.parseInt(req.getParameter("id"));
                cmtDao.delete(id); // Gọi hàm xóa trong DAO
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        // Xóa xong thì quay lại trang chi tiết tin tức
        resp.sendRedirect(req.getContextPath() + "/news?id=" + newsId);
    }

    // 2. XỬ LÝ THÊM BÌNH LUẬN (Dùng doPost)
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");

        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("USER_MODEL");
        String newsIdStr = req.getParameter("newsId");
        String content = req.getParameter("content");

        try {
            int newsId = Integer.parseInt(newsIdStr);
            Comment cmt = new Comment();
            cmt.setNewsId(newsId);
            cmt.setContent(content);

            // LOGIC "THẢ CỬA": 
            // Nếu có đăng nhập thì lưu ID người dùng, nếu không thì để null (khách ẩn danh)
            if (user != null) {
                cmt.setUserId(user.getId());
            } else {
                cmt.setUserId(null); 
            }

            cmtDao.insert(cmt);
            
        } catch (Exception e) {
            e.printStackTrace();
        }

        resp.sendRedirect(req.getContextPath() + "/news?id=" + newsIdStr);
    }
}