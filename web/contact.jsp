<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Contact Us - QuickBus</title>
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
      top: 0;
      left: 0;
      right: 0;
      background: linear-gradient(to right, #003366, #0055a5);
      color: #fff;
      padding: 25px 0;
      text-align: center;
      font-size: 28px;
      font-weight: bold;
      letter-spacing: 1px;
      box-shadow: 0 4px 10px rgba(0,0,0,0.2);
      z-index: 1100;
    }
    .menu {
      position: fixed;
      top: 80px; /* below fixed header (25px top padding + ~28px font + some margin) */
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
      padding-top: 120px; /* enough space below fixed header */
      margin-left: 220px; /* width of fixed menu + small gap */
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
      z-index: 1200;
    }
    .btn-back:hover {
      background-color: #0077cc;
      color: white;
    }

    header {
      text-align: center;
      margin-bottom: 50px;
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
      max-width: 600px;
      margin: 0 auto;
    }

    section.contact-info {
      background: white;
      border-radius: 12px;
      box-shadow: 0 3px 15px rgba(0,0,0,0.1);
      padding: 40px 50px;
      margin-bottom: 40px;
      max-width: 700px;
      margin-left: auto;
      margin-right: auto;
      text-align: center;
    }
    section.contact-info h2 {
      color: #0077cc;
      margin-top: 0;
      margin-bottom: 30px;
      font-weight: 600;
      border-bottom: 3px solid #0077cc;
      padding-bottom: 8px;
      display: inline-block;
      width: auto;
    }
    section.contact-info p {
      font-size: 1.2rem;
      margin: 15px 0;
      color: #444;
    }

    .contact-icons {
      margin-top: 30px;
      display: flex;
      justify-content: center;
      gap: 50px;
      font-size: 1.5rem;
      color: #0077cc;
    }
    .contact-icons div {
      display: flex;
      flex-direction: column;
      align-items: center;
      font-weight: 600;
      cursor: default;
    }
    .contact-icons div span {
      margin-top: 8px;
      font-size: 1rem;
      color: #333;
      font-weight: 400;
    }

    footer {
      text-align: center;
      padding: 20px;
      font-size: 0.9rem;
      color: #999;
      margin-top: 40px;
    }

    @media(max-width: 600px) {
      .container {
        margin-left: 0;
        padding-top: 140px;
      }
      .btn-back {
        position: static;
        margin-bottom: 20px;
        display: inline-block;
      }
      .menu {
        width: 100px;
        padding-top: 60px;
        height: calc(100vh - 80px);
      }
      section.contact-info {
        padding: 25px 20px;
      }
      .contact-icons {
        flex-direction: column;
        gap: 25px;
      }
    }
  </style>
</head>
<body>
  <div class="head">
    QUICKBUS Reservation System
  </div>

  <div class="menu">
    <a href="search_bus.jsp"><button>Home</button></a>
    <a href="about.jsp"><button>About Us</button></a>
    <a href="contact.jsp"><button>Contact Us</button></a>
    <a href="search_bus.jsp"><button>Reservation</button></a>
    <a href="view_ticket.jsp"><button>View-Ticket</button></a>

    <a href="index.html"><button>Logout</button></a>
  </div>

  <div class="container">

    <header>
      <h1>Contact QUICKBUS</h1>
      <p>We?d love to hear from you! Reach out through any of the ways below.</p>
    </header>

    <section class="contact-info" aria-labelledby="contact-info-title">
      <h2 id="contact-info-title">Get in Touch</h2>
      <p><strong>Address:</strong> 123 Travel Street, Mumbai, Maharashtra, India - 400001</p>
      <p><strong>Phone:</strong> +91 98765 43210</p>
      <p><strong>Email:</strong> support@quickbus.in</p>
      <p><strong>Support Hours:</strong> Monday - Sunday, 8:00 AM to 10:00 PM IST</p>

      <div class="contact-icons" aria-label="Contact options">
        <div>
  &#128222;  <!-- Telephone emoji -->
  <span>+91 98765 43210</span>
</div>
<div>
  &#128231;  <!-- Envelope emoji -->
  <span>support@quickbus.in</span>
</div>
<div>
  &#128205;  <!-- Location pin emoji -->
  <span>Mumbai Office</span>
</div>
      </div>
    </section>
  </div>

  <footer>
    &copy; 2025 QUICKBUS. All rights reserved.
  </footer>
</body>
</html>
