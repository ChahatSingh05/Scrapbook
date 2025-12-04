<link rel="stylesheet" href="assets/style.css">

<div class="container">
    <h2>Create Account</h2>

    <form action="SignupServlet" method="post">
        <input type="text" name="name" placeholder="Full Name" required>
        <input type="email" name="email" placeholder="Email" required>
        <input type="password" name="password" placeholder="Password" required>
        <button type="submit">Sign Up</button>
    </form>

    <p>Already have an account? <a href="login.jsp">Login</a></p>
</div>
