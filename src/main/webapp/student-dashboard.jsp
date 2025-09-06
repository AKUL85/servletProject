<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.coursemanagement.model.User" %>
<%@ page import="com.coursemanagement.model.Course" %>
<%@ page import="java.util.List" %>

<%
    User user = (User) session.getAttribute("user");
    if (user == null || !"STUDENT".equals(user.getRole())) {
        response.sendRedirect("login");
        return;
    }

    String success = (String) session.getAttribute("success");
    String error = (String) session.getAttribute("error");

    List<Course> enrolledCourses = (List<Course>) request.getAttribute("enrolledCourses");
    List<Course> availableCourses = (List<Course>) request.getAttribute("availableCourses");

    // Remove messages after showing them (like <c:remove>)
    if (success != null) session.removeAttribute("success");
    if (error != null) session.removeAttribute("error");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Dashboard - EduFlow</title>
    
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
            --card-bg-light: rgba(255, 255, 255, 0.9);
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
            box-shadow: 0 4px 30px rgba(0, 0, 0, 0.1);
        }

        .welcome-card {
            background: linear-gradient(135deg, var(--primary-purple), var(--primary-blue));
            color: var(--text-light);
            padding: 40px;
            border-radius: 1.5rem;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.25);
            position: relative;
            overflow: hidden;
            transition: transform 0.3s ease;
        }

        .welcome-card:hover {
            transform: translateY(-5px);
        }
        
        .welcome-title {
            font-size: 2.5rem;
            font-weight: bold;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.2);
        }

        .welcome-subtitle {
            font-size: 1.25rem;
            opacity: 0.9;
        }

        .student-icon i {
            font-size: 5rem;
            color: rgba(255, 255, 255, 0.3);
        }

        .alert {
            border-radius: 0.75rem;
            font-weight: 500;
            border: none;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }

        .alert-success {
            background-color: #d4edda;
            color: #155724;
        }

        .alert-danger {
            background-color: #f8d7da;
            color: #721c24;
        }

        .dashboard-card {
            background: var(--card-bg-light);
            backdrop-filter: blur(10px);
            border-radius: 1.5rem;
            box-shadow: 0 6px 20px rgba(0, 0, 0, 0.1);
            overflow: hidden;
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

        .course-card {
            background: white;
            border-radius: 1rem;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.08);
            padding: 25px;
            height: 100%;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .course-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
        }

        .course-card.enrolled {
            border: 2px solid var(--primary-blue);
        }

        .course-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 15px;
        }

        .course-title {
            font-weight: 600;
            color: var(--primary-purple);
        }

        .course-credits {
            background: linear-gradient(45deg, #00c6ff, #0072ff);
            color: white;
            padding: 5px 12px;
            border-radius: 0.5rem;
            font-weight: 500;
            font-size: 0.9rem;
            box-shadow: 0 2px 8px rgba(0, 114, 255, 0.3);
        }

        .course-content {
            flex-grow: 1;
        }

        .course-teacher, .course-schedule {
            color: #6c757d;
            font-size: 0.9rem;
            display: flex;
            align-items: center;
            gap: 8px;
            margin-bottom: 8px;
        }

        .course-teacher i, .course-schedule i {
            color: var(--primary-blue);
        }

        .course-description {
            font-size: 0.95rem;
            color: #495057;
            margin-top: 15px;
        }

        .course-actions {
            margin-top: 20px;
        }

        .btn-primary {
            background: linear-gradient(45deg, var(--primary-purple), var(--primary-blue));
            border: none;
            border-radius: 0.75rem;
            padding: 12px 25px;
            font-weight: 600;
            box-shadow: 0 4px 15px rgba(0,0,0,0.2);
            transition: all 0.3s ease;
            width: 100%;
        }

        .btn-primary:hover {
            background: linear-gradient(45deg, var(--primary-blue), var(--primary-purple));
            box-shadow: 0 6px 20px rgba(0,0,0,0.3);
            transform: translateY(-2px);
        }
        
        .enrollment-badge {
            background-color: #28a745;
            color: white;
            font-weight: 600;
            padding: 5px 15px;
            border-radius: 0.75rem;
            display: inline-block;
            margin-top: 10px;
            box-shadow: 0 2px 8px rgba(40, 167, 69, 0.3);
        }
        
        .empty-state {
            text-align: center;
            padding: 50px 0;
            color: #6c757d;
        }
        
        .empty-state i {
            font-size: 3rem;
            color: #c0c0c0;
            margin-bottom: 15px;
        }
        
        .empty-state h5 {
            font-weight: 600;
            margin-bottom: 5px;
        }

        /* Animations */
        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        .animate-slide-up {
            animation: slideUp 0.6s ease-out forwards;
        }
        
        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }
        .animate-fade-in {
            animation: fadeIn 0.5s ease-in forwards;
        }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg sticky-top">
        <div class="container">
            <a class="navbar-brand" href="student-dashboard.jsp">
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
        <div class="row mb-5">
            <div class="col-12">
                <div class="welcome-card animate-slide-up">
                    <div class="row align-items-center">
                        <div class="col-md-8">
                            <h1 class="welcome-title">Welcome, <%= user.getFullName() %>!</h1>
                            <p class="welcome-subtitle">Continue your learning journey</p>
                        </div>
                        <div class="col-md-4 text-end d-none d-md-block">
                            <div class="student-icon">
                                <i class="fas fa-user-graduate"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <%
            if (success != null) {
        %>
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <i class="fas fa-check-circle"></i>
                <%= success %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <%
            }
            if (error != null) {
        %>
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="fas fa-exclamation-triangle"></i>
                <%= error %>
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        <%
            }
        %>

        <div class="row mb-5">
            <div class="col-12">
                <div class="dashboard-card animate-slide-up">
                    <div class="card-header">
                        <h4><i class="fas fa-book"></i> My Enrolled Courses</h4>
                    </div>
                    <div class="card-body p-4">
                        <%
                            if (enrolledCourses != null && !enrolledCourses.isEmpty()) {
                        %>
                            <div class="row g-4">
                                <%
                                    int idx = 0;
                                    for (Course course : enrolledCourses) {
                                %>
                                    <div class="col-md-6 col-lg-4">
                                        <div class="course-card enrolled animate-fade-in" style="animation-delay: <%= idx * 0.1 %>s">
                                            <div>
                                                <div class="course-header">
                                                    <h5 class="course-title"><%= course.getName() %></h5>
                                                    <span class="course-credits"><%= course.getCredits() %> Credits</span>
                                                </div>
                                                <div class="course-content">
                                                    <div class="course-teacher">
                                                        <i class="fas fa-user"></i>
                                                        <%= course.getTeacherName() %>
                                                    </div>
                                                    <div class="course-schedule">
                                                        <i class="fas fa-clock"></i>
                                                        <%= course.getSchedule() %>
                                                    </div>
                                                    <p class="course-description"><%= course.getDescription() %></p>
                                                </div>
                                            </div>
                                            <div class="mt-auto text-end">
                                                <div class="enrollment-badge">
                                                    <i class="fas fa-check-circle"></i> Enrolled
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                <%
                                    idx++;
                                    }
                                %>
                            </div>
                        <%
                            } else {
                        %>
                            <div class="empty-state">
                                <i class="fas fa-book-open"></i>
                                <h5>No enrolled courses</h5>
                                <p>Start your learning journey by enrolling in courses below.</p>
                            </div>
                        <%
                            }
                        %>
                    </div>
                </div>
            </div>
        </div>

        <div class="row">
            <div class="col-12">
                <div class="dashboard-card animate-slide-up">
                    <div class="card-header">
                        <h4><i class="fas fa-plus-circle"></i> Available Courses</h4>
                    </div>
                    <div class="card-body p-4">
                        <%
                            if (availableCourses != null && !availableCourses.isEmpty()) {
                        %>
                            <div class="row g-4">
                                <%
                                    int idx2 = 0;
                                    for (Course course : availableCourses) {
                                %>
                                    <div class="col-md-6 col-lg-4">
                                        <div class="course-card available animate-fade-in" style="animation-delay: <%= idx2 * 0.1 %>s">
                                            <div>
                                                <div class="course-header">
                                                    <h5 class="course-title"><%= course.getName() %></h5>
                                                    <span class="course-credits"><%= course.getCredits() %> Credits</span>
                                                </div>
                                                <div class="course-content">
                                                    <div class="course-teacher">
                                                        <i class="fas fa-user"></i>
                                                        <%= course.getTeacherName() %>
                                                    </div>
                                                    <div class="course-schedule">
                                                        <i class="fas fa-clock"></i>
                                                        <%= course.getSchedule() %>
                                                    </div>
                                                    <p class="course-description"><%= course.getDescription() %></p>
                                                </div>
                                            </div>
                                            <div class="mt-auto">
                                                <form method="post" action="enroll">
                                                    <input type="hidden" name="courseId" value="<%= course.getId() %>">
                                                    <button type="submit" class="btn btn-primary">
                                                        <i class="fas fa-plus"></i> Enroll Now
                                                    </button>
                                                </form>
                                            </div>
                                        </div>
                                    </div>
                                <%
                                    idx2++;
                                    }
                                %>
                            </div>
                        <%
                            } else {
                        %>
                            <div class="empty-state">
                                <i class="fas fa-book"></i>
                                <h5>No available courses</h5>
                                <p>Please check back later for new courses.</p>
                            </div>
                        <%
                            }
                        %>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="js/script.js"></script>
</body>
</html>