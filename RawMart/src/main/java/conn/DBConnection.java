package conn;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    public static Connection getConn() throws SQLException {
        Connection connection =  DriverManager.getConnection("jdbc:mysql://localhost:3306/rawmart","root","Root");
        return connection;
    }
}
