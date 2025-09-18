package Library;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * Servlet implementation class updatebooklist
 */
@WebServlet("/updatebooklist")
public class updatebooklist extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public updatebooklist() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	 
	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		 
		 int bookId = Integer.parseInt(request.getParameter("bookid"));
	        String status = request.getParameter("status");

	        BookDao dao = new BookDao();
	        try {
	            dao.updateBookStatus(bookId, status);
	            response.sendRedirect("adminbooklist");  
	        } catch (Exception e) {
	            throw new ServletException(e);
	        }
	    }

}
