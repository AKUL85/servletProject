<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.coursemanagement.model.User" %>
<%@ page import="java.util.List" %>

<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"TEACHER".equals(user.getRole())) {
        response.sendRedirect("login");
        return;
    }

    List<User> students = (List<User>) request.getAttribute("students");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Course Students - EduFlow</title>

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
            transition: all 0.3s ease;
        }

        .navbar-brand .fas, .navbar-brand span {
            font-weight: 700;
        }
        
        .nav-link {
            transition: color 0.3s ease, transform 0.2s ease;
        }
        
        .nav-link:hover {
            color: var(--primary-blue) !important;
            transform: translateY(-2px);
        }

        .dashboard-card {
            background: var(--card-bg-light);
            backdrop-filter: blur(10px);
            border-radius: 1.5rem;
            box-shadow: 0 6px 20px rgba(0,0,0,0.1);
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
        
        .table-responsive {
            border-radius: 1rem;
            overflow: hidden;
        }
        
        .table {
            background: white;
            border-collapse: separate;
            border-spacing: 0;
        }

        .table thead th {
            font-weight: 600;
            color: #555;
            border-bottom: 2px solid rgba(0,0,0,0.1);
            background-color: #f8f9fa;
        }

        .table-hover tbody tr:hover {
            background-color: rgba(0, 0, 0, 0.03);
            transition: background-color 0.2s ease;
            transform: scale(1.01);
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }

        .student-info {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .student-info .fas {
            color: var(--primary-purple);
        }

        .badge {
            font-size: 0.85rem;
            font-weight: 500;
            padding: 0.5em 0.8em;
            border-radius: 0.5rem;
        }
        
        .badge.bg-light {
            background-color: #e9ecef !important;
            color: #495057 !important;
        }

        .empty-state {
            text-align: center;
            padding: 50px 0;
            color: #777;
        }

        .empty-state .fas {
            font-size: 4rem;
            color: #ced4da;
            margin-bottom: 20px;
        }
        
        .empty-state h5 {
            font-weight: 500;
            color: #555;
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

        /* Animations */
        @keyframes slideInUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        .animate-slide-up {
            animation: slideInUp 0.6s ease-out forwards;
        }

        .animate-fade-in {
            animation: fadeIn 0.5s ease-in forwards;
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg sticky-top">
        <div class="container">
            <a class="navbar-brand" href="dashboard">
                <i class="fas fa-graduation-cap gradient-text"></i>
                <span class="gradient-text fw-bold">EduFlow</span>
            </a>
            <div class="navbar-nav ms-auto">
                <a class="nav-link" href="dashboard">
                    <i class="fas fa-arrow-left"></i> Back to Dashboard
                </a>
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
        <div class="row">
            <div class="col-12">
                <div class="dashboard-card animate-slide-up">
                    <div class="card-header">
                        <h4><i class="fas fa-users"></i> Enrolled Students</h4>
                    </div>
                    <div class="card-body p-4">
                        <%
                            if (students != null && !students.isEmpty()) {
                        %>
                            <div class="table-responsive">
                                <table class="table table-hover align-middle mb-0">
                                    <thead>
                                        <tr>
                                            <th>#</th>
                                            <th>Student Name</th>
                                            <th>Username</th>
                                            <th>Email</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <%
                                            int index = 1;
                                            for (User student : students) {
                                        %>
                                            <tr class="animate-fade-in" style="animation-delay: <%= (index - 1) * 0.1 %>s">
                                                <td><%= index %></td>
                                                <td>
                                                    <div class="student-info">
                                                        <i class="fas fa-user-graduate text-primary"></i>
                                                        <strong><%= student.getFullName() %></strong>
                                                    </div>
                                                </td>
                                                <td>
                                                    <span class="badge bg-light text-dark"><%= student.getUsername() %></span>
                                                </td>
                                                <td>
                                                    <a href="mailto:<%= student.getEmail() %>" class="text-decoration-none text-muted">
                                                        <i class="fas fa-envelope me-1"></i> <%= student.getEmail() %>
                                                    </a>
                                                </td>
                                            </tr>
                                        <%
                                                index++;
                                            }
                                        %>
                                    </tbody>
                                </table>
                            </div>
                        <%
                            } else {
                        %>
                            <div class="empty-state">
                                <i class="fas fa-user-slash"></i>
                                <h5>No students enrolled</h5>
                                <p>No students have enrolled in this course yet.</p>
                            </div>
                        <%
                            }
                        %>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <script> src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="js/script.js"></script>
</body>
</html>