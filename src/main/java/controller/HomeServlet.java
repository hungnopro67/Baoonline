package controller;

import dao.CategoryDAO;
import dao.NewsDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/home")
public class HomeServlet extends HttpServlet {
    NewsDAO nDao = new NewsDAO();
    CategoryDAO cDao = new CategoryDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // 1. Đổ danh sách thể loại cho thanh Menu (Header)
        req.setAttribute("categories", cDao.selectAll());
        
        // 2. Đổ toàn bộ tin tức cho cột trái (Tin mới nhất)
        req.setAttribute("allNews", nDao.selectAll());
        
        // 3. Đổ 5 tin xem nhiều nhất cho cột phải (Tin xem nhiều nhất)
        // QUAN TRỌNG: Bạn phải thêm dòng này thì trang JSP mới thấy dữ liệu
        req.setAttribute("topNews", nDao.selectTop5());
        
        // Chuyển hướng về trang giao diện
        req.getRequestDispatcher("/views/user/home.jsp").forward(req, resp);
    }
}