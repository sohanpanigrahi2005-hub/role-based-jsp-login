<html>
<head>
<title>Role Based Login</title>
<style>
body{
font-family: Arial;
background: linear-gradient(to right, #4facfe, #00f2fe);
display:flex;
justify-content:center;
align-items:center;
height:100vh;
}
.login-box{
background:white;
padding:30px;
border-radius:10px;
box-shadow:0px 0px 10px gray;
width:300px;
text-align:center;
}
h2{
color:#333;
}
input, select{
width:90%;
padding:8px;
margin:8px;
border-radius:5px;
border:1px solid #ccc;
}
button{
background:#4facfe;
color:white;
border:none;
padding:10px;
width:100%;
border-radius:5px;
font-size:16px;
cursor:pointer;
}
button:hover{
background:#2c869f;
}
</style>
</head>
<body>
<div class="login-box">
<h2>Login Page</h2>
<form action="login.jsp" method="post">
<input type="text" name="username" placeholder="Enter Username" required>
<input type="password" name="password" placeholder="Enter Password" required>
<select name="role">
<option value="admin">Admin</option>
<option value="student">Student</option>
</select>
<br><br>
<button type="submit">Login</button>
</form>
<%
String user = request.getParameter("username");
String role = request.getParameter("role");
if(user != null && role != null)
{
    if(role.equals("admin"))
    {
        response.sendRedirect("adminDs.jsp?user=" + user);
    }
    else if(role.equals("student"))
    {
        response.sendRedirect("studentDs.jsp?user=" + user);
    }
}
%>

</div>

</body>
</html>