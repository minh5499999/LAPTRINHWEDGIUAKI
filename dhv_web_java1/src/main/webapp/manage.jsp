<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="vn.edu.dhv.Course" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý Môn học</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="page-shell">
        <div class="page-header">
            <div class="title-group">
                <h1><span class="header-icon">&#128218;</span>Quản lý Môn học</h1>
                <p>Thêm, xem và xóa các môn học trong hệ thống</p>
            </div>
        </div>

        <div class="container-max">
            <div class="card">
                <h2>&#10133; Thêm môn học mới</h2>
                <form action="CourseServlet" method="POST" class="add-form">
                    <input type="hidden" name="action" value="add">
                    <input type="text" name="name" placeholder="Tên môn học" required>
                    <input type="text" name="description" placeholder="Mô tả">
                    <button type="submit" class="btn-add">Thêm môn học</button>
                </form>
            </div>

            <div class="card">
                <h2>&#128203; Danh sách môn học</h2>
                <%
                    List<Course> courses = (List<Course>) request.getAttribute("courseList");
                %>
                <% if (courses != null && !courses.isEmpty()) { %>
                <div class="table-wrap">
                    <table class="data-table">
                        <thead>
                        <tr>
                            <th>ID</th>
                            <th>Tên Môn</th>
                            <th>Mô tả</th>
                            <th>Thao tác</th>
                        </tr>
                        </thead>
                        <tbody>
                        <%
                            for (Course c : courses) {
                        %>
                        <tr>
                            <td><span class="id-badge">#<%= c.getId() %></span></td>
                            <td><%= c.getName() %></td>
                            <td><%= c.getDescription() %></td>
                            <td>
                                <form action="CourseServlet" method="POST" style="display:inline;">
                                    <input type="hidden" name="action" value="delete">
                                    <input type="hidden" name="id" value="<%= c.getId() %>">
                                    <button type="submit" class="btn-delete" onclick="return confirm('Bạn có chắc muốn xóa?')">Xóa</button>
                                </form>
                            </td>
                        </tr>
                        <%
                            }
                        %>
                        </tbody>
                    </table>
                </div>
                <% } else { %>
                <div class="empty-state">Chưa có môn học nào. Hãy thêm môn học đầu tiên!</div>
                <% } %>
            </div>
        </div>
    </div>
</body>
</html>
