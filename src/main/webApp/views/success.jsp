<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<%@ page import="org.practice.harshit.model.JobPost" %>
<%@page isELIgnored="false" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <title>Job Post Details</title>
    <!-- Add Bootstrap CSS link -->

    <link
            href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
            rel="stylesheet"
            integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN"
            crossorigin="anonymous">
    <style>
        .card {
            border: 2px solid #343a40; /* Dark border color */
            background-color: #f8f9fa; /* Light background color */
            margin-bottom: 20px;
        }
    </style>

    <link rel="stylesheet" type="text/css" href="style.css">
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark">
    <div class="container">
        <a class="navbar-brand" href="home">Aurora Careers</a>
        <button class="navbar-toggler" type="button"
                data-bs-toggle="collapse" data-bs-target="#navbarNav"
                aria-controls="navbarNav" aria-expanded="false"
                aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto align-items-lg-center gap-lg-3">
                <li class="nav-item"><a class="nav-link" href="home">Home</a></li>
                <li class="nav-item"><a class="nav-link" href="viewalljobs">All Jobs</a></li>
                <li class="nav-item"><a class="nav-link" href="https://x.com/" target="_blank">Contact</a></li>
            </ul>
            <a class="btn btn-secondary ms-lg-4 mt-3 mt-lg-0" href="/addjob">New post</a>
        </div>
    </div>
</nav>

<%
    JobPost myJobPost = (JobPost) request.getAttribute("jobPost");
%>

<main class="page-shell">
    <section class="success-card glass-card text-center">
        <div class="status-icon">&#10003;</div>
        <h2>Role published successfully</h2>
        <p>We pushed your listing to the community board. Share the link with your network and keep an eye on responses.</p>

        <% if (myJobPost != null) { %>
        <ul class="summary-list text-start">
            <li class="summary-item"><span>Role title</span><span><%= myJobPost.getPostProfile() %></span></li>
            <li class="summary-item"><span>Experience</span><span><%= myJobPost.getReqExperience() %> years</span></li>
        </ul>
        <div class="text-start mb-3">
            <h5>Role narrative</h5>
            <p><%= myJobPost.getPostDesc() %></p>
        </div>
        <div class="text-start">
            <h5>Tech stack</h5>
            <ul class="tech-stack">
                <% if (myJobPost.getPostTechStack() != null) { %>
                    <% for (String tech : myJobPost.getPostTechStack()) { %>
                        <li class="tech-pill"><%= tech %></li>
                    <% } %>
                <% } else { %>
                    <li class="tech-pill">Not specified</li>
                <% } %>
            </ul>
        </div>
        <% } else { %>
        <div class="empty-state mt-4">
            Something went wrong while loading your post. Please refresh or try submitting again.
        </div>
        <% } %>

        <div class="d-flex gap-3 flex-wrap justify-content-center mt-4">
            <a href="/addjob" class="btn btn-primary">Create another post</a>
            <a href="/viewalljobs" class="btn btn-secondary">View live board</a>
        </div>
    </section>
</main>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-C6RzsynM9kWDrMNeT87bh95OGNyZPhcTNXj1NW7RuBCsyN/o0jlpcV8Qyq46cDfL"
        crossorigin="anonymous"></script>
</body>
</html>