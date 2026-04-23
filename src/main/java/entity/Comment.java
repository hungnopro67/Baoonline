package entity;

import java.util.Date;

public class Comment {
    private int id;
    private int newsId;
    private Integer userId; // Đổi thành Integer để nhận được giá trị null khi khách bình luận
    private String content;
    private Date createdDate;
    private String fullname;

    public Comment() {}

    public Comment(int id, int newsId, Integer userId, String content, Date createdDate, String fullname) {
        this.id = id;
        this.newsId = newsId;
        this.userId = userId;
        this.content = content;
        this.createdDate = createdDate;
        this.fullname = fullname;
    }

    // Getter & Setter (Giữ nguyên như file bạn gửi)
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getNewsId() { return newsId; }
    public void setNewsId(int newsId) { this.newsId = newsId; }
    public Integer getUserId() { return userId; }
    public void setUserId(Integer userId) { this.userId = userId; }
    public String getContent() { return content; }
    public void setContent(String content) { this.content = content; }
    public Date getCreatedDate() { return createdDate; }
    public void setCreatedDate(Date createdDate) { this.createdDate = createdDate; }
    public String getFullname() { return fullname; }
    public void setFullname(String fullname) { this.fullname = fullname; }
}