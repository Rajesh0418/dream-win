<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Contact Us - RC Lottery Game</title>
    <link rel="icon" href="pictures/urlicon.png" type="image/png">
    <link href="css/logincss.css" rel="stylesheet">
    <style>
    label{
        font-weight:bold;
    }
    </style>
</head>
<body>

<div class="title">
    <img alt="logo" src="/pictures/logo.png" />
    <h1>RC Lottery Game</h1>
    <h2><a href="/home" style="color:white; text-decoration:none;font-size:1.9rem;">Home</a></h2>
</div>

<div class="form-container">
    <form class="form" action="/sendmessage" method="post">
        <h2>Contact Us</h2>
        <label for="name">Your Name</label>
        <input id="name" name="name" type="text" placeholder="Enter your name" autocomplete="name" required>

        <label for="email">Your Email</label>
        <input id="email" name="email" type="email" placeholder="Enter your email" autocomplete="email" required>

        <label for="subject">Subject</label>
        <input id="subject" name="subject" type="text" placeholder="Enter subject" required>

        <label for="message">Message</label>
        <textarea id="message" name="message" placeholder="Type your message here..." required></textarea>

        <button type="submit">Send Message</button>
    </form>
</div>

</body>
</html>
