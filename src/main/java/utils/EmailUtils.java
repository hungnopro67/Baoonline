package utils;

import java.util.Properties;
import jakarta.mail.Message;
import jakarta.mail.PasswordAuthentication;
import jakarta.mail.Session;
import jakarta.mail.Transport;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeMessage;

public class EmailUtils {
    public static void sendEmail(String toEmail, String subject, String body) {
        // THAY THÔNG TIN CỦA HƯNG VÀO ĐÂY
        final String fromEmail = "nquochung676@gmail.com"; 
        final String password = "rjbzejvbfnlwvwzt"; // Bỏ dấu cách đi nhé

        Properties props = new Properties();
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true"); // Bật TLS bảo mật

        Session session = Session.getInstance(props, new jakarta.mail.Authenticator() {
            @Override
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(fromEmail, password);
            }
        });

        try {
            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(fromEmail));
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(toEmail));
            message.setSubject(subject);
            message.setText(body); // Nội dung mail

            Transport.send(message); // Bấm nút GỬI
            System.out.println("Đã gửi mail thành công đến: " + toEmail);
        } catch (Exception e) {
            System.out.println("Lỗi gửi mail rồi Hưng ơi: " + e.getMessage());
            e.printStackTrace();
        }
    }
}