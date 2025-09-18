package Library;

import java.sql.ResultSet;
import java.sql.SQLException;

public class RegisterDao {

	public void insertdata(UserModel registermodel) throws ClassNotFoundException, SQLException {
		DbConnection db=new DbConnection();
		String query="Insert into users(Name,Email,Password)values('"+registermodel.getUsername()+"','"+registermodel.getEmail()+"','"+registermodel.getPassword()+"')";
		db.update(query);
	}
	public boolean isuserexist(String username,String email,String password) throws ClassNotFoundException, SQLException {
		DbConnection db=new DbConnection();
		String query="Select * from users where Name='"+username+"' AND Email='"+email+"'AND Password='"+password+"'";
		ResultSet rs=db.select(query);
		return rs.next();  
		
	}
}
