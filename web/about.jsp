<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>About Us - QuickBus</title>
  <style>
    @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;600&display=swap');

    body, html {
      margin: 0; padding: 0;
      font-family: 'Poppins', sans-serif;
      background: #fafafa;
      color: #333;
      line-height: 1.6;
      min-height: 100vh;
    }
    .head {
      position: fixed;
      top: 0; left: 0; right: 0;
      background: linear-gradient(to right, #003366, #0055a5);
      color: #fff;
      padding: 25px 0;
      text-align: center;
      font-size: 28px;
      font-weight: bold;
      letter-spacing: 1px;
      box-shadow: 0 4px 10px rgba(0,0,0,0.2);
      z-index: 1001;
    }
    .menu {
      position: fixed;
      top: 80px; /* Below fixed header */
      left: 0;
      height: calc(100vh - 80px);
      width: 200px;
      background: #003366;
      padding-top: 20px;
      display: flex;
      flex-direction: column;
      align-items: center;
      box-shadow: 2px 0 6px rgba(0,0,0,0.1);
      z-index: 1000;
    }
    .menu a {
      width: 100%;
      text-align: center;
      margin: 10px 0;
    }
    .menu button {
      width: 90%;
      background: rgba(255,255,255,0.1);
      color: #fff;
      border: 2px solid #fff;
      padding: 10px 0;
      border-radius: 20px;
      font-weight: 600;
      cursor: pointer;
      transition: 0.3s ease;
    }
    .menu button:hover {
      background-color: #fff;
      color: #003366;
    }

    .container {
      max-width: 1100px;
      margin: 0 auto;
      padding: 40px 20px;
      margin-left: 220px; /* to clear fixed menu */
      padding-top: 120px; /* to clear fixed header */
      position: relative;
    }

    .btn-back {
      position: absolute;
      top: 20px;
      left: 20px;
      font-size: 1.2rem;
      font-weight: 600;
      color: #0077cc;
      text-decoration: none;
      padding: 8px 14px;
      border: 2px solid #0077cc;
      border-radius: 30px;
      transition: background-color 0.3s ease, color 0.3s ease;
      cursor: pointer;
      user-select: none;
      font-family: Arial, sans-serif;
      background: white;
      box-shadow: 0 2px 6px rgba(0,0,0,0.15);
    }
    .btn-back:hover {
      background-color: #0077cc;
      color: white;
    }

    header {
      text-align: center;
      margin-bottom: 60px;
    }
    header h1 {
      font-weight: 700;
      font-size: 3rem;
      color: #0077cc;
      margin-bottom: 10px;
    }
    header p {
      font-size: 1.2rem;
      color: #555;
      max-width: 700px;
      margin: 0 auto;
    }

    section.mission, section.timeline, section.team {
      background: white;
      border-radius: 12px;
      box-shadow: 0 3px 15px rgba(0,0,0,0.1);
      padding: 30px 40px;
      margin-bottom: 60px;
      max-width: 900px;
      margin-left: auto;
      margin-right: auto;
    }

    section.mission h2,
    section.timeline h2,
    section.team h2 {
      color: #0077cc;
      margin-top: 0;
      margin-bottom: 25px;
      font-weight: 600;
      border-bottom: 3px solid #0077cc;
      padding-bottom: 8px;
      display: inline-block;
    }

    section.mission p {
      font-size: 1.2rem;
      color: #444;
      max-width: 800px;
      margin: 0 auto;
      line-height: 1.5;
    }

    .timeline-item {
      border-left: 6px solid #0077cc;
      padding-left: 20px;
      margin-bottom: 25px;
    }
    .timeline-item h3 {
      margin-top: 0;
      margin-bottom: 6px;
      color: #005fa3;
      font-weight: 600;
    }
    .timeline-item time {
      font-style: italic;
      color: #888;
      font-size: 0.9rem;
      display: block;
      margin-bottom: 10px;
    }
    .timeline-item p {
      margin: 0;
      font-size: 1rem;
      color: #555;
    }

    .team-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(230px, 1fr));
      gap: 30px;
    }
    .team-member {
      text-align: center;
      padding: 20px;
      background: #f9f9f9;
      border-radius: 12px;
      box-shadow: 0 3px 10px rgba(0,0,0,0.05);
      transition: box-shadow 0.3s ease;
    }
    .team-member:hover {
      box-shadow: 0 8px 30px rgba(0,119,204,0.3);
    }
    .team-photo {
      width: 120px;
      height: 120px;
      border-radius: 50%;
      object-fit: cover;
      margin-bottom: 15px;
      border: 4px solid #0077cc;
    }
    .team-name {
      font-weight: 700;
      font-size: 1.3rem;
      margin-bottom: 6px;
      color: #003d66;
    }
    .team-role {
      font-weight: 500;
      font-style: italic;
      margin-bottom: 10px;
      color: #0077cc;
    }
    .team-bio {
      font-size: 0.95rem;
      color: #555;
      line-height: 1.4;
    }

    footer {
      text-align: center;
      padding: 20px;
      font-size: 0.9rem;
      color: #999;
      margin-top: 40px;
    }

    @media(max-width: 768px) {
      .container {
        margin-left: 20px;
        margin-right: 20px;
        padding-top: 140px;
      }
      .menu {
        position: static;
        height: auto;
        width: 100%;
        flex-direction: row;
        justify-content: center;
        padding: 10px 0;
        box-shadow: none;
      }
      .menu a {
        margin: 0 8px;
      }
      .btn-back {
        position: static;
        margin-bottom: 20px;
      }
    }
    @media(max-width: 480px) {
      header h1 {
        font-size: 2.2rem;
      }
      section.mission, section.timeline, section.team {
        padding: 20px;
        margin-bottom: 40px;
      }
      .team-grid {
        grid-template-columns: 1fr;
      }
    }
  </style>
