package controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/logout")
public class LogoutController extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
            
        // 1. Lấy session hiện tại (truyền false để không tạo session mới nếu chưa có)
        HttpSession session = request.getSession(false);
        
        if (session != null) {
            // 2. Hủy toàn bộ session (xóa sạch mọi dữ liệu đăng nhập)
            session.invalidate();
            
            // Cách khác: Nếu chỉ muốn xóa đúng tên biến chứa User, bạn có thể dùng:
            // session.removeAttribute("USER_MODEL"); 
        }
        
        // 3. Đá người dùng về lại trang đăng nhập (hoặc trang chủ)
        response.sendRedirect(request.getContextPath() + "/login"); 
    }
}