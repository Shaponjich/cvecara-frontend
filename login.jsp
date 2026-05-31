<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Cvećara - Prijava na sistem</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light d-flex align-items-center" style="height: 100vh;">

    <div class="container" style="max-width: 400px;">
        <div class="card shadow">
            <div class="card-header bg-primary text-white text-center py-3">
                <h4 class="mb-0">Prijava na sistem</h4>
            </div>
            <div class="card-body p-4">
                
                <% 
                    String poruka = (String) request.getAttribute("poruka");
                    if (poruka != null) {
                %>
                    <div class="alert alert-danger text-center py-2" role="alert">
                        <%= poruka %>
                    </div>
                <% } %>

                <form action="login" method="POST">
                    <div class="mb-3">
                        <label class="form-label">Email adresa</label>
                        <input type="email" name="email" class="form-control" placeholder="primer@cvecara.com" required>
                    </div>
                    
                    <div class="mb-4">
                        <label class="form-label">Lozinka</label>
                        <input type="password" name="lozinka" class="form-control" placeholder="********" required>
                    </div>

                    <button type="submit" class="btn btn-primary w-100 py-2 fw-bold">Prijavi se</button>
                </form>
                
                <div class="text-center mt-3 text-muted" style="font-size: 0.9rem;">
                    <div>Admin: admin@cvecara.com / admin123</div>
                    <div>Radnik: radnik@cvecara.com / radnik123</div>
                </div>

            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>