package Library;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class BookDao {

   
	public List<BookModel> getAllBooksForUser(int userId) throws ClassNotFoundException, SQLException {
	    List<BookModel> list = new ArrayList<>();
	    DbConnection db = null;
	    ResultSet rs = null;

	    try {
	        db = new DbConnection();
	        String query =
	        	    "SELECT b.id, b.title, b.author, b.category, " +
	        	    "CASE WHEN i.bookid IS NOT NULL AND i.status = 'ISSUED' THEN TRUE ELSE FALSE END AS issued " +
	        	    "FROM books b " +
	        	    "LEFT JOIN issuebook i ON b.id = i.bookid AND i.userid = " + userId + " " +
	        	    "WHERE b.status = 'Active'";


	        rs = db.select(query);

	        while (rs.next()) {
	            BookModel book = new BookModel();
	            book.setId(rs.getInt("id"));
	            book.setTitle(rs.getString("title"));
	            book.setAuthor(rs.getString("author"));
	            book.setCategory(rs.getString("category"));
	            book.setIssued(rs.getBoolean("issued"));  // true only if status=ISSUED
	            list.add(book);
	        }
	    } finally {
	        if (rs != null) rs.close();
	        if (db != null) db.close();
	    }
	    return list;
	}

    
    public List<BookModel> getAllBooksForAdmin() throws ClassNotFoundException, SQLException  {
        List<BookModel> list = new ArrayList<>();
        DbConnection db = null;
        ResultSet rs = null;

        try {
            db = new DbConnection();
            String query = "Select * from books";
            rs = db.select(query);

            while (rs.next()) {
                BookModel book = new BookModel();
                book.setId(rs.getInt("id"));
                book.setTitle(rs.getString("title"));
                book.setAuthor(rs.getString("author"));
                book.setCategory(rs.getString("category"));
                book.setIssued(rs.getBoolean("issued"));
                book.setStatus(rs.getString("status"));
                list.add(book);
            }
        
        }
        finally {
            if (rs != null) rs.close();
            if (db != null) db.close();
        }
        return list;
    }
    public BookModel getbookById(int bookid) throws ClassNotFoundException, SQLException {
    	DbConnection dbc=new DbConnection();
    	String query="Select *from books where id='"+bookid+"'";
    	ResultSet rs=dbc.select(query);
    	BookModel model=new BookModel();
    	if(rs.next()) {
    		 model.setId(rs.getInt(1));
    		 model.setTitle(rs.getString(2));
    		 model.setAuthor(rs.getString(3));
    		 model.setCategory(rs.getString(4));
    		 }
    	return model;
    }

    public boolean BookExists(String title) throws ClassNotFoundException, SQLException {
    DbConnection db = new DbConnection();
    String query = "SELECT * FROM books WHERE title='" + title + "'";
    ResultSet rs = db.select(query);
    return rs.next();
}
    public void insertbook(BookModel model) throws ClassNotFoundException, SQLException {
		DbConnection db=new DbConnection();
		String query="Insert into books(title,author,category)values('"+model.getTitle()+"','"+model.getAuthor()+"','"+model.getCategory()+"')";
		db.update(query);
	}
    public void updateBookStatus(int bookId, String status) throws ClassNotFoundException, SQLException {
        DbConnection db = new DbConnection();
        String sql = "UPDATE books SET status = ? WHERE id = ?";
        var ps = db.prepareStatement(sql);
        ps.setString(1, status);
        ps.setInt(2, bookId);
        ps.executeUpdate();
        db.close();
    }

    
    
}
    
