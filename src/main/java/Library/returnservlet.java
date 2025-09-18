package Library;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.PreparedStatement;
import java.sql.SQLException;

/**
 * Servlet implementation class returnservlet
 */
@WebServlet("/returnservlet")
public class returnservlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public returnservlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) 
	        throws ServletException, IOException {
	    int issueId = Integer.parseInt(request.getParameter("issueid"));
	    int bookId = Integer.parseInt(request.getParameter("bookid"));
	    String status = request.getParameter("status");

	    try {
	        issueDao dao = new issueDao();
	        dao.updateIssueStatus(issueId, status);

	   
	        if ("RETURNED".equals(status)) {
	            dao.updateBookAvailability(bookId, true);
	        }

	        response.sendRedirect("adminissuelist");

	    } catch (Exception e) {
	        e.printStackTrace();
	        throw new ServletException(e);
	    }
	}

	}