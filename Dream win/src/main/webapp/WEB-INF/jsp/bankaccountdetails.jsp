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
    <title>User Bank Account Details</title>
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
    <form class="form" id="bank-update" action="/updatebankdetails" method="post">
        <h2>User Bank Account Details</h2>

        <div>
            <label for="accountHolderName">Account Holder Name</label>
            <input type="text" name="accountholdername" id="accountHolderName" placeholder="Account Holder Name" value="${bankdata.accountholdername}">
        </div>
        <span id="holdernameinvalid"></span>

        <div>
            <label for="accountNumber">Account Number</label>
            <input type="text" name="bankaccountnumber" id="accountNumber" placeholder="Account Number" value="${bankdata.bankaccountnumber}">
        </div>
        <span id="account-numberinvalid"></span>

        <div>
            <label for="ifscCode">IFSC Code</label>
            <input type="text" name="ifsccode" id="ifscCode" placeholder="IFSC Code" value="${bankdata.ifsccode}">
        </div>
        <span id="ifsc-codeinvalid"></span>

        <div>
            <label for="bankName">Bank Name</label>
            <input type="text" name="bankname" id="bankName" placeholder="Bank Name" value="${bankdata.bankname}">
        </div>
        <span id="bank-nameinvalid"></span>

        <div>
            <label for="phonenumber">Phone Number</label>
            <input type="text" name="phonenumber" id="phonenumber" placeholder="IFSC Code" value="${bankdata.phonenumber}">
        </div>
        <span id="phonenumberinvalid"></span>

        <div>
             <label for="address">Address</label>
             <input type="text" name="address" id="address" placeholder="IFSC Code" value="${bankdata.address}">
        </div>
        <span id="addressinvalid"></span>


        <div>
            <label for="depositAmount">Available Balance</label>
            <input type="number" name="balance" id="depositAmount" placeholder="Deposit Amount" value="${bankdata.balance}">
        </div>
        <span id="deposit-amountinvalid"></span>

        <div class="align-btn">
             <a href="/home">Cancel</a>
             <button onclick="bankCreationValidation(event,'updatebankdetails','bank-update')">Update Your Data</button>
        </div>
    </form>
</div>

<script src="js/bankCreationValidation.js"></script>
<script src="js/toggle.js"></script>
</body>
</html>
