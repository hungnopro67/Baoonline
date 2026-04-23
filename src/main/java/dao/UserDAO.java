package dao;

import entity.User;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import utils.jdbc;

public class UserDAO {
    // 1. Thêm mới người dùng (Đã bổ sung Email, Birthday, Gender)
    public void insert(User entity) {
        String sql = "INSERT INTO Users (Username, Password, Fullname, Birthday, Gender, Role, Email) VALUES (?, ?, ?, ?, ?, ?, ?)";
        
        // Chuyển đổi an toàn từ java.util.Date sang java.sql.Date để SQL Server hiểu được
        java.sql.Date sqlBirthday = null;
        if (entity.getBirthday() != null) {
            sqlBirthday = new java.sql.Date(entity.getBirthday().getTime());
        }

        jdbc.update(sql, 
            entity.getUsername(), 
            entity.getPassword(), 
            entity.getFullname(), 
            sqlBirthday, 
            entity.getGender(), 
            entity.isRole(), 
            entity.getEmail()
        );
    }

    // 2. Cập nhật thông tin (Đã bổ sung Email, Birthday, Gender)
    public void update(User entity) {
        String sql = "UPDATE Users SET Username=?, Password=?, Fullname=?, Birthday=?, Gender=?, Role=?, Email=? WHERE Id=?";
        
        java.sql.Date sqlBirthday = null;
        if (entity.getBirthday() != null) {
            sqlBirthday = new java.sql.Date(entity.getBirthday().getTime());
        }

        jdbc.update(sql, 
            entity.getUsername(), 
            entity.getPassword(), 
            entity.getFullname(), 
            sqlBirthday, 
            entity.getGender(), 
            entity.isRole(), 
            entity.getEmail(), 
            entity.getId()
        );
    }

    // 3. Xóa người dùng theo ID
    public void delete(int id) {
        String sql = "DELETE FROM Users WHERE Id=?";
        jdbc.update(sql, id);
    }

    // 4. Tìm theo ID
    public User selectById(int id) {
        String sql = "SELECT * FROM Users WHERE Id=?";
        List<User> list = selectBySql(sql, id);
        return list.isEmpty() ? null : list.get(0);
    }

    // 5. Lấy tất cả danh sách
    public List<User> selectAll() {
        String sql = "SELECT * FROM Users";
        return selectBySql(sql);
    }

    // 6. TÌM THEO USERNAME (Dành cho Đăng nhập)
    public User selectByUsername(String username) {
        String sql = "SELECT * FROM Users WHERE Username = ?";
        List<User> list = selectBySql(sql, username);
        return list.isEmpty() ? null : list.get(0);
    }

    // ================= PHẦN BỔ SUNG CHO CÁC TÍNH NĂNG MỚI =================

    // 7. ĐỔI MẬT KHẨU
    public void changePassword(int id, String newPassword) {
        String sql = "UPDATE Users SET Password = ? WHERE Id = ?";
        jdbc.update(sql, newPassword, id);
    }

    // 8. TÌM THEO EMAIL (Dùng cho Quên mật khẩu)
    public User selectByEmail(String email) {
        String sql = "SELECT * FROM Users WHERE Email = ?";
        List<User> list = selectBySql(sql, email);
        return list.isEmpty() ? null : list.get(0);
    }

    // =======================================================================

    // Hàm dùng chung để đổ dữ liệu (Đã ánh xạ thêm Birthday, Gender, Email)
    protected List<User> selectBySql(String sql, Object... args) {
        List<User> list = new ArrayList<>();
        try (ResultSet rs = jdbc.query(sql, args)) {
            while (rs.next()) {
                User user = new User();
                user.setId(rs.getInt("Id")); 
                user.setUsername(rs.getString("Username"));
                user.setPassword(rs.getString("Password"));
                user.setFullname(rs.getString("Fullname"));
                user.setRole(rs.getBoolean("Role"));
                
                // Lấy Ngày sinh và Giới tính
                user.setBirthday(rs.getDate("Birthday"));
                user.setGender(rs.getString("Gender")); // Hỗ trợ lưu chuỗi "Nam"/"Nữ"
                
                // Lấy Email từ CSDL (kiểm tra null để tránh lỗi)
                String email = rs.getString("Email");
                user.setEmail(email != null ? email : "");
                
                list.add(user);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}