</head>
<body>
  <div class="head">
    QUICKBUS Reservation System
  </div>

  <nav class="menu" aria-label="Primary Navigation">
    <a href="search_bus.jsp"><button>Home</button></a>
    <a href="about.jsp"><button>About Us</button></a>
    <a href="contact.jsp"><button>Contact Us</button></a>
    <a href="search_bus.jsp"><button>Reservation</button></a>
    <a href="view_ticket.jsp"><button>View-Ticket</button></a>
    
    <a href="index.html"><button>Logout</button></a>
  </nav>

  <div class="container">
    <a href="index.html" class="btn-back" aria-label="Back to Dashboard">? Back to Dashboard</a>

    <header>
      <h1>About QUICKBUS</h1>
      <p>Your trusted partner for easy, secure, and fast bus ticket booking across India.</p>
    </header>

    <section class="mission" aria-labelledby="mission-title">
      <h2 id="mission-title">Our Mission</h2>
      <p>
        At QuickBus, we strive to make bus travel seamless and accessible to everyone across India. Through our state-of-the-art
        online platform, we connect travelers with bus operators nationwide, offering real-time schedules, easy booking,
        and hassle-free cancellations?all at your fingertips.
      </p>
    </section>

    <section class="timeline" aria-labelledby="timeline-title">
      <h2 id="timeline-title">Our Journey</h2>

      <article class="timeline-item">
        <time datetime="2022-01">January 2022</time>
        <h3>Founded</h3>
        <p>QuickBus was founded with a vision to revolutionize bus travel across India.</p>
      </article>

      <article class="timeline-item">
        <time datetime="2022-06">June 2022</time>
        <h3>First App Launch</h3>
        <p>Released our first mobile app supporting multiple Indian languages and payment methods.</p>
      </article>

      <article class="timeline-item">
        <time datetime="2023-03">March 2023</time>
        <h3>Expanded Coverage</h3>
        <p>Partnered with 100+ bus operators across 200+ cities and towns in India.</p>
      </article>

      <article class="timeline-item">
        <time datetime="2024-01">January 2024</time>
        <h3>New Features</h3>
        <p>Introduced real-time bus tracking, seat selection, and 24/7 multilingual customer support.</p>
      </article>
    </section>

    <section class="team" aria-labelledby="team-title">
      <h2 id="team-title">Meet Our Team</h2>

      <div class="team-grid">
        <div class="team-member">
          <img src="https://randomuser.me/api/portraits/men/32.jpg" alt="Rajesh Kumar" class="team-photo" />
          <div class="team-name">Rajesh Kumar</div>
          <div class="team-role">Founder & CEO</div>
          <div class="team-bio">Visionary leader committed to making travel accessible and effortless for all.</div>
        </div>

        <div class="team-member">
          <img src="https://randomuser.me/api/portraits/women/44.jpg" alt="Anjali Sharma" class="team-photo" />
          <div class="team-name">Anjali Sharma</div>
          <div class="team-role">Chief Technology Officer</div>
          <div class="team-bio">Leads the technology team to build secure, innovative booking solutions.</div>
        </div>

        <div class="team-member">
          <img src="https://randomuser.me/api/portraits/men/65.jpg" alt="Vikram Singh" class="team-photo" />
          <div class="team-name">Vikram Singh</div>
          <div class="team-role">Head of Operations</div>
          <div class="team-bio">Ensures smooth operations and strong relationships with bus partners nationwide.</div>
        </div>
      </div>
    </section>
  </div>

  <footer>
    &copy; 2025 QUICKBUS. All rights reserved.
  </footer>
</body>
</html>
