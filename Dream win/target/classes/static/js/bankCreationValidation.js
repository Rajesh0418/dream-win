// ✅ Get form and input elements

const accountHolderName = document.getElementById('accountHolderName');
const accountNumber = document.getElementById('accountNumber');
const ifscCode = document.getElementById('ifscCode');
const bankName = document.getElementById('bankName');
const depositAmount = document.getElementById('depositAmount');

// ✅ Error span elements
const accountHolderNameInvalid = document.getElementById('holdernameinvalid');
const accountNumberInvalid = document.getElementById('account-numberinvalid');
const ifscCodeInvalid = document.getElementById('ifsc-codeinvalid');
const bankNameInvalid = document.getElementById('bank-nameinvalid');
const depositAmountInvalid = document.getElementById('deposit-amountinvalid');

// ✅ Validation flags
let isValidAccountHolderName = false;
let isValidAccountNumber = false;
let isValidIfscCode = false;
let isValidPhoneNumber = false;
let isValidAddress = false;
let isValidBankName = false;
let isValidDepositAmount = false;

// ✅ Main validation function
function bankCreationValidation(event, type,bankOperationType) {
    event.preventDefault(); // stop default submission

    const form = document.getElementById(bankOperationType);

    // Reset flags
    isValidAccountHolderName = isValidAccountNumber = isValidIfscCode =
    isValidPhoneNumber = isValidAddress = isValidBankName = isValidDepositAmount = false;

    // Get latest values
    holderNameValidation(accountHolderName.value);
    accountNumberValidation(accountNumber.value);
    ifscCodeValidation(ifscCode.value);
    bankNameValidation(bankName.value);
    depositAmountValidation(depositAmount.value);

    // If bank details form (with phone & address)
    if (type === "bankdetails" || type==="updatebankdetails") {
        const phoneNumber = document.getElementById('phonenumber');
        const address = document.getElementById('address');
        phoneNumberValidation(phoneNumber.value);
        addressValidation(address.value);
    }

    // ✅ Final validation check
    if (isValidAccountHolderName && isValidAccountNumber && isValidIfscCode && isValidBankName && isValidDepositAmount) {
        if (type === 'bankdetails') {
            if (isValidPhoneNumber && isValidAddress) {
                alert("Bank Details Added Successfully!");
                form.submit();
            }
        }
        else if(type ==="updatebankdetails"){
            if (isValidPhoneNumber && isValidAddress) {
                console.log(`${isValidAccountHolderName} ${isValidAccountNumber} ${isValidPhoneNumber} ${isValidAddress} ${isValidDepositAmount} ${isValidBankName} ${isValidIfscCode}`)
                alert("Bank Details updated Successfully!");
                form.submit();
            }
        }
        else {
            alert(`${depositAmount.value} Deposited Successfully! `);
            form.submit();
        }
    }
}

// ✅ Individual field validations

function holderNameValidation(value) {
    if (value === '') {
        setErrorMessage(accountHolderNameInvalid, "❌ Account holder name should not be empty");
    } else if (!/^[A-Za-z\s]+$/.test(value)) {
        setErrorMessage(accountHolderNameInvalid, "❌ Only alphabets allowed");
    } else {
        isValidAccountHolderName = true;
        setSuccessMessage(accountHolderNameInvalid, "✅ Account holder name is valid");
    }
}

function accountNumberValidation(value) {
    if (value === '') {
        setErrorMessage(accountNumberInvalid, "❌ Account number should not be empty");
    } else if (!/^\d{12}$/.test(value)) {
        setErrorMessage(accountNumberInvalid, "❌ Account number must be exactly 12 digits");
    } else {
        isValidAccountNumber = true;
        setSuccessMessage(accountNumberInvalid, "✅ Account number is valid");
    }
}

function ifscCodeValidation(value) {
    if (value === '') {
        setErrorMessage(ifscCodeInvalid, "❌ IFSC code should not be empty");
    } else if (!/^[A-Z]{4}0[A-Z0-9]{6}$/.test(value)) {
        setErrorMessage(ifscCodeInvalid, "❌ Invalid IFSC code format (e.g., SBIN0001234)");
    } else {
        isValidIfscCode = true;
        setSuccessMessage(ifscCodeInvalid, "✅ IFSC code is valid");
    }
}

function phoneNumberValidation(value) {
    const phoneNumberInvalid = document.getElementById('phonenumberinvalid');
    if (value === '') {
        setErrorMessage(phoneNumberInvalid, "❌ Phone number should not be empty");
    } else if (!/^[6-9]\d{9}$/.test(value)) {
        setErrorMessage(phoneNumberInvalid, "❌ Phone number must be 10 digits starting with 6-9");
    } else {
        isValidPhoneNumber = true;
        setSuccessMessage(phoneNumberInvalid, "✅ Phone number is valid");
    }
}

function addressValidation(value) {
    const addressInvalid = document.getElementById('addressinvalid');
    if (value === '') {
        setErrorMessage(addressInvalid, "❌ Address should not be empty");
    } else if (value.length < 5) {
        setErrorMessage(addressInvalid, "❌ Address is too short");
    } else {
        isValidAddress = true;
        setSuccessMessage(addressInvalid, "✅ Address is valid");
    }
}

function bankNameValidation(value) {
    if (value === '') {
        setErrorMessage(bankNameInvalid, "❌ Bank name should not be empty");
    } else if (!/^[A-Za-z\s]+$/.test(value)) {
        setErrorMessage(bankNameInvalid, "❌ Only alphabets allowed");
    } else {
        isValidBankName = true;
        setSuccessMessage(bankNameInvalid, "✅ Bank name is valid");
    }
}

function depositAmountValidation(value) {
    if (value === '') {
        setErrorMessage(depositAmountInvalid, "❌ Deposit amount should not be empty");
    } else if (isNaN(value) || Number(value) < 500) {
        setErrorMessage(depositAmountInvalid, "❌ Deposit must be a number ≥ 500");
    } else {
        isValidDepositAmount = true;
        setSuccessMessage(depositAmountInvalid, "✅ Deposit amount is valid");
    }
}

// ✅ Helper message functions
function setErrorMessage(element, msg) {
    element.innerText = msg;
    element.style.color = 'red';
}

function setSuccessMessage(element, msg) {
    element.innerText = msg;
    element.style.color = 'green';
}
