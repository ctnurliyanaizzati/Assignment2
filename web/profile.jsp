<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Profile Saved</title>
    <style>
        body { font-family: 'Arial', sans-serif; background-color: #f4f7f6; padding: 40px; }
        .success-card { max-width: 600px; margin: auto; background: white; padding: 30px; border-radius: 10px; box-shadow: 0 4px 8px rgba(0,0,0,0.1); border-top: 5px solid #28a745; }
        h2 { color: #28a745; text-align: center; }
        .info-group { margin-bottom: 15px; border-bottom: 1px solid #eee; padding-bottom: 5px; }
        .label { font-weight: bold; color: #555; }
        .btn-view { display: block; text-align: center; margin-top: 20px; padding: 10px; background: #007bff; color: white; text-decoration: none; border-radius: 5px; }
    </style>
</head>
<body>

<div class="success-card">
    <h2>✔ Profile Successfully Saved!</h2>
    <hr>
    <div class="info-group">
        <span class="label">Full Name:</span> ${userProfile.name}
    </div>
    <div class="info-group">
        <span class="label">Student ID:</span> ${userProfile.studentId}
    </div>
    <div class="info-group">
        <span class="label">Program:</span> ${userProfile.program}
    </div>
    <div class="info-group">
        <span class="label">Email:</span> ${userProfile.email}
    </div>
    
    <div class="info-group">
        <span class="label">Hobbies:</span> ${userProfile.hobbies}
    </div>
    
    <p><strong>Self-Intro:</strong><br> ${userProfile.intro}</p>

    <a href="viewProfiles.jsp" class="btn-view">View All Registered Profiles</a>
</div>

</body>
</html>