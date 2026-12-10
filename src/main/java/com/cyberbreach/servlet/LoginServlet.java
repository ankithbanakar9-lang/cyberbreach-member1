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

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private final AgentDAO agentDAO = new AgentDAO();

        @Override
            protected void doPost(HttpServletRequest request,
                                      HttpServletResponse response)
                                                  throws ServletException, IOException {

                                                          String usernameOrEmail =
                                                                          request.getParameter("usernameOrEmail");

                                                                                  String password = request.getParameter("password");

                                                                                          Agent agent;

                                                                                          try {
                                                                                              agent = agentDAO.loginAgent(usernameOrEmail, password);
                                                                                              } catch (Exception e) {
                                                                                                  throw new ServletException("Login failed", e);
                                                                                                  }

                                                                                                  if (agent != null) {
                                                                                                              HttpSession session = request.getSession();
                                                                                                                          session.setAttribute("agent", agent);

                                                                                                                                      response.sendRedirect(
                                                                                                                                                      request.getContextPath() + "/login.jsp?login=success"
                                                                                                                                                                  );
                                                                                                                                                                          } else {
                                                                                                                                                                                      response.sendRedirect(
                                                                                                                                                                                                      request.getContextPath() + "/login.jsp?error=invalid"
                                                                                                                                                                                                                  );
                                                                                                                                                                                                                          }
                                                                                                                                                                                                                              }
                                                                                                                                                                                                                              }