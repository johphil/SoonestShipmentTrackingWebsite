<%@ Page Language="C#" MasterPageFile="Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="SoonestShipmentTrackingWebsite.Views.Default" %>
<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">Track and Ship Packages in the Philippines</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <%-- Compact home layout. The ?v= value is the file's last-write time, same cache-busting as Site.Master. --%>
    <link rel="stylesheet" href="<%= ResolveUrl("~/Views/HomeCompact.css") %>?v=<%= System.IO.File.GetLastWriteTimeUtc(Server.MapPath("~/Views/HomeCompact.css")).Ticks %>" />
    <div class="home">
    <section class="hero">
        <div class="container">
            <div class="hero-copy">
                <div class="eyebrow"><span class="eyebrow-bar"></span>FASTER, SAFER, GLOBAL</div>
                <h1>Logistics that move<br /><span>at your speed.</span></h1>
                <p>Soonest Global Express Corporation delivers your packages across borders with speed, security, and care. From local shipments to international deliveries, we keep you connected to what matters.</p>
                <div class="hero-stats">
                    <div><b>20,000+</b><span>Delivered Packages</span></div>
                    <div><b>500K+</b><span>KM Per Year</span></div>
                    <div><b>3,200+</b><span>Projects Done</span></div>
                    <div><b>30</b><span>Branches Nationwide</span></div>
                </div>
            </div>
            <div class="hero-track-card">
                <div class="track-card-heading"><span class="track-card-icon"><img src="../Assets/icons/package.svg" alt="" /></span><div><h2>Track Your Shipment</h2><p>Enter your tracking number to get real-time updates.</p></div></div>
                <div class="track-box">
                    <asp:Label ID="lblControlNumber" runat="server" AssociatedControlID="txtControlNumber" CssClass="sr-only" Text="Tracking number" />
                    <asp:TextBox ID="txtControlNumber" runat="server" placeholder="Enter tracking number" aria-label="Tracking number" autocomplete="off" />
                    <asp:Button ID="btnTrack" runat="server" CssClass="btn btn-track" Text="Track Shipment" OnClick="btnTrack_Click" />
                </div>
                <% if (!Request.IsAuthenticated) { %>
                <p class="track-card-foot">Have an account? <a href="<%= ResolveUrl("~/Views/Account/Login.aspx") %>">Log in</a> to see all your shipments.</p>
                <% } %>
            </div>
        </div>
    </section>

    <section class="section about-reference">
        <div class="container two-col">
            <div class="about-photo about-carousel" id="defaultAboutCarousel" role="group" aria-roledescription="carousel" aria-label="Company photos">
                <img class="about-carousel-slide is-active" src="../Assets/about-1.png" alt="Warehouse package handling" />
                <img class="about-carousel-slide" src="../Assets/about-2.png" alt="Courier carrying parcel for delivery" />
                <img class="about-carousel-slide" src="../Assets/about-3.png" alt="Logistics dispatch center operations" />
                <div class="about-carousel-dots" aria-hidden="true">
                    <span class="about-carousel-dot is-active"></span>
                    <span class="about-carousel-dot"></span>
                    <span class="about-carousel-dot"></span>
                </div>
            </div>
            <div>
                <div class="reference-kicker">ABOUT US</div>
                <h2 class="reference-heading">Moving Packages.<br /><span>Connecting People.</span></h2>
                <p class="section-lead">Soonest Global Express Corporation provides dependable logistics solutions for local and international shipments. Our goal is to make shipping easier through secure handling, clear communication, and reliable delivery.</p>
                <p class="section-lead">With experienced teams, trusted partners, and branches across the Philippines, we connect businesses and families to the people and places that matter most.</p>
                <a runat="server" href="~/Views/About.aspx" class="btn btn-primary btn-sm">About Our Company <img class="btn-arrow" src="../Assets/icons/arrow-right.svg" alt="" /></a>
            </div>
        </div>
    </section>

    <section class="section section-alt services-reference">
        <div class="container">
            <div class="reference-kicker">WHAT WE DO</div>
            <h2 class="reference-heading">Logistics solutions <span>built around you.</span></h2>
            <div class="card-grid service-cards">
                <div class="speed-card"><div class="service-round"><img src="../Assets/icons/globe.svg" alt="" /></div><h4>International Shipping</h4><p>Move shipments across borders with dependable freight and customs support.</p></div>
                <div class="speed-card"><div class="service-round"><img src="../Assets/icons/package.svg" alt="" /></div><h4>Domestic Delivery</h4><p>Fast, secure delivery coverage across Metro Manila, Luzon, Visayas, and Mindanao.</p></div>
                <div class="speed-card"><div class="service-round"><img src="../Assets/icons/track.svg" alt="" /></div><h4>Real-Time Tracking</h4><p>Follow every milestone and stay informed from pickup to final delivery.</p></div>
                <div class="speed-card"><div class="service-round"><img src="../Assets/icons/support.svg" alt="" /></div><h4>Dedicated Support</h4><p>Get practical assistance from a team that keeps your shipment moving.</p></div>
            </div>
        </div>
    </section>

    <section class="cta-band">
        <div class="container">
            <div>
                <h2>Let's move what matters to you.</h2>
                <p>Create a customer account to manage and track every shipment in one place.</p>
            </div>
            <div class="hero-actions">
                <a runat="server" href="~/Views/Account/Register.aspx" class="btn btn-primary btn-lg">Create an Account</a>
                <a runat="server" href="~/Views/Track.aspx" class="btn btn-ghost btn-lg">Track a Shipment</a>
            </div>
        </div>
    </section>
    </div>

<script type="text/javascript">
    (function () {
        var carousel = document.getElementById('defaultAboutCarousel');
        if (!carousel) return;

        var slides = carousel.querySelectorAll('.about-carousel-slide');
        var dots = carousel.querySelectorAll('.about-carousel-dot');
        if (!slides.length) return;

        var index = 0;
        function showSlide(nextIndex) {
            for (var i = 0; i < slides.length; i++) {
                var active = i === nextIndex;
                slides[i].classList.toggle('is-active', active);
                if (dots[i]) dots[i].classList.toggle('is-active', active);
            }
            index = nextIndex;
        }

        // Show the first photo immediately (previously blank until the first tick).
        showSlide(0);

        // Respect reduced-motion preferences: no auto-rotation.
        if (window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches) return;

        // Pause while the visitor hovers or focuses the carousel (WCAG 2.2.2).
        var paused = false;
        carousel.addEventListener('mouseenter', function () { paused = true; });
        carousel.addEventListener('mouseleave', function () { paused = false; });
        carousel.addEventListener('focusin', function () { paused = true; });
        carousel.addEventListener('focusout', function () { paused = false; });

        setInterval(function () {
            if (!paused) showSlide((index + 1) % slides.length);
        }, 5000);
    })();
</script>
</asp:Content>
