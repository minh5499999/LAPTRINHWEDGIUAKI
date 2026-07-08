<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng Nhập Hệ Thống</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body class="auth-page">
    <div class="auth-card">
        <div class="auth-badge">DHV</div>
        <h1>Đăng Nhập Hệ Thống</h1>
        <p class="auth-subtitle">Đăng nhập để tiếp tục quản lý môn học</p>

        <!-- Hiển thị lỗi nếu đăng nhập sai -->
        <p class="error-msg">
            <%= request.getAttribute("loiDangNhap") != null ? request.getAttribute("loiDangNhap") : "" %>
        </p>

        <form action="LoginServlet" method="POST">
            <div class="field">
                <label for="username">Tên đăng nhập</label>
                <input type="text" id="username" name="username" placeholder="Nhập tên đăng nhập" required>
            </div>
            <div class="field">
                <label for="password">Mật khẩu</label>
                <input type="password" id="password" name="password" placeholder="Nhập mật khẩu" required>
            </div>

            <button type="submit" class="btn btn-primary">Đăng Nhập</button>
        </form>

        <div class="divider">HOẶC</div>

        <p class="auth-footer-text">Bạn chưa có tài khoản?</p>
        <button type="button" class="btn btn-secondary" onclick="window.location.href='dangky.jsp'">Đăng ký ngay</button>
    </div>
</body>
</html>
