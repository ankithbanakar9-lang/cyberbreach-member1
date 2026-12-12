package com.cyberbreach.servlet;

import com.cyberbreach.dao.AgentDAO;
import com.cyberbreach.model.Agent;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {

    private final AgentDAO agentDAO = new AgentDAO();

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("agent") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            Agent currentAgent = (Agent) session.getAttribute("agent");
            Agent agent = agentDAO.getAgentById(currentAgent.getAgentId());

            if (agent == null) {
                session.invalidate();
                response.sendRedirect("login.jsp");
                return;
            }

            session.setAttribute("agent", agent);
            request.setAttribute("profile", agent);
            request.getRequestDispatcher("/profile.jsp")
                   .forward(request, response);

        } catch (Exception e) {
            throw new ServletException("Unable to load profile", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("agent") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String email = request.getParameter("email");
        String displayName = request.getParameter("displayName");

        if (email == null || displayName == null
                || email.trim().isEmpty()
                || displayName.trim().isEmpty()) {
            response.sendRedirect("profile?error=empty");
            return;
        }

        email = email.trim();
        displayName = displayName.trim();

        if (!email.matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$")) {
            response.sendRedirect("profile?error=email");
            return;
        }

        try {
            Agent currentAgent = (Agent) session.getAttribute("agent");

            boolean updated = agentDAO.updateProfile(
                    currentAgent.getAgentId(), email, displayName);

            if (updated) {
                Agent updatedAgent = agentDAO.getAgentById(
                        currentAgent.getAgentId());

                session.setAttribute("agent", updatedAgent);
                response.sendRedirect("profile?success=1");
            } else {
                response.sendRedirect("profile?error=update");
            }

        } catch (Exception e) {
            throw new ServletException("Unable to update profile", e);
        }
    }
}
