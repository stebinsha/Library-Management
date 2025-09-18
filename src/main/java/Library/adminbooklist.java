package Library;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

/**
 * Servlet implementation class adminbooklist
 */
@WebServlet("/adminbooklist")
public class adminbooklist extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public adminbooklist() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		BookDao dao=new BookDao();
		 try {
	            List<BookModel> bookList = dao.getAllBooksForAdmin();
	            request.setAttribute("bookList", bookList);
	            request.getRequestDispatcher("adminbooklist.jsp").forward(request, response);
	        } catch (ClassNotFoundException | SQLException e) {
	            throw new ServletException(e);
	        }

	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
		String title=request.getParameter("title");
		String author=request.getParameter("author");
		String category=request.getParameter("category");
		BookModel model=new BookModel();
		model.setTitle(title);
		model.setAuthor(author);
		model.setCategory(category);
		BookDao dao=new BookDao();
		try {
			if(dao.BookExists(title)){
				request.setAttribute("error","Book already exixts.");
				request.getRequestDispatcher("bookexist.jsp").forward(request, response);
			}
			else {
				request.setAttribute("model",model);
				request.getRequestDispatcher("adminbooklist.jsp").include(request, response);
				dao.insertbook(model);
			}
			} catch (ClassNotFoundException | SQLException e) {
		 
				e.printStackTrace();
			}
	
	}

}
