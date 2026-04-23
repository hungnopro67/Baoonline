package utils;

import java.sql.*;

public class jdbc {
    static String driver = "com.microsoft.sqlserver.jdbc.SQLServerDriver";
    static String dburl = "jdbc:sqlserver://localhost:1433;databaseName=BaoOnline;encrypt=true;trustServerCertificate=true;";
    static String user = "sa";
    static String pass = "123456"; // Thay mật khẩu của bạn vào đây

    static {
        try { Class.forName(driver); } 
        catch (Exception e) { e.printStackTrace(); }
    }

    public static PreparedStatement getStmt(String sql, Object... args) throws SQLException {
        Connection conn = DriverManager.getConnection(dburl, user, pass);
        PreparedStatement stmt = conn.prepareStatement(sql);
        for (int i = 0; i < args.length; i++) stmt.setObject(i + 1, args[i]);
        return stmt;
    }

    public static int update(String sql, Object... args) {
        try (PreparedStatement stmt = getStmt(sql, args)) {
            return stmt.executeUpdate();
        } catch (Exception e) { throw new RuntimeException(e); }
    }

    public static ResultSet query(String sql, Object... args) {
        try {
            PreparedStatement stmt = getStmt(sql, args);
            return stmt.executeQuery();
        } catch (Exception e) { throw new RuntimeException(e); }
    }
}