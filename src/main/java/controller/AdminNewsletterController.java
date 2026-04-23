package controller;

import java.io.IOException;
import dao.NewsletterDAO;
import entity.Newsletter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import org.apache.commons.beanutils.BeanUtils;

@WebServlet("/admin/newsletters")
public class AdminNewsletterController extends HttpServlet {
    NewsletterDAO dao = new NewsletterDAO();

    @Override
    protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("btnAction");
        Newsletter form = new Newsletter();

        try {
            if ("edit".equals(action)) {
                form = dao.selectById(req.getParameter("email"));
            } else if ("create".equals(action) || "update".equals(action)) {
                BeanUtils.populate(form, req.getParameterMap());
                // Nếu checkbox không được tích, request sẽ không gửi param 'enabled', ta phải set thủ công
                if (req.getParameter("enabled") == null) form.setEnabled(false);
                
                if ("create".equals(action)) dao.insert(form);
                else dao.update(form);
                form = new Newsletter();
            } else if ("delete".equals(action)) {
                dao.delete(req.getParameter("email"));
            }
        } catch (Exception e) { e.printStackTrace(); }

        req.setAttribute("form", form);
        req.setAttribute("list", dao.selectAll());
        req.getRequestDispatcher("/views/admin/newsletter-crud.jsp").forward(req, resp);
    }
}