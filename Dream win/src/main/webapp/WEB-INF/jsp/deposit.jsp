<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%-- Example: check if user is logged in --%>

    <c:if test="${empty userdata}">
        <c:redirect url="index.html"/>
    </c:if>
    <c:if test="${empty bankdata}">
        <p style="color:red;">Sorry we did not have your bank details</p>
        <a href="bankaccountcreation">Click here to add your bank details</a>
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
        .havingBankAccWarning{
                    display:flex;
                    flex-direction:column;
                    align-items:center;
                    font-weight:bold;
                }
                .havingBankAccWarning p{
                     font-size:40px;
                 }

    </style>
</head>
<body>
<div class="title-bar">
    <div class="logoandmenu">
          <img src="pictures/logo.png" height="40px" width="45px"/>
    </div>
    <h1>RC Lottery Game</h1>
    <span class="username">${userdata.firstname}</span>
</div>

<div class="havingBankAccWarning">
</div>

<div class="form-container">
    <form class="form" id="bank-deposit-amount" action="/adddepositamt" method="post">
        <h2>Deposit Amount</h2>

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
            <label for="depositAmount">Deposit Amount</label>
            <input type="number" name="balance" id="depositAmount" placeholder="Deposit Amount" value="${bankdata.balance}">
        </div>
        <span id="deposit-amountinvalid"></span>

        <div class="align-btn">
             <a href="/home">Cancel</a>
             <button  onclick="bankCreationValidation(event,'deposit','bank-deposit-amount')">Update Your Data</button>
        </div>
    </form>
</div>

<script src="js/bankCreationValidation.js"></script>
<script src="js/toggle.js"></script>
</body>
</html>
