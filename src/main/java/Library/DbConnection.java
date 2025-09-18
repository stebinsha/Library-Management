package Library;

import java.sql.*;

public class DbConnection {
    private Connection con;
    private Statement st;

    public DbConnection() throws ClassNotFoundException, SQLException {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/library", "root", "");
        st = con.createStatement();
    }

    public void update(String query) throws SQLException {
        st.executeUpdate(query);
    }

    public ResultSet select(String query) throws SQLException {
        return st.executeQuery(query);
    }

    public void close() {
        try {
            if (st != null) st.close();
            if (con != null) con.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public PreparedStatement prepareStatement(String query) throws SQLException {
        return con.prepareStatement(query);
    }

	
}
