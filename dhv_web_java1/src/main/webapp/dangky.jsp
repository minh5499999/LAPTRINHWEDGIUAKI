<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng Ký Tài Khoản</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body class="auth-page">
    <div class="auth-card">
        <div class="auth-badge">DHV</div>
        <h1>Đăng Ký Tài Khoản</h1>
        <p class="auth-subtitle">Tạo tài khoản mới để bắt đầu sử dụng</p>

        <form action="RegisterServlet" method="POST">
            <div class="field">
                <label for="username">Tên đăng nhập</label>
                <input type="text" id="username" name="username" placeholder="Nhập tên đăng nhập" required>
            </div>
            <div class="field">
                <label for="email">Email</label>
                <input type="email" id="email" name="email" placeholder="Nhập địa chỉ email" required>
            </div>
            <div class="field">
                <label for="password">Mật khẩu</label>
                <input type="password" id="password" name="password" placeholder="Tạo mật khẩu" required>
            </div>

            <button type="submit" class="btn btn-primary">Đăng Ký</button>
        </form>

        <div class="divider">HOẶC</div>

        <p class="auth-footer-text">Bạn đã có tài khoản?</p>
        <button type="button" class="btn btn-secondary" onclick="window.location.href='login.jsp'">Quay lại đăng nhập</button>
    </div>
</body>
</html>
