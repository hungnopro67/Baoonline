package dao;

import entity.Newsletter;
import utils.jdbc;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class NewsletterDAO {
    
    // 1. Hàm thêm mới
    public void insert(Newsletter entity) {
        String sql = "INSERT INTO Newsletters (Email, Enabled) VALUES (?, ?)";
        jdbc.update(sql, entity.getEmail(), entity.isEnabled());
    }

    // 2. Hàm cập nhật trạng thái (Sửa lỗi gạch đỏ dao.update)
    public void update(Newsletter entity) {
        String sql = "UPDATE Newsletters SET Enabled = ? WHERE Email = ?";
        jdbc.update(sql, entity.isEnabled(), entity.getEmail());
    }

    // 3. Hàm xóa
    public void delete(String email) {
        String sql = "DELETE FROM Newsletters WHERE Email = ?";
        jdbc.update(sql, email);
    }

    // 4. Hàm tìm theo Email (Sửa lỗi gạch đỏ dao.selectById)
    public Newsletter selectById(String email) {
        String sql = "SELECT * FROM Newsletters WHERE Email = ?";
        List<Newsletter> list = selectBySql(sql, email);
        return list.isEmpty() ? null : list.get(0);
    }

    // 5. Hàm lấy danh sách
    public List<Newsletter> selectAll() {
        String sql = "SELECT * FROM Newsletters";
        return selectBySql(sql);
    }

    // 6. Hàm hỗ trợ truy vấn dữ liệu
    protected List<Newsletter> selectBySql(String sql, Object... args) {
        List<Newsletter> list = new ArrayList<>();
        try (ResultSet rs = jdbc.query(sql, args)) {
            while (rs.next()) {
                Newsletter entity = new Newsletter();
                entity.setEmail(rs.getString("Email"));
                entity.setEnabled(rs.getBoolean("Enabled"));
                list.add(entity);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}