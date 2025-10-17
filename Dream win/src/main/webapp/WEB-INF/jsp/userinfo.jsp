<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

    <%-- Example: check if user is logged in --%>
    <c:if test="${empty userdata}">
        <c:redirect url="index.html"/>
    </c:if>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>User Info</title>
    <link href="css/logincss.css" rel="stylesheet">
    <link href="css/homecss.css" rel="stylesheet">
    <link rel="icon" href="pictures/urlicon.png" type="image/png">
    <style>
        form {
            max-width: 700px;
            width: 100%;
        }
        label {
            font-weight: bolder;
        }
        .align-btn{
             display:flex;
             justify-center:space-between;
             gap:40px;
        }
        .align-btn a{
              background-color:red;
              color:white;
              font-weight:bold;
              padding:10px 20px;
              text-align:center;
              border-radius:10px;
              text-decoration:none;

        }
    </style>
</head>
<body>
<div class="title-bar">
    <div class="logoandmenu">
            <img class="menu-img" src="pictures/menu.png" onclick="toggleMenu()"/>
            <div class="sidebar" id="sidebar">
                  <div class="menu-closer">
                    <img src="pictures/menuCloser.png" height="30px" width="35px" onclick="menuCloser()"/>
                  </div>
                  <div class="menu-list">
                    <a href="/home">Home</a>
                    <a href="/userinfo">User Info</a>
                    <a href="/deposit">Deposit</a>
                    <a href="/addbankdetails">New Bank Account</a>
                    <a href="/getbankaccountdetails">Bank Details</a>
                    <a href="/contactus">Contact Us</a>
                    <a href="aboutGame.html">About Game</a>
                    <a href="/deleteuser" onclick="return confirm('Are you sure you want to delete your account?');">Delete Account</button></a>
                    <a href="/logout">Logout</a>
                  </div>
            </div>
        <img src="pictures/logo.png" height="40px" width="45px"/>
    </div>
    <h1>RC Lottery Game</h1>
    <span class="username">${userdata.firstname}</span>
</div>

<div class="form-container">
    <form class="form" action="/updateuserdata" method="POST">
        <h2>User Information</h2>

        <label for="firstname">Firstname</label>
        <input type="text" name="firstname" id="firstname" placeholder="Firstname" value="${userdata.getFirstname()}">
        <span id="firstnameinvalid"></span>

        <label for="lastname">Lastname</label>
        <input type="text" name="lastname" id="lastname" placeholder="Lastname" value="${userdata.getLastname()}">
        <span id="lastnameinvalid"></span>

        <label for="email">E-mail</label>
        <input type="text" name="email" id="email" placeholder="Email" value="${userdata.getEmail()}">
        <span id="emailinvalid"></span>

        <label for="password">Password</label>
        <div class="showPassword">
            <input type="password" name="password" id="password" placeholder="Password" value="${userdata.getPassword()}">
            <span id="toggle-showPassword" onclick="togglePassword(this,'password')">🙈</span>
        </div>
        <span id="passwordinvalid"></span>

        <span id="bank-nameinvalid"></span>
        <div class="align-btn">
            <a href="/home">Cancel</a>
            <button type="submit" onclick='updateUserData()'>Update Your Data</button>
        </div>
    </form>
</div>
<script src="js/toggle.js"></script>
<script>
    function updateUserData(){
          alert("Your data is updated successfully!!!")
    }
</script>
</body>
</html>
