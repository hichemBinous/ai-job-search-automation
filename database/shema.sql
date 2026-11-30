
CREATE TABLE IF NOT EXISTS candidate_skills (
    id BIGSERIAL PRIMARY KEY,
    skill_name VARCHAR(150) NOT NULL UNIQUE,
    category VARCHAR(100),
    proficiency_level VARCHAR(30) NOT NULL DEFAULT 'Beginner',
    skill_status VARCHAR(30) NOT NULL DEFAULT 'DEMONSTRATED',
    evidence TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    CONSTRAINT valid_proficiency_level
        CHECK (proficiency_level IN (
            'Beginner', 'Intermediate', 'Advanced', 'Expert'
        )),
    CONSTRAINT valid_skill_status
        CHECK (skill_status IN (
            'DEMONSTRATED', 'LEARNING', 'TO_ACQUIRE'
        ))
);

CREATE TABLE IF NOT EXISTS job_offers (
    id BIGSERIAL PRIMARY KEY,
    source VARCHAR(100),
    email_message_id TEXT,
    received_at TIMESTAMPTZ,
    job_title TEXT,
    company TEXT,
    location TEXT,
    region TEXT,
    country TEXT,
    contract_type TEXT,
    work_arrangement TEXT,
    experience_level TEXT,
    publication_date TEXT,
    application_deadline TEXT,
    salary TEXT,
    application_url TEXT,
    main_responsibilities JSONB,
    required_skills JSONB,
    additional_skills JSONB,
    education_requirements JSONB,
    relevance_score INTEGER,
    relevance_category VARCHAR(30),
    matching_skills JSONB,
    transferable_skills JSONB,
    missing_skills JSONB,
    experience_match TEXT,
    strengths JSONB,
    potential_obstacles JSONB,
    recommendation VARCHAR(20),
    recommendation_reason TEXT,
    analysis_limitations JSONB,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    CONSTRAINT unique_job_url UNIQUE (application_url)
);
