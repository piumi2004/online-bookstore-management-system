<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Register | Chapters & Beyond</title>
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Google Fonts - Poppins -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <!-- Common CSS -->
    <link rel="stylesheet" href="../../assets/css/common.css">
    <!-- Page Specific CSS -->
    <link rel="stylesheet" href="../../assets/css/admin-signup.css">
</head>
<body>
    <div class="signup-container">
        <div class="signup-form-container">
            <h1 class="signup-title">Admin Register</h1>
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

            <form id="adminSignupForm" class="signup-form" method="post" action="register">
                <div class="row mb-3">
                    <div class="col-md-6 mb-3 mb-md-0">
                        <input type="text" id="firstName" class="form-control" name="firstName" placeholder="First Name" required>
                    </div>
                    <div class="col-md-6">
                        <input type="text" id="lastName" class="form-control" name="lastName" placeholder="Last Name" required>
                    </div>
                </div>
                
                <div class="form-group mb-3">
                    <input type="email" id="email" class="form-control" name="email" placeholder="Email" required>
                </div>
                
                <div class="form-group mb-3">
                    <input type="password" id="password" class="form-control" name="password" placeholder="Password" required>
                </div>
                
                <div class="password-requirements">
                    <p class="requirement-title">Length: Typically 8-16 characters, sometimes requiring a minimum of 12.</p>
                    <p class="requirement">Uppercase Letters: At least one uppercase letter (A-Z).</p>
                    <p class="requirement">Lowercase Letters: At least one lowercase letter (a-z).</p>
                    <p class="requirement">Numbers: At least one numeric digit (0-9).</p>
                    <p class="requirement">Special Characters: At least one special character (!, @, #, $, etc.).</p>
                </div>
                
                <div class="password-strength-meter mt-3 mb-4">
                    <div class="strength-meter-bar" id="strengthMeter"></div>
                    <p class="strength-text" id="strengthText">Password strength</p>
                </div>
                
                <div class="text-center mt-4">
                    <button type="submit" class="btn btn-signup">SIGN UP</button>
                </div>
                
                <div class="form-message mt-3 text-center" id="signupMessage"></div>
            </form>
        </div>
    </div>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <!-- Page Specific JS -->
    <script src="js/admin-signup.js"></script>
</body>
</html>