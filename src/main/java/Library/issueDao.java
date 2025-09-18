package Library;

import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

public class issueDao {
	
	public int insertdata(issuemodel model) throws ClassNotFoundException, SQLException {
		DbConnection con=new DbConnection();
		String query="insert into issuebook(userid,bookid,issuedate,returndate)values(?,?,?,?)";
		  PreparedStatement ps = con.prepareStatement(query);
		  ps.setInt(1, model.getUserid());
		  ps.setInt(2, model.getBookid());
		  ps.setDate(3, Date.valueOf(model.getIssueDate()));
		  ps.setDate(4, Date.valueOf(model.getReturnDate()));
	return ps.executeUpdate();
	}
	 public List<issuemodel> getAllissuebooks() throws ClassNotFoundException, SQLException  {
	        List<issuemodel> list = new ArrayList<>();
	        DbConnection db = null;
	        ResultSet rs = null;

	        try {
	            db = new DbConnection();
	            String query = "Select * from issuebook";
	            rs = db.select(query);

	            while (rs.next()) {
	                issuemodel issue = new issuemodel();
	                issue.setId(rs.getInt("id"));
	                issue.setUserid(rs.getInt("userid"));
	                issue.setBookid(rs.getInt("bookid"));
	                issue.setIssueDate(rs.getDate("issuedate").toLocalDate());
	                issue.setReturnDate(rs.getDate("returndate").toLocalDate());
	                issue.setStatus(rs.getString("status"));
	                list.add(issue);
	            }
	        
	        }
	        finally {
	            if (rs != null) rs.close();
	            if (db != null) db.close();
	        }
	        return list;
	    }
	 public List<issuedmodel> getdetails(int userid) throws ClassNotFoundException, SQLException {
		    List<issuedmodel> list = new ArrayList<>();

		    DbConnection con = new DbConnection();

		    
		    String query = "SELECT b.id AS bookid, b.title, i.issuedate, i.returndate " +
		                   "FROM issuebook i " +
		                   "JOIN books b ON i.bookid = b.id " +
		                   "WHERE i.userid = ? AND i.status = 'ISSUED'";

		    PreparedStatement ps = con.prepareStatement(query);
		    ps.setInt(1, userid);
		    ResultSet rs = ps.executeQuery();

		    while (rs.next()) {
		        
		        BookModel book = new BookModel();
		        book.setId(rs.getInt("bookid"));
		        book.setTitle(rs.getString("title"));

		         
		        issuemodel issue = new issuemodel();
		        issue.setBookid(rs.getInt("bookid"));
		        issue.setIssueDate(rs.getDate("issuedate").toLocalDate());
		        issue.setReturnDate(rs.getDate("returndate").toLocalDate());

		     
		        issuedmodel dto = new issuedmodel();
		        dto.setBook(book);
		        dto.setIssue(issue);

		        list.add(dto);
		    }

		    return list;
		}

	public Optional<issuemodel> getIssuedBook(int userId) throws SQLException, ClassNotFoundException {
        DbConnection db = new DbConnection();
        String sql = "SELECT bookid, issuedate, returndate FROM issuebook WHERE userid = ? AND status = 'ISSUED'";
        PreparedStatement ps = db.prepareStatement(sql);
        ps.setInt(1, userId);
        ResultSet rs = ps.executeQuery();

        if (rs.next()) {
            issuemodel issued = new issuemodel();
            issued.setBookid(rs.getInt("bookid"));
            issued.setIssueDate(rs.getDate("issuedate").toLocalDate());
            issued.setReturnDate(rs.getDate("returndate").toLocalDate());
            return Optional.of(issued);
        }
        return Optional.empty();
    }
	public void updateIssueStatus(int issueId, String status) throws ClassNotFoundException, SQLException {
	    DbConnection db = new DbConnection();

 
	    String sql = "UPDATE issuebook SET status = ? WHERE id = ?";
	    PreparedStatement ps = db.prepareStatement(sql);
	    ps.setString(1, status);
	    ps.setInt(2, issueId);
	    ps.executeUpdate();

	    
	    if ("RETURNED".equals(status)) {
	        String sql2 = "UPDATE books SET issued = FALSE WHERE id = " +
	                "(SELECT bookid FROM issuebook WHERE id = ?)";
	        PreparedStatement ps2 = db.prepareStatement(sql2);
	        ps2.setInt(1, issueId);
	        ps2.executeUpdate();
	    }

	    db.close();
	}

	public void updateBookAvailability(int bookId, boolean available) throws ClassNotFoundException, SQLException {
	    DbConnection db = new DbConnection();
	    String sql = "UPDATE books SET issued = ? WHERE id = ?";
	    PreparedStatement ps = db.prepareStatement(sql);
	    ps.setBoolean(1, !available); 
	    ps.setInt(2, bookId);
	    ps.executeUpdate();
	    db.close();
	}

}
	

