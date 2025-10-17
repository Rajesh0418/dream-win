<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<c:if test="${empty userdata}">
    <c:redirect url="index.html"/>
</c:if>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Lottery Game</title>
    <link href="pictures/urlicon.png" rel="icon">
    <link href="css/homecss.css" rel="stylesheet">
    <style>
        /* Username and Logout */
        .balanceAndUsername{
          display: flex;
          gap:20px;
        }
        .balanceAndUsername span{
           font-size:25px;
           font-weight:bold;
           border-bottom:2px solid yellow;
        }
        .balance{
             display:flex;
        }
        .balance h3{
            padding-top:5px;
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
                    <a href="/deleteuser" onclick="return confirm('Are you sure you want to delete your account?');">Delete Account</a>
                    <a href="/logout">Logout</a>
                </div>
            </div>

            <img src="pictures/logo.png" height="40px" width="45px"/>
        </div>
        <h1>RC Lottery Game</h1>
        <div class="balanceAndUsername">
            <div class="balance">
                <h2 style="padding-left:20px; color:yellow;">Balance:</h2>
                <h3 id="availablebalance">${bankdata.balance}</h3>
            </div>
            <span>${userdata.firstname}</span>
        </div>
    </div>

    <div class="container">
        <div class="lotteryPrizes"></div>
        <h1 class="reward" id="reward"></h1>
        <button id="resultbtn">Pick a card</button>
    </div>

    <script src="js/home.js"></script>
    <script src="js/toggle.js"></script>
</body>
</html>
