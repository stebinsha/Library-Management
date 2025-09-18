package Library;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;

@WebServlet("/loginservlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String uname = request.getParameter("username");
        String pass = request.getParameter("password");

        UserDao dao = new UserDao();

        try {
            
            if (!dao.userExists(uname)) { 
            	 request.setAttribute("error", "❌ User not found. Please register first.");
                request.getRequestDispatcher("nonreigster.jsp").forward(request, response);
                return;
            }

            
            if (!dao.isUserValid(uname, pass)) {
                request.setAttribute("error", "❌ Incorrect password, please try again.");
                request.getRequestDispatcher("UserLogin.html").forward(request, response);
                return;
            }

            
            int userid = dao.retriveruserid(uname, pass);
            HttpSession session = request.getSession();
            session.setAttribute("userid", userid);
            session.setAttribute("username", uname);
            session.setAttribute("islogged", true);

            
            UserModel model = new UserModel();
            model.setUsername(uname);
            model.setPassword(pass);
            request.setAttribute("logmodel", model);

            
            issueDao issueDao = new issueDao();
            issueDao.getIssuedBook(userid).ifPresentOrElse(issued -> {
                request.setAttribute("bookIssued", true);
                request.setAttribute("bookId", issued.getBookid());
                request.setAttribute("issueDate", issued.getIssueDate());
                request.setAttribute("returnDate", issued.getReturnDate());
            }, () -> {
                request.setAttribute("bookIssued", false);
            });

              request.getRequestDispatcher("displaylog.jsp").forward(request, response);

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            response.getWriter().println("❌ Error during login: " + e.getMessage());
        }
    }
}
