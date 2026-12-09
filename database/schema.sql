
CREATE DATABASE IF NOT EXISTS cyberbreach_db;

USE cyberbreach_db;

-- 1. AGENTS TABLE
CREATE TABLE agents (
    agent_id INT AUTO_INCREMENT PRIMARY KEY,
        username VARCHAR(50) NOT NULL UNIQUE,
            email VARCHAR(100) NOT NULL UNIQUE,
                password_hash VARCHAR(255) NOT NULL,
                    display_name VARCHAR(100),
                        credits INT NOT NULL DEFAULT 100,
                            agent_rank VARCHAR(30) NOT NULL DEFAULT 'ROOKIE',
                                created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                                    account_status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE'
                                    );

                                    -- 2. NETWORKS TABLE
                                    CREATE TABLE networks (
                                        network_id INT AUTO_INCREMENT PRIMARY KEY,
                                            agent_id INT NOT NULL,
                                                network_name VARCHAR(100) NOT NULL,
                                                    security_level INT NOT NULL DEFAULT 1,
                                                        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                                                            FOREIGN KEY (agent_id) REFERENCES agents(agent_id)
                                                                    ON DELETE CASCADE,
                                                                        CONSTRAINT chk_network_security
                                                                                CHECK (security_level BETWEEN 1 AND 10)
                                                                                );

                                                                                -- 3. NETWORK NODES TABLE
                                                                                CREATE TABLE network_nodes (
                                                                                    node_id INT AUTO_INCREMENT PRIMARY KEY,
                                                                                        network_id INT NOT NULL,
                                                                                            node_name VARCHAR(100) NOT NULL,
                                                                                                node_type VARCHAR(30) NOT NULL,
                                                                                                    defense_level INT NOT NULL DEFAULT 1,
                                                                                                        is_core_vault BOOLEAN NOT NULL DEFAULT FALSE,
                                                                                                            created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                                                                                                                FOREIGN KEY (network_id) REFERENCES networks(network_id)
                                                                                                                        ON DELETE CASCADE,
                                                                                                                            CONSTRAINT chk_node_defense
                                                                                                                                    CHECK (defense_level BETWEEN 1 AND 10)
                                                                                                                                    );

                                                                                                                                    -- 4. TOOLS TABLE
                                                                                                                                    CREATE TABLE tools (
                                                                                                                                        tool_id INT AUTO_INCREMENT PRIMARY KEY,
                                                                                                                                            tool_name VARCHAR(100) NOT NULL UNIQUE,
                                                                                                                                                tool_type VARCHAR(30) NOT NULL,
                                                                                                                                                    tool_description VARCHAR(255),
                                                                                                                                                        credit_cost INT NOT NULL DEFAULT 0
                                                                                                                                                        );

                                                                                                                                                        -- 5. AGENT INVENTORY TABLE
                                                                                                                                                        CREATE TABLE agent_inventory (
                                                                                                                                                            inventory_id INT AUTO_INCREMENT PRIMARY KEY,
                                                                                                                                                                agent_id INT NOT NULL,
                                                                                                                                                                    tool_id INT NOT NULL,
                                                                                                                                                                        quantity INT NOT NULL DEFAULT 1,
                                                                                                                                                                            FOREIGN KEY (agent_id) REFERENCES agents(agent_id)
                                                                                                                                                                                    ON DELETE CASCADE,
                                                                                                                                                                                        FOREIGN KEY (tool_id) REFERENCES tools(tool_id)
                                                                                                                                                                                                ON DELETE CASCADE,
                                                                                                                                                                                                    UNIQUE (agent_id, tool_id),
                                                                                                                                                                                                        CONSTRAINT chk_inventory_quantity CHECK (quantity >= 0)
                                                                                                                                                                                                        );

                                                                                                                                                                                                        -- 6. MATCHES TABLE
                                                                                                                                                                                                        CREATE TABLE matches (
                                                                                                                                                                                                            match_id INT AUTO_INCREMENT PRIMARY KEY,
                                                                                                                                                                                                                attacker_id INT NOT NULL,
                                                                                                                                                                                                                    defender_id INT NOT NULL,
                                                                                                                                                                                                                        target_network_id INT NOT NULL,
                                                                                                                                                                                                                            match_status VARCHAR(20) NOT NULL DEFAULT 'PENDING',
                                                                                                                                                                                                                                winner_id INT NULL,
                                                                                                                                                                                                                                    started_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                                                                                                                                                                                                                                        ended_at TIMESTAMP NULL,
                                                                                                                                                                                                                                            FOREIGN KEY (attacker_id) REFERENCES agents(agent_id),
                                                                                                                                                                                                                                                FOREIGN KEY (defender_id) REFERENCES agents(agent_id),
                                                                                                                                                                                                                                                    FOREIGN KEY (target_network_id) REFERENCES networks(network_id),
                                                                                                                                                                                                                                                        FOREIGN KEY (winner_id) REFERENCES agents(agent_id)
                                                                                                                                                                                                                                                        );

                                                                                                                                                                                                                                                        -- 7. BREACH LOGS TABLE
                                                                                                                                                                                                                                                        CREATE TABLE breach_logs (
                                                                                                                                                                                                                                                            log_id INT AUTO_INCREMENT PRIMARY KEY,
                                                                                                                                                                                                                                                                match_id INT NOT NULL,
                                                                                                                                                                                                                                                                    agent_id INT NOT NULL,
                                                                                                                                                                                                                                                                        node_id INT NULL,
                                                                                                                                                                                                                                                                            action_type VARCHAR(50) NOT NULL,
                                                                                                                                                                                                                                                                                action_result VARCHAR(50) NOT NULL,
                                                                                                                                                                                                                                                                                    credits_used INT NOT NULL DEFAULT 0,
                                                                                                                                                                                                                                                                                        action_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
                                                                                                                                                                                                                                                                                            FOREIGN KEY (match_id) REFERENCES matches(match_id)
                                                                                                                                                                                                                                                                                                    ON DELETE CASCADE,
                                                                                                                                                                                                                                                                                                        FOREIGN KEY (agent_id) REFERENCES agents(agent_id),
                                                                                                                                                                                                                                                                                                            FOREIGN KEY (node_id) REFERENCES network_nodes(node_id),
                                                                                                                                                                                                                                                                                                                CONSTRAINT chk_credits_used CHECK (credits_used >= 0)
                                                                                                                                                                                                                                                                                                                );

                                                                                                                                                                                                                                                                                                                -- INDEXES FOR FASTER LOOKUPS
                                                                                                                                                                                                                                                                                                                CREATE INDEX idx_networks_agent ON networks(agent_id);
                                                                                                                                                                                                                                                                                                                CREATE INDEX idx_nodes_network ON network_nodes(network_id);
                                                                                                                                                                                                                                                                                                                CREATE INDEX idx_matches_attacker ON matches(attacker_id);
                                                                                                                                                                                                                                                                                                                CREATE INDEX idx_breach_match ON breach_logs(match_id);
                                                                                                                                                                                                                                                                                                                CREATE INDEX idx_breach_agent ON breach_logs(agent_id);
                                                                                                                                                                                                                                                                                                                