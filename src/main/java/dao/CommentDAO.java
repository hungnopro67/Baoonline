package dao;

import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import entity.Comment;
import utils.jdbc;

public class CommentDAO {

    // 1. Lấy danh sách bình luận (Hỗ trợ cả khách vãng lai)
    public List<Comment> selectByNewsId(int newsId) {
        // Dùng LEFT JOIN: Lấy tất cả bình luận, nếu không có User tương ứng thì Fullname sẽ null
        // Dùng COALESCE: Nếu Fullname bị null thì thay bằng chữ "Khách ẩn danh" ngay trong SQL
        String sql = "SELECT c.*, COALESCE(u.Fullname, N'Khách ẩn danh') as Fullname " +
                     "FROM Comments c " +
                     "LEFT JOIN Users u ON c.UserId = u.Id " +
                     "WHERE c.NewsId = ? ORDER BY c.CreatedDate DESC";
        
        List<Comment> list = new ArrayList<>();
        try {
            ResultSet rs = jdbc.query(sql, newsId);
            while (rs.next()) {
                Comment c = new Comment();
                c.setId(rs.getInt("Id"));
                c.setNewsId(rs.getInt("NewsId"));
                
                // Xử lý UserId: Vì UserId trong DB có thể là null
                int uId = rs.getInt("UserId");
                c.setUserId(rs.wasNull() ? null : uId);
                
                c.setContent(rs.getString("Content"));
                c.setCreatedDate(rs.getTimestamp("CreatedDate"));
                c.setFullname(rs.getString("Fullname")); 
                
                list.add(c);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // 2. Thêm bình luận mới (Chấp nhận UserId là null)
    public void insert(Comment entity) {
        String sql = "INSERT INTO Comments (NewsId, UserId, Content) VALUES (?, ?, ?)";
        jdbc.update(sql, entity.getNewsId(), entity.getUserId(), entity.getContent());
    }

    // 3. Xóa bình luận (Tính năng thêm vào để Hưng dễ test/quản lý)
    public void delete(int id) {
        String sql = "DELETE FROM Comments WHERE Id = ?";
        jdbc.update(sql, id);
    }
}