package dao;

import entity.News;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import utils.jdbc;

public class NewsDAO {

    // 1. Lấy tất cả tin tức mới nhất (hiển thị trang chủ) [cite: 68]
    public List<News> selectAll() {
        String sql = "SELECT * FROM News ORDER BY PostedDate DESC";
        return selectBySql(sql);
    }

    // 2. Lấy 5 tin có lượt xem cao nhất [cite: 61, 67]
    public List<News> selectTop5() {
        String sql = "SELECT TOP 5 * FROM News ORDER BY ViewCount DESC";
        return selectBySql(sql);
    }

    // 3. Tìm tin theo tiêu đề [cite: 22]
    public List<News> searchByTitle(String keyword) {
        String sql = "SELECT * FROM News WHERE Title LIKE ? ORDER BY PostedDate DESC";
        return selectBySql(sql, "%" + keyword + "%");
    }

    // 4. Tìm tin theo ID (xem chi tiết bài viết) [cite: 80]
    public News selectById(Integer id) {
        String sql = "SELECT * FROM News WHERE Id=?";
        List<News> list = selectBySql(sql, id);
        return list.size() > 0 ? list.get(0) : null;
    }

    // 5. Lấy tin theo danh mục [cite: 79, 125]
    public List<News> selectByCategory(String catId) {
        String sql = "SELECT * FROM News WHERE CategoryId=? ORDER BY PostedDate DESC";
        return selectBySql(sql, catId);
    }

    // 6. Lấy tin của riêng từng Phóng viên 
    public List<News> selectByAuthor(Integer authorId) {
        String sql = "SELECT * FROM News WHERE Author=? ORDER BY PostedDate DESC";
        return selectBySql(sql, authorId);
    }

    // 7. THÊM bài viết mới (Dành cho Phóng viên/Admin) [cite: 174]
    public void insert(News entity) {
        String sql = "INSERT INTO News (Title, Content, Image, Author, CategoryId, Home, ViewCount) VALUES (?, ?, ?, ?, ?, ?, ?)";
        jdbc.update(sql, entity.getTitle(), entity.getContent(), entity.getImage(), 
                    entity.getAuthor(), entity.getCategoryId(), entity.isHome(), entity.getViewCount());
    }

    // 8. CẬP NHẬT bài viết [cite: 174]
    public void update(News entity) {
        String sql = "UPDATE News SET Title=?, Content=?, Image=?, Author=?, CategoryId=?, Home=?, ViewCount=? WHERE Id=?";
        jdbc.update(sql, entity.getTitle(), entity.getContent(), entity.getImage(), 
                    entity.getAuthor(), entity.getCategoryId(), entity.isHome(), entity.getViewCount(), entity.getId());
    }

    // 9. XÓA bài viết [cite: 174]
    public void delete(Integer id) {
        String sql = "DELETE FROM News WHERE Id=?";
        jdbc.update(sql, id);
    }
 // 10. TỰ ĐỘNG TĂNG LƯỢT XEM (Bổ sung để chạy NewsDetailServlet)
    public void updateViewCount(Integer id) {
        String sql = "UPDATE News SET ViewCount = ViewCount + 1 WHERE Id = ?";
        jdbc.update(sql, id);
    }

    // Hàm thực thi truy vấn chung [cite: 11]
    protected List<News> selectBySql(String sql, Object... args) {
        List<News> list = new ArrayList<>();
        try (ResultSet rs = jdbc.query(sql, args)) {
            while (rs.next()) {
                News n = new News();
                n.setId(rs.getInt("Id"));
                n.setTitle(rs.getString("Title"));
                n.setContent(rs.getString("Content"));
                n.setImage(rs.getString("Image"));
                n.setPostedDate(rs.getTimestamp("PostedDate")); // [cite: 39]
                n.setAuthor(rs.getInt("Author")); // [cite: 39]
                n.setViewCount(rs.getInt("ViewCount")); // [cite: 39]
                n.setCategoryId(rs.getString("CategoryId")); // [cite: 39]
                n.setHome(rs.getBoolean("Home")); // [cite: 39]
                list.add(n);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}