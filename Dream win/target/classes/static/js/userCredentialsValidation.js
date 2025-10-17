// form data in html element
const email=document.getElementById("email")
const password=document.getElementById("password")

// showing the error msg on each input
const emailinvalid=document.getElementById("emailinvalid")
const passwordinvalid=document.getElementById("passwordinvalid")

//entered invalid credentials
const invalidData=document.getElementById("invalidData")

// regex
const emailRegex=/^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$/
const passwordRegex=/^(?=.*[A-Za-z])(?=.*\d)(?=.*[@#$!%*?&])[A-Za-z\d@#$!%*?&]{8,}$/

let isValidFirstName = false;
let isValidLastName = false;
let isValidEmail = false;
let isValidPassword = false;
let isValidConfirmPassword = false;

//whenever user enter the submit btn then will be called...this is an onclick event
function validation(event,type,formtype){
    event.preventDefault(); //

    const form=document.getElementById(formtype)

    // coversation of each HTML element to values that the user enters

    if(type==="signup") {

        var firstname=document.getElementById("firstname")
        const firstnameinvalid=document.getElementById("firstnameinvalid")

        var lastname=document.getElementById("lastname")
        const lastnamevalid=document.getElementById("lastnameinvalid")

        var confirmPassword = document.getElementById("confirmPassword")
        var cpasswordinvalid = document.getElementById("cpasswordinvalid")


        isValidFirstName = isValidLastName= isValidEmail = isValidPassword = isValidConfirmPassword = false
        // each input validation
        nameValidation(firstname.value,firstnameinvalid,"First")
        nameValidation(lastname.value,lastnameinvalid,"Last")
        emailValidation(email.value)
        passwordValidation(password.value)
        confirmPasswordValidation(password.value, confirmPassword.value)

        console.log(isValidFirstName,isValidLastName, isValidPassword, isValidConfirmPassword, isValidEmail)
        if (isValidFirstName && isValidLastName && isValidEmail && isValidPassword && isValidConfirmPassword) {
            console.log("form submitted")
            alert("Successfully Signed Up! Now you can use our game by signing in")
            form.submit()
        }
    }

    if(type==="login"){

        console.log("form login")
        isValidEmail = isValidPassword = isValidConfirmPassword = false

        // each input validation
        emailValidation(email.value)
        passwordValidation(password.value)

    //    console.log(isValidName, isValidPaword, isValidConfirmPassword, isValidEmail)
        if (isValidEmail && isValidPassword) {
            console.log("successfully logged in submitted")
            form.submit()
        }
    }

}

function nameValidation(unameValue, nameinvalid,uname) {
    if (unameValue === '') {
        setErrorMessage(nameinvalid,`❌ ${uname} name should not be empty`)
    }
    else {
        if(uname==="First"){
            isValidFirstName = true;
            setSuccessMessage(nameinvalid,`✅ ${uname} name is okay`)
        }
        else{
            isValidLastName = true;
            setSuccessMessage(nameinvalid,`✅ ${uname} name is okay`)
        }
    }
}

function emailValidation(emailValue) {
    if (emailValue === '') {
        setErrorMessage(emailinvalid,"❌ Email should not be empty")
    }
    else if (!emailRegex.test(emailValue)) {
        setErrorMessage(emailinvalid,"❌ Email is not in the format")
    }
    else {
        isValidEmail = true;
        setSuccessMessage(emailinvalid,"✅ Email is okay")
    }
}


function passwordValidation(passwordValue) {
    if (passwordValue === '') {
        setErrorMessage(passwordinvalid,"❌ Password should not be empty")
    }
    else if (passwordValue.length < 8) {
        setErrorMessage(passwordinvalid,"❌ Password length should be at least 8 characters")
    }
    else if (!passwordRegex.test(passwordValue)) {
        setErrorMessage(passwordinvalid,"❌ Password should include letters, digits, and special characters (@#$!%*?&)")
    }
    else {
        isValidPassword = true;
        setSuccessMessage(passwordinvalid,"✅ Password is okay")
    }
}

function confirmPasswordValidation(passwordValue,cpasswordValue) {
    if(cpasswordValue===''){
        setErrorMessage(cpasswordinvalid,"❌ Confirm Password should not be empty")
    }
    else if (passwordValue !== cpasswordValue) {
        setErrorMessage(cpasswordinvalid,"❌ Password and Confirm Password should be equal")
    }
    else {
        isValidConfirmPassword = true;
        setSuccessMessage(cpasswordinvalid,"✅ Confirm Password is okay")
    }
}

// error msg
function setErrorMessage(input, msg){
    input.innerText=msg
    input.style.color = 'red';
}

// success msg
function setSuccessMessage(input,msg){
    input.innerText=msg;
    input.style.color = 'green';
}


