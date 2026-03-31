<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Create Job Post | Aurora Careers</title>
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
                <li class="nav-item"><a class="nav-link" href="home">Home</a></li>
                <li class="nav-item"><a class="nav-link" href="viewalljobs">All Jobs</a></li>
                <li class="nav-item"><a class="nav-link" href="https://instagram.com/" target="_blank">Contact</a></li>
            </ul>
            <a class="btn btn-primary ms-lg-4 mt-3 mt-lg-0" href="/viewalljobs">Live roles</a>
        </div>
    </div>
</nav>
<main class="page-shell">
    <section class="container form-wrapper">
        <div class="info-panel glass-card">
            <p class="eyebrow">Guided steps</p>
            <h2>Launch a polished job post in minutes.</h2>
            <p class="text-muted">Explain the mission, call out requirements, and help candidates understand how they will create impact.</p>
            <ul class="timeline">
                <li class="timeline-step">
                    <div>
                        <strong>1. Essentials</strong>
                        <p class="mb-0">Share the title, team, and internal reference ID.</p>
                    </div>
                </li>
                <li class="timeline-step">
                    <div>
                        <strong>2. Narrative</strong>
                        <p class="mb-0">Describe the problems to solve and stack preferences.</p>
                    </div>
                </li>
                <li class="timeline-step">
                    <div>
                        <strong>3. Publish</strong>
                        <p class="mb-0">Review and share instantly with the community.</p>
                    </div>
                </li>
            </ul>
        </div>
        <div class="form-card glass-card">
            <h2>Post a new opportunity</h2>
            <p>Complete the form and we will surface your role on the home feed within minutes.</p>
            <form action="handleForm" method="post">
                <div class="input-grid mb-3">
                    <div>
                        <label for="postId" class="form-label">Internal Post ID</label>
                        <input type="text" class="form-control" id="postId" name="postId" placeholder="e.g. TEL-ENG-204" required>
                    </div>
                    <div>
                        <label for="postProfile" class="form-label">Role title</label>
                        <input type="text" class="form-control" id="postProfile" name="postProfile" placeholder="Senior Backend Engineer" required>
                    </div>
                    <div>
                        <label for="reqExperience" class="form-label">Experience (years)</label>
                        <input type="number" class="form-control" id="reqExperience" name="reqExperience" min="0" max="40" placeholder="5" required>
                    </div>
                </div>
                <div class="mb-3">
                    <label for="postDesc" class="form-label">Describe the challenge</label>
                    <textarea class="form-control" id="postDesc" name="postDesc" rows="4" placeholder="Share responsibilities, key initiatives, and what success looks like." required></textarea>
                    <small class="helper-text">Helpful tip: call out the first 90-day outcomes.</small>
                </div>
                <div class="mb-4">
                    <label for="postTechStack" class="form-label">Preferred tech stack</label>
                    <select multiple class="form-select" id="postTechStack" name="postTechStack" required>
                        <option value="Java">Java</option>
                        <option value="JavaScript">JavaScript</option>
                        <option value="TypeScript">TypeScript</option>
                        <option value="Python">Python</option>
                        <option value="Go">Go</option>
                        <option value="Kotlin">Kotlin</option>
                        <option value="Rust">Rust</option>
                        <option value="Ruby">Ruby</option>
                        <option value="PHP">PHP</option>
                        <option value="C#">C#</option>
                        <option value="Swift">Swift</option>
                        <option value="Scala">Scala</option>
                        <option value="Node.js">Node.js</option>
                        <option value="React">React</option>
                        <option value="Angular">Angular</option>
                        <option value="Vue">Vue</option>
                        <option value="Next.js">Next.js</option>
                        <option value="AWS">AWS</option>
                        <option value="Azure">Azure</option>
                        <option value="GCP">Google Cloud</option>
                        <option value="Docker">Docker</option>
                        <option value="Kubernetes">Kubernetes</option>
                        <option value="GraphQL">GraphQL</option>
                        <option value="Redis">Redis</option>
                        <option value="Kafka">Kafka</option>
                        <option value="Elasticsearch">Elasticsearch</option>
                        <option value="MongoDB">MongoDB</option>
                        <option value="PostgreSQL">PostgreSQL</option>
                        <option value="MySQL">MySQL</option>
                    </select>
                    <small class="helper-text">Hold Ctrl (or Cmd) to select multiple technologies.</small>
                </div>
                <div class="d-flex gap-3 flex-wrap">
                    <button type="submit" class="btn btn-primary">Publish role</button>
                    <a href="/home" class="btn btn-secondary">Cancel</a>
                </div>
            </form>
        </div>
    </section>
</main>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-C6RzsynM9kWDrMNeT87bh95OGNyZPhcTNXj1NW7RuBCsyN/o0jlpcV8Qyq46cDfL"
        crossorigin="anonymous"></script>
</body>
</html>
