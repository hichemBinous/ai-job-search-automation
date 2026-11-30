# AI-Powered Job Search Automation

An automated job monitoring and matching system built with **n8n, Ollama, PostgreSQL, and Metabase**.

This project aims to simplify the job search process by automatically collecting job opportunities, extracting relevant information, evaluating candidate-job compatibility using a local Large Language Model (LLM), and organizing results in an interactive dashboard.

## Project Overview

The system processes job alert emails and transforms them into structured, searchable job opportunities.

Each offer is evaluated against a candidate skills profile and assigned a relevance score and recommendation.

## Workflow


<img width="1317" height="350" alt="image" src="https://github.com/user-attachments/assets/d94079d0-dcaa-49ce-9413-3747d1487d3b" />


## Dashboard

<img width="932" height="886" alt="image" src="https://github.com/user-attachments/assets/a3b976fe-867e-4fdb-814d-a46b683f4a21" />

## Architecture

```text
Gmail Job Alerts
       |
       v
      n8n
       |
       v
Email Processing & Job Extraction
       |
       v
 Local LLM (Ollama)
    Qwen 2.5 7B
       |
       v
Candidate-Job Matching
       |
       v
Business Validation
       |
       v
   PostgreSQL
       |
       v
    Metabase
       |
       v
Interactive Dashboard
```

## Tech Stack

| Technology | Purpose |
|---|---|
| n8n | Workflow automation and orchestration |
| Ollama | Local LLM execution |
| Qwen 2.5 7B | Job information extraction and evaluation |
| PostgreSQL | Structured data storage |
| Metabase | Data visualization and analytics |
| Docker Compose | Containerized infrastructure |
| Gmail API | Job alert ingestion |

## Key Features

- Automated ingestion of job alert emails.
- Support for Indeed and HelloWork email formats.
- Job offer extraction and normalization.
- AI-powered job relevance evaluation.
- Candidate skills profile stored in PostgreSQL.
- Matching, transferable and missing skills identification.
- Relevance scoring and application recommendations.
- Duplicate offer prevention.
- Interactive dashboard with filtering and prioritization.

## Dashboard

The Metabase dashboard provides an overview of collected opportunities, including:
- Total number of job offers.
- Distribution of application recommendations.
- Offers ranked by relevance score.
- Priority opportunities to review.
- Filtering by source and contract type.




## Future Improvements

- Add more job alert sources.
- Implement automated notifications for high-priority opportunities.
- Improve monitoring and error handling.
- Expand dashboard analytics.

## Security


## Workflow n8n

Le workflow est disponible dans `workflows/job-tracker-public-template.json`.

### Fonctionnalités
- Collecte des offres depuis Gmail (Indeed et HelloWork).
- Extraction des informations avec Ollama.
- Évaluation de la pertinence des offres.
- Validation des compétences du candidat.
- Stockage des offres dans PostgreSQL.

### Prérequis
- n8n
- Ollama avec un modèle compatible
- PostgreSQL
- Un compte Gmail configuré dans n8n

> Ce fichier est un modèle public : les identifiants et paramètres personnels doivent être configurés après import.

The repository does not contain API credentials, passwords, personal email content, or private candidate information.

All sensitive configuration should be managed through environment variables and local credentials.



