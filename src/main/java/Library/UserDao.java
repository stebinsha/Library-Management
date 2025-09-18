package Library;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class UserDao {

        public boolean userExists(String username) throws ClassNotFoundException, SQLException {
        DbConnection db = new DbConnection();
        String query = "SELECT * FROM users WHERE Name='" + username + "'";
        ResultSet rs = db.select(query);
        return rs.next();
    }

       public boolean isUserValid(String username, String password) throws ClassNotFoundException, SQLException {
        DbConnection db = new DbConnection();
        String query = "SELECT * FROM users WHERE Name='" + username + "' AND Password='" + password + "'";
        ResultSet rs = db.select(query);
        return rs.next(); 
        }
       public int retriveruserid(String username,String password) throws ClassNotFoundException, SQLException {
    	   DbConnection db=new DbConnection();
    	   String query="Select id FROM users WHERE Name='"+ username + "' AND Password='" + password + "'";
    	   ResultSet rs=db.select(query);
    	    if(rs.next()) {
    	    	return rs.getInt("id");
    	    }
			return -1;
		   
       }
       public List<UserModel> getAllusers() throws ClassNotFoundException, SQLException  {
           List<UserModel> list = new ArrayList<>();
           DbConnection db = null;
           ResultSet rs = null;

           try {
               db = new DbConnection();
               String query = "Select * from users";
               rs = db.select(query);

               while (rs.next()) {
                   UserModel user = new UserModel();
                  user.setId(rs.getInt("id"));
                  user.setUsername(rs.getString("Name"));
                  user.setEmail(rs.getString("Email"));                 
                  list.add(user); 
               }
           
           }
           finally {
               if (rs != null) rs.close();
               if (db != null) db.close();
           }
           return list;
       }
}
