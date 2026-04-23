package dao;

import entity.Category;
import utils.jdbc;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class CategoryDAO {
    public void insert(Category entity) {
        String sql = "INSERT INTO Categories (Id, Name) VALUES (?, ?)";
        jdbc.update(sql, entity.getId(), entity.getName());
    }

    public void update(Category entity) {
        String sql = "UPDATE Categories SET Name = ? WHERE Id = ?";
        jdbc.update(sql, entity.getName(), entity.getId());
    }

    public void delete(String id) {
        String sql = "DELETE FROM Categories WHERE Id = ?";
        jdbc.update(sql, id);
    }

    public List<Category> selectAll() {
        String sql = "SELECT * FROM Categories";
        return selectBySql(sql);
    }

    public Category selectById(String id) {
        String sql = "SELECT * FROM Categories WHERE Id = ?";
        List<Category> list = selectBySql(sql, id);
        return list.size() > 0 ? list.get(0) : null;
    }

    protected List<Category> selectBySql(String sql, Object... args) {
        List<Category> list = new ArrayList<>();
        try (ResultSet rs = jdbc.query(sql, args)) {
            while (rs.next()) {
                list.add(new Category(rs.getString("Id"), rs.getString("Name")));
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }
}