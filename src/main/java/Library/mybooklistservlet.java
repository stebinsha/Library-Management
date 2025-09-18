package Library;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/mybooklistservlet")
public class mybooklistservlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
 
        if (session == null || session.getAttribute("userid") == null) {
            response.sendRedirect("UserLogin.html"); 
            return;
        }

        int userid = (Integer) session.getAttribute("userid");

        issueDao dao = new issueDao();
        try {
             
            List<issuedmodel> bookIssues = dao.getdetails(userid);
 
            request.setAttribute("bookIssues", bookIssues);
 
            request.getRequestDispatcher("mybooklist.jsp").forward(request, response);

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response); 
    }
}
