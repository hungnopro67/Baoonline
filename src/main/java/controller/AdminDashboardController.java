package controller;

import dao.CategoryDAO;
import dao.NewsDAO;
import dao.NewsletterDAO;
import dao.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/admin/dashboard")
public class AdminDashboardController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        
        // Khởi tạo các DAO để lấy dữ liệu
        NewsDAO newsDao = new NewsDAO();
        UserDAO userDao = new UserDAO();
        CategoryDAO categoryDao = new CategoryDAO();
        NewsletterDAO newsletterDao = new NewsletterDAO();

        // Đếm số lượng để ném ra ngoài màn hình Dashboard
        req.setAttribute("totalNews", newsDao.selectAll().size());
        req.setAttribute("totalUsers", userDao.selectAll().size());
        req.setAttribute("totalCategories", categoryDao.selectAll().size());
        req.setAttribute("totalNewsletters", newsletterDao.selectAll().size());

        // Chuyển tiếp tới file giao diện JSP
        req.getRequestDispatcher("/views/admin/dashboard.jsp").forward(req, resp);
    }
}