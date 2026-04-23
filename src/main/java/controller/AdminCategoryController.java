package controller;

import java.io.IOException;
import dao.CategoryDAO;
import entity.Category;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import org.apache.commons.beanutils.BeanUtils;

@WebServlet("/admin/categories")
public class AdminCategoryController extends HttpServlet {
    CategoryDAO dao = new CategoryDAO();

    @Override
    protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("btnAction");
        Category form = new Category();

        try {
            if ("edit".equals(action)) {
                form = dao.selectById(req.getParameter("id"));
            } else if ("create".equals(action) || "update".equals(action)) {
                BeanUtils.populate(form, req.getParameterMap());
                if ("create".equals(action)) dao.insert(form);
                else dao.update(form);
                form = new Category(); // Reset form
            } else if ("delete".equals(action)) {
                dao.delete(req.getParameter("id"));
            }
        } catch (Exception e) { e.printStackTrace(); }

        req.setAttribute("form", form);
        req.setAttribute("list", dao.selectAll());
        req.getRequestDispatcher("/views/admin/category-crud.jsp").forward(req, resp);
    }
}