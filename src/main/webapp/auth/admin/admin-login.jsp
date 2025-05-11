<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Login | Chapters & Beyond</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Google Fonts - Poppins -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <!-- Common CSS -->
    <link rel="stylesheet" href="../../assets/css/common.css">
    <!-- Page Specific CSS -->
    <link rel="stylesheet" href="../../assets/css/admin-login.css">
</head>
<body>
    <div class="login-container">
        <div class="login-form-container">
            <h1 class="login-title">ADMIN LOG IN</h1>

            <%
                String error = request.getParameter("error");
                if (error != null && !error.isEmpty()) {
            %>
            <div class="alert alert-danger">
                <%= error %>
            </div>
            <%
                }
            %>
            
            <form id="adminLoginForm" class="login-form" method="post" action="login">
                <div class="form-group mb-4">
                    <input type="text" id="employeeId" class="form-control" name="empId" placeholder="Employee ID" required>
                </div>
                
                <div class="form-group mb-4">
                    <input type="password" id="password" class="form-control" name="password" placeholder="Password" required>
                </div>
                
                <div class="text-center mt-5">
                    <button type="submit" class="btn btn-login">SIGN IN</button>
                </div>
                
                <div class="form-message mt-3 text-center" id="loginMessage"></div>
            </form>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <!-- Page Specific JS -->
    <script src="js/admin-login.js"></script>
</body>
</html>