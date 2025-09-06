<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.coursemanagement.model.User" %>
<%@ page import="com.coursemanagement.model.Course" %>

<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"ADMIN".equals(user.getRole())) {
        response.sendRedirect("login");
        return;
    }

    List<User> teachers = (List<User>) request.getAttribute("teachers");
    List<Course> courses = (List<Course>) request.getAttribute("courses");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - EduFlow</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <style>
        :root {
            --primary-purple: #6a11cb;
            --primary-blue: #2575fc;
            --secondary-blue: #00c6ff;
            --dark-blue: #020024;
            --background-light: #f4f6f9;
            --card-bg-light: rgba(255, 255, 255, 0.85);
            --text-dark: #333;
            --text-light: #f8f9fa;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #e0c3fc 0%, #8ec5fc 100%);
            background-attachment: fixed;
            color: var(--text-dark);
        }

        .gradient-text {
            background: linear-gradient(45deg, var(--primary-purple), var(--primary-blue));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .navbar {
            background: var(--card-bg-light);
            backdrop-filter: blur(10px);
            border-bottom: 2px solid rgba(255, 255, 255, 0.5);
            box-shadow: 0 4px 30px rgba(0, 0, 0, 0.1);
            border-radius: 0 0 1rem 1rem;
        }
        
        .welcome-card {
            background: linear-gradient(135deg, var(--primary-purple), var(--primary-blue));
            color: var(--text-light);
            padding: 40px;
            border-radius: 1.5rem;
            box-shadow: 0 10px 30px rgba(0,0,0,0.25);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .welcome-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 15px 40px rgba(0,0,0,0.3);
        }
        
        .welcome-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(255, 255, 255, 0.1);
            z-index: 1;
            pointer-events: none;
        }

        .welcome-title {
            font-size: 2.5rem;
            font-weight: bold;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.2);
        }

        .stats-card {
            background: var(--card-bg-light);
            backdrop-filter: blur(10px);
            padding: 25px;
            border-radius: 1.5rem;
            box-shadow: 0 4px 20px rgba(0,0,0,0.1);
            display: flex;
            align-items: center;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .stats-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(0,0,0,0.15);
        }

        .stats-icon {
            font-size: 2.5rem;
            margin-right: 20px;
            background: linear-gradient(45deg, var(--primary-purple), var(--primary-blue));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .stats-content h3 {
            margin: 0;
            font-size: 1.8rem;
            font-weight: 600;
            color: var(--primary-purple);
        }
        
        .stats-content p {
            margin: 0;
            font-size: 1rem;
            color: #6c757d;
        }

        .dashboard-card {
            background: var(--card-bg-light);
            backdrop-filter: blur(10px);
            border-radius: 1.5rem;
            box-shadow: 0 6px 20px rgba(0,0,0,0.1);
            margin-bottom: 25px;
            overflow: hidden;
            transition: box-shadow 0.3s ease;
        }
        
        .dashboard-card:hover {
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
        }

        .dashboard-card .card-header {
            background: linear-gradient(90deg, var(--primary-blue), var(--secondary-blue));
            color: white;
            font-weight: 600;
            font-size: 1.25rem;
            padding: 20px;
            border-top-left-radius: 1.5rem;
            border-top-right-radius: 1.5rem;
        }

        .table-hover tbody tr:hover {
            background-color: rgba(0, 0, 0, 0.03);
            transition: background-color 0.2s ease;
        }
        
        .table thead th {
            font-weight: 600;
            color: #555;
            border-bottom: 2px solid rgba(0,0,0,0.1);
        }

        .btn-primary {
            background: linear-gradient(45deg, var(--primary-purple), var(--primary-blue));
            border: none;
            border-radius: 0.75rem;
            padding: 12px 25px;
            font-weight: 600;
            box-shadow: 0 4px 15px rgba(0,0,0,0.2);
            transition: all 0.3s ease;
        }
        
        .btn-primary:hover {
            background: linear-gradient(45deg, var(--primary-blue), var(--primary-purple));
            box-shadow: 0 6px 20px rgba(0,0,0,0.3);
            transform: translateY(-2px);
        }
        
        .form-floating > .form-control, .form-floating > .form-select {
            border-radius: 0.75rem;
            border: 1px solid #ddd;
            background: rgba(255, 255, 255, 0.7);
        }
        
        .form-floating > label {
            color: #777;
        }
        
        .teacher-info {
            display: flex;
            align-items: center;
            gap: 8px;
            font-weight: 500;
        }
        
        .teacher-info .fas {
            color: var(--primary-blue);
        }

        .badge {
            font-size: 0.85rem;
            padding: 0.5em 0.8em;
            font-weight: 500;
            border-radius: 0.5rem;
        }
        
        .badge.bg-primary {
            background: linear-gradient(45deg, #00c6ff, #0072ff) !important;
            box-shadow: 0 2px 8px rgba(0, 114, 255, 0.3);
        }
        
        .dropdown-menu {
            border-radius: 1rem;
            box-shadow: 0 6px 20px rgba(0,0,0,0.1);
            border: none;
        }
        
        .dropdown-item {
            transition: background-color 0.2s ease;
            color: var(--text-dark);
        }
        
        .dropdown-item:hover {
            background: linear-gradient(90deg, rgba(106, 17, 203, 0.1), rgba(37, 117, 252, 0.1));
            color: var(--primary-purple);
        }
        
        .table-responsive {
            border-radius: 1rem;
            overflow: hidden;
        }
        
        .text-muted {
            color: #777 !important;
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg sticky-top">
        <div class="container">
            <a class="navbar-brand" href="admin-dashboard.jsp">
                <i class="fas fa-graduation-cap gradient-text"></i>
                <span class="gradient-text fw-bold">EduFlow</span>
            </a>
            <div class="navbar-nav ms-auto">
                <div class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">
                        <i class="fas fa-user-circle"></i>
                        <%= user.getFullName() %>
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end">
                        <li><a class="dropdown-item" href="logout"><i class="fas fa-sign-out-alt"></i> Logout</a></li>
                    </ul>
                </div>
            </div>
        </div>
    </nav>

    <div class="container mt-5">
        <div class="welcome-card mb-5">
            <div class="row align-items-center">
                <div class="col-md-8">
                    <h1 class="welcome-title">Welcome back, <%= user.getFullName() %>!</h1>
                    <p class="mb-0">Manage your educational platform with ease.</p>
                </div>
                <div class="col-md-4 text-end d-none d-md-block">
                    <i class="fas fa-user-shield fa-5x" style="color: rgba(255,255,255,0.3);"></i>
                </div>
            </div>
        </div>

        <div class="row mb-5 g-4">
            <div class="col-md-4">
                <div class="stats-card">
                    <div class="stats-icon"><i class="fas fa-book"></i></div>
                    <div class="stats-content">
                        <h3><%= (courses != null) ? courses.size() : 0 %></h3>
                        <p>Total Courses</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="stats-card">
                    <div class="stats-icon"><i class="fas fa-chalkboard-teacher"></i></div>
                    <div class="stats-content">
                        <h3><%= (teachers != null) ? teachers.size() : 0 %></h3>
                        <p>Active Teachers</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="stats-card">
                    <div class="stats-icon"><i class="fas fa-users"></i></div>
                    <div class="stats-content">
                        <h3>150</h3>
                        <p>Students</p>
                    </div>
                </div>
            </div>
        </div>

        <div class="dashboard-card">
            <div class="card-header"><i class="fas fa-plus-circle"></i> Add New Course</div>
            <div class="card-body p-4">
                <form method="post" action="course" id="addCourseForm">
                    <input type="hidden" name="action" value="add">
                    <div class="row">
                        <div class="col-md-6">
                            <div class="form-floating mb-3">
                                <input type="text" class="form-control" id="courseName" name="courseName" required>
                                <label for="courseName">Course Name</label>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <div class="form-floating mb-3">
                                <select class="form-select" id="teacherId" name="teacherId" required>
                                    <option value="">Select Teacher</option>
                                    <%
                                        if (teachers != null) {
                                            for (User teacher : teachers) {
                                    %>
                                        <option value="<%= teacher.getId() %>"><%= teacher.getFullName() %></option>
                                    <%
                                            }
                                        }
                                    %>
                                </select>
                                <label for="teacherId">Teacher</label>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <div class="form-floating mb-3">
                                <input type="number" class="form-control" id="credits" name="credits" min="1" max="6" required>
                                <label for="credits">Credits</label>
                            </div>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-8">
                            <div class="form-floating mb-3">
                                <textarea class="form-control" id="courseDescription" name="courseDescription" style="height: 100px" required></textarea>
                                <label for="courseDescription">Course Description</label>
                            </div>
                        </div>
                        <div class="col-md-4">
                            <div class="form-floating mb-3">
                                <input type="text" class="form-control" id="schedule" name="schedule" placeholder="e.g., MWF 10:00-11:00" required>
                                <label for="schedule">Schedule</label>
                            </div>
                        </div>
                    </div>
                    <button type="submit" class="btn btn-primary mt-3"><i class="fas fa-plus"></i> Add Course</button>
                </form>
            </div>
        </div>

        <div class="dashboard-card mt-5">
            <div class="card-header"><i class="fas fa-list"></i> All Courses</div>
            <div class="card-body p-4">
                <div class="table-responsive">
                    <table class="table table-hover align-middle mb-0">
                        <thead class="table-light">
                            <tr>
                                <th>Course Name</th>
                                <th>Teacher</th>
                                <th>Credits</th>
                                <th>Schedule</th>
                                <th>Description</th>
                            </tr>
                        </thead>
                        <tbody>
                            <%
                                if (courses != null && !courses.isEmpty()) {
                                    for (Course course : courses) {
                            %>
                                <tr>
                                    <td><strong><%= course.getName() %></strong></td>
                                    <td>
                                        <div class="teacher-info"><i class="fas fa-user"></i> <%= course.getTeacherName() %></div>
                                    </td>
                                    <td><span class="badge bg-primary"><%= course.getCredits() %> Credits</span></td>
                                    <td><small class="text-muted"><%= course.getSchedule() %></small></td>
                                    <td><%= course.getDescription() %></td>
                                </tr>
                            <%
                                    }
                                } else {
                            %>
                                <tr>
                                    <td colspan="5" class="text-center text-muted py-4">
                                        <i class="fas fa-book-open fa-2x d-block mb-2"></i> No courses available
                                    </td>
                                </tr>
                            <%
                                }
                            %>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    

    <!-- Scripts -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
