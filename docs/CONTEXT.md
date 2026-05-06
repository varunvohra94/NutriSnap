# NutriSnap: Project Context & Memory

## Project Overview
A personal nutrition tracking app using agentic workflows to identify dishes via Vision AI and manage recipes with dynamic unit overrides.

## Tech Stack
- **Frontend**: Next.js (Deployed on Cloud Run)
- **Backend**: FastAPI (Python)
- **Database**: Firestore (NoSQL)
- **AI**: Gemini 1.5 Pro via Vertex AI
- **Infrastructure**: Terraform (Modular)
- **Auth**: Dedicated Service Account managed via Terraform

## Key Logic & Constants
- **Vision-to-Nutrient Logic**:
    1. **Analyze**: Image is processed via Gemini Pro Vision.
    2. **Match**: Compare against existing recipe embeddings.
    3. **Threshold Check**: Only auto-suggest a recipe if confidence score > `X%` (Default: 85%).
    4. **Fallback (If < X%)**:
        - Ask user: "Does this match an existing recipe?" (Used to retrain/tag future searches).
        - If "No": Prompt user to create a new recipe.
- **Recipe Ratios**: Default unit conversions must support user-specific overrides (e.g., 268g for bananas).

## Infrastructure Strategy
- **Isolation**: Environment-based directory structure (`/infrastructure/environments/{env}`).
- **State**: Remote GCS backend with versioning enabled.
- **Identity**: Service Accounts managed per environment to prevent cross-env permission leakage.
- **Security**: Strict Least Privilege. roles/editor is prohibited.
- **Roles**: Targeted access for Vertex AI, Cloud Run, GCS, and Firestore.
- **Environment**: Dev environment initialized with GCS backend.
- **Authentication**: WIF (Workload Identity Federation) via local impersonation.
- **Project ID**: varun-hobby-project-dev


## Progress Log
- [2026-05-05] Initialized project structure and Architect agent.
- [2026-05-05] Defined Vision-to-Nutrient threshold logic and IAM strategy.
- [2026-05-05] Initialized environment-isolated Terraform structure.
- [2026-05-05] Configured WIF for local dev impersonation to replace JSON keys.
- [2026-05-05] Created GCS state bucket and initialized 'dev' environment.
- [2026-05-05] Successfully implemented Keyless Authentication via SA Impersonation.
