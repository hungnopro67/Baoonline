package entity;
import java.util.Date;

public class News {
    private int id;
    private String title;
    private String content;
    private String image;
    private Date postedDate;
    private int author;       // ID của User (Khóa ngoại)
    private int viewCount;
    private String categoryId; // ID của Category (VH, PL, TT, DS)
    private boolean home;     // Hiển thị trang chủ

    public News() {}

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    public String getContent() { return content; }
    public void setContent(String content) { this.content = content; }
    public String getImage() { return image; }
    public void setImage(String image) { this.image = image; }
    public Date getPostedDate() { return postedDate; }
    public void setPostedDate(Date postedDate) { this.postedDate = postedDate; }
    public int getAuthor() { return author; }
    public void setAuthor(int author) { this.author = author; }
    public int getViewCount() { return viewCount; }
    public void setViewCount(int viewCount) { this.viewCount = viewCount; }
    public String getCategoryId() { return categoryId; }
    public void setCategoryId(String categoryId) { this.categoryId = categoryId; }
    public boolean isHome() { return home; }
    public void setHome(boolean home) { this.home = home; }
}
