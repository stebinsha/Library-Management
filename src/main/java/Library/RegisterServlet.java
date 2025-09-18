package Library;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

/**
 * Servlet implementation class RegisterServlet
 */
@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public RegisterServlet() {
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
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
	 	
		String username=request.getParameter("username");
		String email=request.getParameter("email");
		String pass=request.getParameter("password");
		UserModel model=new UserModel();
		model.setUsername(username);
		model.setEmail(email);
		model.setPassword(pass);
		
		RegisterDao dao=new RegisterDao();
		try {
		if(dao.isuserexist(username, email, pass)) {
			request.setAttribute("error","UserName or Email already exist");
			request.getRequestDispatcher("userexist.jsp").forward(request, response);
		}
		else {
			request.setAttribute("registermodel",model);
			request.getRequestDispatcher("displayreg.jsp").include(request, response);
			dao.insertdata(model);
		}
		} catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
		
	}

}
