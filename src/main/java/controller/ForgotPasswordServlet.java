package controller;

import dao.UserDAO;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/forgot-password")
public class ForgotPasswordServlet extends HttpServlet {
    UserDAO dao = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/views/user/forgot-password.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String username = req.getParameter("username");
        String email = req.getParameter("email");

        User user = dao.selectByUsername(username);

        // Kiểm tra xem user có tồn tại và email có khớp không
        if (user != null && email.equals(user.getEmail())) {
            // Đặt lại mật khẩu thành 123456
            dao.changePassword(user.getId(), "123456");
            req.setAttribute("success", "Mật khẩu của bạn đã được reset về: 123456. Vui lòng đăng nhập và đổi lại mật khẩu!");
        } else {
            req.setAttribute("msg", "Tên đăng nhập hoặc Email không tồn tại trong hệ thống!");
        }
        
        req.getRequestDispatcher("/views/user/forgot-password.jsp").forward(req, resp);
    }
}