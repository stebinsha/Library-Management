package Library;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.time.LocalDate;
import java.util.List;

@WebServlet("/issueservlet")
public class issueservlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int bookid = Integer.parseInt(request.getParameter("bookid"));
        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("userid") == null) {
            response.sendRedirect("UserLogin.html");
            return;
        }

        int userid = (Integer) session.getAttribute("userid");

        issuemodel model = new issuemodel();
        model.setUserid(userid);
        model.setBookid(bookid);
        model.setIssueDate(LocalDate.now());
        model.setReturnDate(LocalDate.now().plusDays(6));

        issueDao dao = new issueDao();
        try {
            int row = dao.insertdata(model);
            if (row > 0) {
               DbConnection db = new DbConnection();
                    PreparedStatement ps = db.prepareStatement(
                            "UPDATE books SET issued = TRUE WHERE id = ?");
                    ps.setInt(1, bookid);
                    ps.executeUpdate();
                    List<issuedmodel> bookIssues = dao.getdetails(userid);
                    if (!bookIssues.isEmpty()) {
                        issuedmodel issued = bookIssues.get(0);  
                        request.setAttribute("bookIssued", true);
                        request.setAttribute("bookId", issued.getBook());
                        request.setAttribute("issueDate", issued.getIssue());
                        request.setAttribute("returnDate", issued.getIssue());
                    }

                    request.setAttribute("bookIssues", bookIssues);
                    response.sendRedirect( "mybooklistservlet");

            }
               
             else {
                request.setAttribute("error", "Failed to issue the book.");
                request.getRequestDispatcher("booklist.jsp").forward(request, response);
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            throw new ServletException(e);
        }
    }
}
