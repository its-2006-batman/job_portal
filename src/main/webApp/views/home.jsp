<%@ page language="java" contentType="text/html; charset=UTF-8"
		 pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<title> Job Portal</title>


	<link
			href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
			rel="stylesheet"
			integrity="sha384-T3c6CoIi6uLrA9TneNEoa7RxnatzjcDSCmG1MXxSR1GAsXEV/Dwwykc2MPK8M2HN"
			crossorigin="anonymous">
	<link rel="stylesheet" type="text/css" href="style.css">
	<link rel="stylesheet" type="text/css" href="style1.css">

</head>
<body>

<nav class="navbar navbar-expand-lg navbar-dark">
	<div class="container">
		<a class="navbar-brand" href="home">Aurora Careers</a>
		<button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"
				aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
			<span class="navbar-toggler-icon"></span>
		</button>

		<div class="collapse navbar-collapse" id="navbarNav">
			<ul class="navbar-nav ms-auto align-items-lg-center gap-lg-3">
				<li class="nav-item"><a class="nav-link active" href="home">Home</a></li>
				<li class="nav-item"><a class="nav-link" href="viewalljobs">All Jobs</a></li>
				<li class="nav-item"><a class="nav-link" href="https://google.com/" target="_blank">Contact</a></li>
			</ul>
			<a class="btn btn-primary ms-lg-4 mt-3 mt-lg-0" href="/addjob">Post a Job</a>
		</div>
	</div>
</nav>

<main class="page-shell">
	<section class="hero container">
		<div class="hero-content">
			<p class="eyebrow">Curated tech opportunities</p>
			<h1>Design your next career leap with confidence.</h1>
			<p>Track live positions, craft hiring campaigns, and connect talent with teams across the globe - all from a single streamlined workspace.</p>
			<div class="hero-actions">
				<a href="/addjob" class="btn btn-primary">Create Job Post</a>
				<a href="/viewalljobs" class="btn btn-secondary">Browse Open Roles</a>
			</div>
			<div class="hero-stats">
				<div class="stat-card">
					<h3>120+</h3>
					<span>Opportunities curated weekly</span>
				</div>
				<div class="stat-card">
					<h3>48 hrs</h3>
					<span>Avg. time to publish</span>
				</div>
				<div class="stat-card">
					<h3>4.9 / 5</h3>
					<span>Community score</span>
				</div>
			</div>
		</div>
		<div class="hero-illustration">
			<div class="floating-card glass-card">
				<div class="glow-ring"></div>
				<h4>Live roles in review</h4>
				<div class="badge-grid">
					<span class="info-chip">Backend Lead</span>
					<span class="info-chip">Product Manager</span>
					<span class="info-chip">AI Engineer</span>
					<span class="info-chip">Cloud Architect</span>
				</div>
				<div class="callout-grid mt-4">
					<div class="callout">
						<span>Pipeline</span>
						<strong>37 candidates</strong>
					</div>
					<div class="callout">
						<span>Interviews this week</span>
						<strong>14 scheduled</strong>
					</div>
				</div>
				<div class="floating-pill">Avg. 8 LPA</div>
				<div class="floating-pill">Hybrid slots</div>
			</div>
		</div>
	</section>

	<section class="container quick-links">
		<div class="quick-link-card glass-card">
			<h5>Launch a posting</h5>
			<p>Craft detailed job descriptions with smart defaults.</p>
			<a href="/addjob" class="btn btn-outline-light btn-sm">Start drafting</a>
		</div>
		<div class="quick-link-card glass-card">
			<h5>Monitor submissions</h5>
			<p>Keep a pulse on applicants and iterate quickly.</p>
			<a href="/viewalljobs" class="btn btn-outline-light btn-sm">Review listings</a>
		</div>
		<div class="quick-link-card glass-card">
			<h5>Community insights</h5>
			<p>Tap into Telusko learning paths and mentors.</p>
			<a href="https://telusko.com/" target="_blank" class="btn btn-outline-light btn-sm">Explore guides</a>
		</div>
	</section>
</main>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-C6RzsynM9kWDrMNeT87bh95OGNyZPhcTNXj1NW7RuBCsyN/o0jlpcV8Qyq46cDfL"
		crossorigin="anonymous"></script>
</body>
</html>