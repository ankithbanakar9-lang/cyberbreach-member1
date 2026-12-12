<%@ page import="com.cyberbreach.model.Agent" %>
<%
    Agent agent = (Agent) session.getAttribute("agent");
    if (agent == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>CyberBreach | Command Center</title>
<style>
*{box-sizing:border-box}
body{margin:0;background:#080d18;color:#e8f0ff;font-family:Arial,sans-serif}
header{padding:22px 6%;background:#101a2b;border-bottom:1px solid #24344d;display:flex;justify-content:space-between;align-items:center}
.logo{font-size:23px;font-weight:bold;color:#35e6b0}
.logout{color:#fff;background:#b83248;padding:10px 17px;text-decoration:none;border-radius:7px}
main{max-width:1100px;margin:35px auto;padding:0 20px}
h1{font-size:30px;margin-bottom:8px}
.muted{color:#91a3bd}
.profile{margin-top:25px;padding:25px;background:#111d30;border:1px solid #263b58;border-radius:14px}
.stats{display:grid;grid-template-columns:repeat(auto-fit,minmax(145px,1fr));gap:14px;margin-top:20px}
.stat,.module{background:#142239;border:1px solid #293e5c;border-radius:12px;padding:20px}
.stat small{color:#91a3bd}
.stat h2{color:#35e6b0;margin:12px 0 0;overflow-wrap:anywhere}
h2.section{margin-top:38px}
.modules{display:grid;grid-template-columns:repeat(auto-fit,minmax(210px,1fr));gap:16px}
.module h3{color:#35e6b0}
.module p{color:#a9b8ce;line-height:1.5}
footer{text-align:center;color:#71839e;padding:35px}
</style>
</head>
<body>
<header>
<div class="logo">CYBERBREACH</div>
<a class="logout" href="<%=request.getContextPath()%>/logout">Logout</a>
</header>
<main>
<p class="muted">NETWORK DEFENSE COMMAND CENTER</p>
<h1>Welcome, <%=agent.getDisplayName()%>!</h1>
<p class="muted">Your mission begins here, Agent.</p>

<section class="profile">
<h2>Agent Profile</h2>
<p><a href="<%=request.getContextPath()%>/profile" style="color:#38bdf8;">✏️ Edit Profile</a></p>
<div class="stats">
<div class="stat"><small>AGENT ID</small><h2>#<%=agent.getAgentId()%></h2></div>
<div class="stat"><small>USERNAME</small><h2><%=agent.getUsername()%></h2></div>
<div class="stat"><small>RANK</small><h2><%=agent.getAgentRank()%></h2></div>
<div class="stat"><small>CREDITS</small><h2><%=agent.getCredits()%></h2></div>
<div class="stat"><small>STATUS</small><h2><%=agent.getAccountStatus()%></h2></div>
</div>
</section>

<h2 class="section">Mission Control</h2>
<section class="modules">
<a class="module" href="<%=request.getContextPath()%>/network-defense.jsp"><h3>Network Defense</h3><p>Build and manage your network topology.</p></a>
<a class="module" href="<%=request.getContextPath()%>/tool-market.jsp"><h3>Tool Market</h3><p>Explore tools for your defense strategy.</p></a>
<a class="module" href="<%=request.getContextPath()%>/breach-simulation.jsp"><h3>Breach Simulation</h3><p>Test your skills in a safe simulated environment.</p></a>
<a class="module" href="<%=request.getContextPath()%>/leaderboard.jsp"><h3>Leaderboard</h3><p>Track your performance and agent ranking.</p></a>
</section>
</main>
<footer>CYBERBREACH | Interactive Network Defense Simulator</footer>
</body>
</html>
