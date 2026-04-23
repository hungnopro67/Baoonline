package controller;

import java.io.IOException;
import dao.UserDAO;
import entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import org.apache.commons.beanutils.BeanUtils;

@WebServlet("/admin/users")
public class AdminUserController extends HttpServlet {
    UserDAO dao = new UserDAO();

    @Override
    protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("btnAction");
        User form = new User();

        try {
            if ("edit".equals(action)) {
                form = dao.selectById(Integer.parseInt(req.getParameter("id")));
            } else if ("create".equals(action) || "update".equals(action)) {
                BeanUtils.populate(form, req.getParameterMap());
                if ("create".equals(action)) dao.insert(form);
                else dao.update(form);
                form = new User();
            } else if ("delete".equals(action)) {
                dao.delete(Integer.parseInt(req.getParameter("id")));
            }
        } catch (Exception e) { e.printStackTrace(); }

        req.setAttribute("form", form);
        req.setAttribute("list", dao.selectAll());
        req.getRequestDispatcher("/views/admin/user-crud.jsp").forward(req, resp);
    }
}