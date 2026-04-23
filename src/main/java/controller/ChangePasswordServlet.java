package controller;

import dao.UserDAO;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/change-password")
public class ChangePasswordServlet extends HttpServlet {
    UserDAO dao = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        if (req.getSession().getAttribute("USER_MODEL") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        req.getRequestDispatcher("/views/user/change-password.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("USER_MODEL");
        
        String oldPass = req.getParameter("oldPassword");
        String newPass = req.getParameter("newPassword");
        String confirmPass = req.getParameter("confirmPassword");

        if (!user.getPassword().equals(oldPass)) {
            req.setAttribute("msg", "Mật khẩu cũ không chính xác!");
        } else if (!newPass.equals(confirmPass)) {
            req.setAttribute("msg", "Mật khẩu xác nhận không khớp!");
        } else {
            dao.changePassword(user.getId(), newPass);
            user.setPassword(newPass); // Cập nhật lại session
            req.setAttribute("success", "Đổi mật khẩu thành công!");
        }
        req.getRequestDispatcher("/views/user/change-password.jsp").forward(req, resp);
    }
}