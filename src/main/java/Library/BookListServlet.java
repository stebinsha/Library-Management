package Library;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/booklist")
public class BookListServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userid") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userid");

        BookDao dao = new BookDao();
        try {
            List<BookModel> bookList = dao.getAllBooksForUser(userId);
            request.setAttribute("bookList", bookList);
            request.getRequestDispatcher("booklist.jsp").forward(request, response);
        } catch (ClassNotFoundException | SQLException e) {
            throw new ServletException(e);
        }
    }
}
