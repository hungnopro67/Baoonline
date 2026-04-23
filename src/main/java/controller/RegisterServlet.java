package controller;

import dao.UserDAO;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.text.SimpleDateFormat;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    UserDAO dao = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/views/user/register.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String username = req.getParameter("username");
        String email = req.getParameter("email");
        
        // Kiểm tra xem Username đã có ai xài chưa
        if (dao.selectByUsername(username) != null) {
            req.setAttribute("msg", "Tên đăng nhập này đã có người sử dụng!");
            req.getRequestDispatcher("/views/user/register.jsp").forward(req, resp);
            return;
        }

        try {
            User newUser = new User();
            newUser.setUsername(username);
            newUser.setPassword(req.getParameter("password"));
            newUser.setFullname(req.getParameter("fullname"));
            newUser.setEmail(email);
            
            // ================= BỔ SUNG LẤY DỮ LIỆU MỚI =================
            
            // 1. Lấy Giới tính
            newUser.setGender(req.getParameter("gender"));
            
            // 2. Lấy và ép kiểu Ngày sinh từ yyyy-MM-dd sang java.util.Date
            String birthdayStr = req.getParameter("birthday");
            if (birthdayStr != null && !birthdayStr.isEmpty()) {
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                newUser.setBirthday(sdf.parse(birthdayStr));
            }
            
            // ==========================================================

            newUser.setRole(false); // Mặc định đăng ký xong là user thường/phóng viên

            dao.insert(newUser);
            req.getSession().setAttribute("msg", "Đăng ký thành công! Vui lòng đăng nhập.");
            resp.sendRedirect(req.getContextPath() + "/login");
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("msg", "Lỗi hệ thống, vui lòng kiểm tra lại thông tin!");
            req.getRequestDispatcher("/views/user/register.jsp").forward(req, resp);
        }
    }
}