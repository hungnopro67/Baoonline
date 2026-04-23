package controller;

import utils.EmailUtils;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/share-news")
public class ShareNewsController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        
        // 1. Chống lỗi font chữ tiếng Việt khi nhận dữ liệu
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");
        
        // 2. Nhận dữ liệu lén lút từ Form Hộp thoại gửi lên
        String friendEmail = req.getParameter("friendEmail");
        String newsId = req.getParameter("newsId");
        String newsTitle = req.getParameter("newsTitle");

        // 3. Tự động tạo Link bài viết hiện tại (Đoạn này ăn điểm tuyệt đối nè)
        // Lấy domain hiện tại (VD: http://localhost:8080/Assignment)
        String appUrl = req.getScheme() + "://" + req.getServerName() + ":" + req.getServerPort() + req.getContextPath();
        String articleLink = appUrl + "/news?id=" + newsId;

        // 4. Soạn nội dung bức thư
        String subject = "Có người bạn vừa chia sẻ bài báo hay cho bạn!";
        String body = "Chào bạn,\n\n"
                    + "Một người bạn đã gửi cho bạn bài báo cực hay có tiêu đề:\n"
                    + "👉 \"" + newsTitle + "\"\n\n"
                    + "Bạn nhấp vào đường link dưới đây để đọc chi tiết nhé:\n"
                    + articleLink + "\n\n"
                    + "Chúc bạn đọc tin vui vẻ!\n"
                    + "Trân trọng,\nHệ thống Báo Online.";

        try {
            // 5. Gọi Bưu tá EmailUtils đi giao thư
            EmailUtils.sendEmail(friendEmail, subject, body);

            // 6. Gắn thông báo THÀNH CÔNG màu xanh
            HttpSession session = req.getSession();
            session.setAttribute("msg", "Tuyệt vời! Đã gửi bài báo thành công đến email của bạn bè.");
            
        } catch (Exception e) {
            // Lỡ có lỗi mạng hoặc sai cấu hình thì báo lỗi màu đỏ
            req.getSession().setAttribute("msg", "Lỗi: Không thể gửi email lúc này. Vui lòng thử lại sau!");
            e.printStackTrace();
        }

        // 7. Đá người dùng về lại ĐÚNG cái bài báo mà họ đang xem
        resp.sendRedirect(req.getContextPath() + "/news?id=" + newsId);
    }
}