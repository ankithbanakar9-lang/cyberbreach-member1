package com.cyberbreach.config;

import com.cyberbreach.dao.AgentDAO;
import com.cyberbreach.model.Agent;

public class AgentDAOManualTest {

    public static void main(String[] args) throws Exception {

        AgentDAO dao = new AgentDAO();

        String unique = String.valueOf(System.currentTimeMillis());
        String username = "testagent" + unique;
        String email = username + "@example.com";
        String password = "TestPass#2026";

        Agent agent = new Agent();
        agent.setUsername(username);
        agent.setEmail(email);
        agent.setDisplayName("Test Agent");

        System.out.println("Testing registration...");

        boolean registered = dao.registerAgent(agent, password);

        if (!registered || agent.getAgentId() <= 0) {
            throw new RuntimeException("Registration failed!");
        }

        System.out.println("Registration SUCCESS!");

        System.out.println("Testing login...");

        Agent loggedIn = dao.loginAgent(username, password);

        if (loggedIn == null) {
            throw new RuntimeException("Login failed!");
        }

        System.out.println("Login SUCCESS!");

        System.out.println("Testing agent retrieval...");

        Agent fetched = dao.getAgentById(agent.getAgentId());

        if (fetched == null) {
            throw new RuntimeException("Agent retrieval failed!");
        }

        System.out.println("Agent retrieval SUCCESS!");

        System.out.println("Testing profile update...");

        String updatedEmail = "updated" + unique + "@example.com";

        boolean updated = dao.updateProfile(
            agent.getAgentId(),
            updatedEmail,
            "Updated Test Agent"
        );

        if (!updated) {
            throw new RuntimeException("Profile update failed!");
        }

        System.out.println("Profile update SUCCESS!");

        System.out.println("ALL FOUR DAO TESTS PASSED!");
    }
}
