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
   <c:if test="${not empty bankdata}">
        <p style="color:red;">You already have a bank account linked.</p>
        <a href="getbankaccountdetails">Click here to get your Bank Details</a>
    </c:if>
</div>

<div class="form-container">
    <form class="form" id="bank-creation" action="/savebankdetails" method="post">
            <h2>Add your bank details</h2>
            <div>
                <label for="accountHolderName">Account Holder Name</label>
                <input type="text" name="accountholdername" id="accountHolderName" placeholder="Account Holder Name" required>
            </div>
            <span id="holdernameinvalid"></span>

            <div>
                <label for="accountNumber">Account Number</label>
                <input type="text" name="bankaccountnumber" id="accountNumber" placeholder="Account Number" required>
            </div>
            <span id="account-numberinvalid"></span>

            <div>
                <label for="ifscCode">IFSC Code</label>
                <input type="text" name="ifsccode" id="ifscCode" placeholder="IFSC Code" required>
            </div>
            <span id="ifsc-codeinvalid"></span>

            <div>
                <label for="bankName">Bank Name</label>
                <input type="text" name="bankname" id="bankName" placeholder="Bank Name" required>
            </div>
            <span id="bank-nameinvalid"></span>

            <div>
                <label for="phonenumber">Phone Number</label>
                <input type="text" name="phonenumber" id="phonenumber" placeholder="Phone Number" required>
            </div>
            <span id="phonenumberinvalid"></span>

            <div>
                 <label for="address">Address</label>
                 <input type="text" name="address" id="address" placeholder="Address" required>
            </div>
            <span id="addressinvalid"></span>

            <div>
                <label for="depositAmount">Deposit Amount</label>
                <input type="number" name="balance" id="depositAmount" placeholder="Deposit Amount" required>
            </div>
            <span id="deposit-amountinvalid"></span>

            <button onclick="bankCreationValidation(event,'bankdetails','bank-creation')">Submit</button>
        </form>
</div>
<script src="js/bankCreationValidation.js"></script>
</body>
</html>
