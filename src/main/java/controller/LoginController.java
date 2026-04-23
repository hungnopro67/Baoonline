package controller;

import java.io.IOException;
import dao.UserDAO;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/login")
public class LoginController extends HttpServlet {
    UserDAO dao = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Mở file giao diện login (Hưng kiểm tra lại đường dẫn nếu file login.jsp để chỗ khác nhé)
        req.getRequestDispatcher("/views/admin/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String username = req.getParameter("username"); 
        String password = req.getParameter("password");

        User user = dao.selectByUsername(username); 

        if (user != null && user.getPassword().equals(password)) {
            // Lưu Session
            req.getSession().setAttribute("USER_MODEL", user);
            // Đăng nhập thành công -> Vô thẳng trang quản lý tin
            resp.sendRedirect(req.getContextPath() + "/admin/news");
        } else {
            req.setAttribute("message", "Tên đăng nhập hoặc mật khẩu không đúng!");
            req.getRequestDispatcher("/views/admin/login.jsp").forward(req, resp);
        }
    }
}