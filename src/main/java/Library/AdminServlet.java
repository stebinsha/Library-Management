package Library;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/adminservlet")
public class AdminServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        String uname = request.getParameter("username");
        String pass = request.getParameter("password");

        if ("admin".equals(uname) && "1234".equals(pass)) {
            AdminModel admodel = new AdminModel();
            admodel.setUsername(uname);
            admodel.setPassword(pass);

            request.setAttribute("adminmodel", admodel);
            request.getRequestDispatcher("adminhome.jsp").forward(request, response);
        } else {
            request.setAttribute("error", "Invalid Admin Credentials");
            request.getRequestDispatcher("AdminLogin.html").forward(request, response);
        }
    }
}
