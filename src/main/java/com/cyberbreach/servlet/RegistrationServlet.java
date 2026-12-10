
package com.cyberbreach.servlet;

import com.cyberbreach.dao.AgentDAO;
import com.cyberbreach.model.Agent;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/register")
public class RegistrationServlet extends HttpServlet {

    private final AgentDAO agentDAO = new AgentDAO();

        @Override
            protected void doPost(HttpServletRequest request,
                                      HttpServletResponse response)
                                                  throws ServletException, IOException {

                                                          request.setCharacterEncoding("UTF-8");

                                                                  String username = request.getParameter("username");
                                                                          String email = request.getParameter("email");
                                                                                  String displayName = request.getParameter("displayName");
                                                                                          String password = request.getParameter("password");

                                                                                                  if (username == null || email == null ||
                                                                                                              displayName == null || password == null ||
                                                                                                                          username.isBlank() || email.isBlank() ||
                                                                                                                                      displayName.isBlank() || password.isBlank()) {

                                                                                                                                                  response.sendError(
                                                                                                                                                                  HttpServletResponse.SC_BAD_REQUEST,
                                                                                                                                                                                  "All fields are required."
                                                                                                                                                                                              );
                                                                                                                                                                                                          return;
                                                                                                                                                                                                                  }

                                                                                                                                                                                                                          try {
                                                                                                                                                                                                                                      Agent agent = new Agent();
                                                                                                                                                                                                                                                  agent.setUsername(username.trim());
                                                                                                                                                                                                                                                              agent.setEmail(email.trim());
                                                                                                                                                                                                                                                                          agent.setDisplayName(displayName.trim());

                                                                                                                                                                                                                                                                                      boolean registered =
                                                                                                                                                                                                                                                                                                          agentDAO.registerAgent(agent, password);

                                                                                                                                                                                                                                                                                                                      if (registered) {
                                                                                                                                                                                                                                                                                                                                      response.sendRedirect(
                                                                                                                                                                                                                                                                                                                                                          request.getContextPath() + "/login.jsp?registered=1"
                                                                                                                                                                                                                                                                                                                                                                          );
                                                                                                                                                                                                                                                                                                                                                                                      } else {
                                                                                                                                                                                                                                                                                                                                                                                                      response.sendError(
                                                                                                                                                                                                                                                                                                                                                                                                                          HttpServletResponse.SC_CONFLICT,
                                                                                                                                                                                                                                                                                                                                                                                                                                              "Registration failed. Username or email may already exist."
                                                                                                                                                                                                                                                                                                                                                                                                                                                              );
                                                                                                                                                                                                                                                                                                                                                                                                                                                                          }

                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  } catch (Exception e) {
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              throw new ServletException(
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              "Unable to register agent.", e
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          );
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  }
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      }
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      }
