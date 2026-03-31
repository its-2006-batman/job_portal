<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" isELIgnored="false"%>
<%@ page import="java.util.List" %>
<%@ page import="org.practice.harshit.model.JobPost" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Job Post List</title>
    <link
            href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
            rel="stylesheet"
            integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN"
            crossorigin="anonymous">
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
                <li class="nav-item"><a class="nav-link active" href="viewalljobs">All Jobs</a></li>
                <li class="nav-item"><a class="nav-link" href="https://youtube.com/" target="_blank">Contact</a></li>
            </ul>
            <a class="btn btn-primary ms-lg-4 mt-3 mt-lg-0" href="/addjob">Post a role</a>
        </div>
    </div>
</nav>


<%
    List<JobPost> jobPosts = (List<JobPost>) request.getAttribute("jobPosts");
%>

<main class="page-shell">
    <section class="container">
        <div class="d-flex flex-column flex-lg-row align-items-lg-center justify-content-between mb-4 gap-3">
            <div>
                <p class="eyebrow">Live openings</p>
                <h2>Browse every opportunity currently in review.</h2>
                <p class="text-muted mb-0">Filter by stack, seniority, or search by keyword to find the right fit.</p>
            </div>
            <a href="/addjob" class="btn btn-primary">Add a posting</a>
        </div>

        <div class="filters glass-card">
            <input type="text" class="form-control" placeholder="Search roles (e.g. backend, product)">
            <select class="form-select">
                <option>Filter by experience</option>
                <option value="0-2">0-2 years</option>
                <option value="3-5">3-5 years</option>
                <option value="6+">6+ years</option>
            </select>
            <select class="form-select">
                <option>Sort</option>
                <option value="new">Newest first</option>
                <option value="exp">Experience (asc)</option>
            </select>
        </div>

        <div class="job-grid">
            <%
                if (jobPosts != null && !jobPosts.isEmpty()) {
                    for (JobPost jobPost : jobPosts) {
                        List<String> techStack = jobPost.getPostTechStack();
            %>
            <article class="job-card">
                <h5><%= jobPost.getPostProfile() %></h5>
                <div class="job-meta">
                    <span>ID: <%= jobPost.getPostId() %></span>
                    <span><%= jobPost.getReqExperience() %> yrs exp</span>
                </div>
                <p><%= jobPost.getPostDesc() %></p>
                <div>
                    <strong>Tech stack</strong>
                    <ul class="tech-stack mt-2">
                        <%
                            if (techStack != null && !techStack.isEmpty()) {
                                for (String tech : techStack) {
                        %>
                        <li class="tech-pill"><%= tech %></li>
                        <%
                                }
                            } else {
                        %>
                        <li class="tech-pill">Flexible</li>
                        <%
                            }
                        %>
                    </ul>
                </div>
            </article>
            <%
                    }
                } else {
            %>
            <div class="empty-state">
                No job posts available yet. Be the first to <a href="/addjob">create one</a>.
            </div>
            <%
                }
            %>
        </div>
    </section>
</main>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-C6RzsynM9kWDrMNeT87bh95OGNyZPhcTNXj1NW7RuBCsyN/o0jlpcV8Qyq46cDfL"
        crossorigin="anonymous"></script>
</body>
</html>