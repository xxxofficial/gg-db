CREATE SCHEMA IF NOT EXISTS tournament_aggregator;

CREATE TABLE IF NOT EXISTS tournament_aggregator.games (
    id SERIAL PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    genre VARCHAR(50),
    team_size INT NOT NULL
);

CREATE TABLE IF NOT EXISTS tournament_aggregator.users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL DEFAULT 'player',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS tournament_aggregator.player_profiles (
    user_id INT PRIMARY KEY REFERENCES tournament_aggregator.users(id) ON DELETE CASCADE,
    bio TEXT,
    avatar_url VARCHAR(255),
    country VARCHAR(50),
    discord_handle VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS tournament_aggregator.teams (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    logo_url VARCHAR(255),
    captain_id INT REFERENCES tournament_aggregator.users(id) ON DELETE SET NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS tournament_aggregator.team_members (
    id SERIAL PRIMARY KEY,
    team_id INT NOT NULL REFERENCES tournament_aggregator.teams(id) ON DELETE CASCADE,
    user_id INT NOT NULL REFERENCES tournament_aggregator.users(id) ON DELETE CASCADE,
    joined_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    left_at TIMESTAMP DEFAULT NULL,
    CHECK (left_at IS NULL OR left_at >= joined_at)
);

CREATE TABLE IF NOT EXISTS tournament_aggregator.tournaments (
    id SERIAL PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    game_id INT NOT NULL REFERENCES tournament_aggregator.games(id) ON DELETE RESTRICT,
    organizer_id INT REFERENCES tournament_aggregator.users(id) ON DELETE SET NULL,
    status VARCHAR(30) NOT NULL DEFAULT 'upcoming',
    max_teams INT NOT NULL,
    start_date TIMESTAMP NOT NULL,
    prize_pool NUMERIC(12, 2) DEFAULT 0
);

CREATE TABLE IF NOT EXISTS tournament_aggregator.tournament_registrations (
    tournament_id INT REFERENCES tournament_aggregator.tournaments(id) ON DELETE CASCADE,
    team_id INT REFERENCES tournament_aggregator.teams(id) ON DELETE CASCADE,
    status VARCHAR(30) NOT NULL DEFAULT 'pending',
    registered_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (tournament_id, team_id)
);

CREATE TABLE IF NOT EXISTS tournament_aggregator.matches (
    id SERIAL PRIMARY KEY,
    tournament_id INT NOT NULL REFERENCES tournament_aggregator.tournaments(id) ON DELETE CASCADE,
    round_number INT NOT NULL,
    scheduled_at TIMESTAMP,
    status VARCHAR(30) NOT NULL DEFAULT 'scheduled'
);

CREATE TABLE IF NOT EXISTS tournament_aggregator.match_participants (
    match_id INT NOT NULL REFERENCES tournament_aggregator.matches(id) ON DELETE CASCADE,
    team_id INT NOT NULL REFERENCES tournament_aggregator.teams(id) ON DELETE RESTRICT,
    score INT NOT NULL DEFAULT 0,
    PRIMARY KEY (match_id, team_id)
);

CREATE TABLE IF NOT EXISTS tournament_aggregator.match_player_stats (
    id SERIAL PRIMARY KEY,
    match_id INT NOT NULL,
    user_id INT NOT NULL REFERENCES tournament_aggregator.users(id) ON DELETE CASCADE,
    team_id INT NOT NULL,
    kills INT DEFAULT 0,
    deaths INT DEFAULT 0,
    mvp_points INT DEFAULT 0
);

CREATE TABLE IF NOT EXISTS tournament_aggregator.tournament_prizes (
    id SERIAL PRIMARY KEY,
    tournament_id INT NOT NULL REFERENCES tournament_aggregator.tournaments(id) ON DELETE CASCADE,
    place INT NOT NULL,
    reward_description VARCHAR(255) NOT NULL,
    team_winner_id INT REFERENCES tournament_aggregator.teams(id) ON DELETE SET NULL,
    UNIQUE (tournament_id, place)
);

CREATE TABLE IF NOT EXISTS tournament_aggregator.notifications (
    id SERIAL PRIMARY KEY,
    user_id INT NOT NULL REFERENCES tournament_aggregator.users(id) ON DELETE CASCADE,
    type VARCHAR(50) NOT NULL,
    message TEXT NOT NULL,
    is_read BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS tournament_aggregator.news_posts (
    id SERIAL PRIMARY KEY,
    tournament_id INT REFERENCES tournament_aggregator.tournaments(id) ON DELETE SET NULL,
    title VARCHAR(200) NOT NULL,
    content TEXT NOT NULL,
    author_id INT REFERENCES tournament_aggregator.users(id) ON DELETE SET NULL,
    published_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE UNIQUE INDEX uq_match_player_stats
    ON tournament_aggregator.match_player_stats (match_id, team_id);

ALTER TABLE tournament_aggregator.match_player_stats
    ADD CONSTRAINT fk_stats_participant
        FOREIGN KEY (match_id, team_id)
            REFERENCES tournament_aggregator.match_participants (match_id, team_id)
            ON DELETE CASCADE;

CREATE UNIQUE INDEX uq_team_members_active
    ON tournament_aggregator.team_members (team_id, user_id)
    WHERE left_at IS NULL;