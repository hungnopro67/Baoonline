package utils; // Đã đổi thành utils theo đúng thư mục của bạn

import entity.User;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

// Bác bảo vệ sẽ chặn tất cả các link Servlet có chữ /admin/ 
// VÀ chặn luôn cả việc người ta gõ trực tiếp link đuôi .jsp trong thư mục /views/admin/
@WebFilter(urlPatterns = {"/admin/*", "/views/admin/*"})
public class AuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
            
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;
        
        // Ngoại lệ: Nếu người ta đang truy cập vào đúng file login.jsp thì phải mở cửa cho họ vào đăng nhập
        String uri = req.getRequestURI();
        if (uri.contains("login.jsp")) {
            chain.doFilter(request, response);
            return;
        }

        // Kiểm tra xem đã đăng nhập chưa (Tìm thẻ USER_MODEL trong Session)
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("USER_MODEL");

        if (user == null) {
            // CHƯA ĐĂNG NHẬP: Bắt cổ đá về trang Đăng nhập ngay lập tức
            resp.sendRedirect(req.getContextPath() + "/login");
        } else {
            // ĐÃ ĐĂNG NHẬP: Cho phép đi tiếp vào trang quản trị
            chain.doFilter(request, response);
        }
    }
}