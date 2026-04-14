<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ABC University</title>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="css/style.css">

</head>
<body>

<!-- NAVBAR -->
<nav>
    <h2>ABC University</h2>
    <ul>
        <li><a href="#about">About</a></li>
        <li><a href="#courses">Courses</a></li>
        <li><a href="#facilities">Facilities</a></li>
        <li><a href="view_students">Students</a></li>
        <li><a href="#contact">Contact</a></li>
    </ul>
</nav>

<!-- HERO SECTION -->
<section class="hero">
    <div class="hero-content">
        <h1>Shaping Future Leaders Since 1998</h1>
        <p>Committed to academic excellence and innovation in education.</p>
        <a href="#" class="btn">Apply Now</a>
        <a href="#" class="btn">Explore Programs</a>
    </div>
</section>

<!-- ABOUT -->
<section id="about" class="gray fade">
    <h2>About Us</h2>
    <p class="center-text">
        ABC University has been delivering excellence in education since 1998.
    </p>
</section>

<!-- COURSES -->
<section id="courses" class="fade">
    <h2>Courses Offered</h2>
    <div class="card-container">
        <div class="card">
            <h3>Engineering</h3>
            <p>Modern labs and innovation.</p>
        </div>
        <div class="card">
            <h3>Business</h3>
            <p>Leadership and entrepreneurship focus.</p>
        </div>
        <div class="card">
            <h3>Computer Science</h3>
            <p>AI, Data Science, and Software Engineering.</p>
        </div>
    </div>
</section>

<!-- FACILITIES -->
<section id="facilities" class="gray fade">
    <h2>Facilities</h2>
    <div class="card-container">
        <div class="card">
            <h3>Library</h3>
            <p>Thousands of academic resources.</p>
        </div>
        <div class="card">
            <h3>Sports Complex</h3>
            <p>Modern indoor and outdoor sports.</p>
        </div>
        <div class="card">
            <h3>Smart Classrooms</h3>
            <p>Technology-enabled learning.</p>
        </div>
    </div>
</section>

<!-- CONTACT -->
<section id="contact" class="contact fade">
    <h2>Contact Us</h2>
    <form>
        <input type="text" placeholder="Your Name">
        <input type="email" placeholder="Your Email">
        <textarea rows="4" placeholder="Your Message"></textarea>
        <button class="btn">Send Message</button>
    </form>
</section>

<!-- FOOTER -->
<footer>
    <p>&copy; 2026 ABC University</p>
</footer>

<script>
const faders = document.querySelectorAll('.fade');

window.addEventListener('scroll', () => {
    faders.forEach(section => {
        const rect = section.getBoundingClientRect();
        if(rect.top < window.innerHeight - 100){
            section.classList.add('show');
        }
    });
});
</script>

</body>
</html>
