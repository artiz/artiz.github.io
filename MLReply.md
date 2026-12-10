# Artem Kustikov - Machine Learning Reply

### Project references · Principal Consultant, AI/DevOps/FullStack · 08.2022 – 12.2026

Eight projects delivered at [Machine Learning Reply](https://www.reply.com/machine-learning-reply/de/) in Vienna — from agentic AI platforms and LLM evaluation to high-throughput streaming, data platforms and full-stack products. Several of them I owned end to end, from architecture and code to infrastructure and operations. Customer names are withheld; the domain, scope and technology are as delivered.

[Back to CV](README.md) ¤ [Detailed experience](FullExperience.md) ¤ [artem.kustikov@gmail.com](mailto:artem.kustikov@gmail.com)

## AI & LLM

<div style="display: flex; flex-direction: row; justify-content: space-between">
<div>01.2026 - 09.2026<br/><strong>Self-service agentic AI platform</strong></div>
<div>
Solution Architect / AI Engineer  <i>Logistics customer</i>
</div>
</div>

Business users describe an AI agent in chat, get it back as an editable visual workflow, publish it and run it on real traffic from four channels: a shared mailbox, embeddable web forms, live phone calls and cron schedules. Ships from one codebase as a multi-tenant portal with per-customer branding or as a single-tenant install in the customer's own Azure subscription.

Stack: Next.js, React, ReactFlow, Tailwind CSS • Python, Azure Functions, PydanticAI • Azure OpenAI (Responses API, realtime), Azure AI Foundry (agents, vector stores) • MCP, OAuth2 • Cosmos DB, Storage Queues, Redis, Key Vault, Logic Apps, Entra ID • Terraform, GitHub Actions (OIDC)

* Owned the platform end to end: the Next.js portal and its API, two queue-driven Python services (dispatcher and executor), the realtime voice channel, the multi-tenant data model and the Terraform that builds it from an empty subscription.
* Visual workflow builder on ReactFlow with a streaming assistant that generates the workflow JSON from a chat description; one JSON contract shared by canvas, generator and runtime.
* RAG knowledge layer on Azure AI Foundry vector stores, a Redis-backed human-in-the-loop pause/resume, Salesforce and SAP hand-off as agent tools, and MCP servers behind a full OAuth2 flow with AES-256-GCM-encrypted tokens.
* Live phone calls over WebRTC with short-lived ephemeral tokens, caller transcription and an in-call knowledge-search tool.
* **Result:** a new customer environment is one service principal and a pipeline run; a new tenant is a five-minute database record, with no code change and no Terraform apply.

---

<div style="display: flex; flex-direction: row; justify-content: space-between">
<div>04.2026 - 06.2026<br/><strong>LLM-as-a-Judge chatbot quality monitor</strong></div>
<div>
AI/ML Engineer  <i>GenAI demonstrator for sales</i>
</div>
</div>

A quality layer that plugs into any customer-facing chatbot: every conversation turn is traced to a self-hosted Langfuse and scored asynchronously by an LLM judge, so quality, cost and escalation risk are visible live.

Stack: Python, Jupyter • Node.js, React • AWS Bedrock (Nova, Claude) • Langfuse (self-hosted), ClickHouse, PostgreSQL, Redis, MinIO • Open WebUI, Streamlit • Docker Compose

* Derived the judge prompt from a conversation-analysis notebook and combined the judge with coded metrics: 9 live scores per turn — relevance, accuracy, completeness, clarity, conciseness, helpfulness, tone, hallucination avoidance and an overall score.
* Built an external evaluator service that polls Langfuse and scores any chatbot, and proved it chatbot-agnostic with two different front ends: a Node.js/React chat on the [KateChat](https://github.com/artiz/kate-chat) UI kit and Open WebUI.
* Scores stream back into a quality drawer next to the conversation; the whole stack starts with one Docker Compose command for demos.

---

<div style="display: flex; flex-direction: row; justify-content: space-between">
<div>01.2025 - 12.2025<br/><strong>Web client for an AI chatbot system</strong></div>
<div>
Senior DevOps / FullStack  <i>Enterprise AI assistant</i>
</div>
</div>

The browser client of a multi-model AI assistant: chats, shared workspaces and documents, with model plugins for RAG, image processing and code interpretation.

Stack: AWS Bedrock, OpenAI • AWS Cognito • WebSockets, WebRTC • Playwright • CI/CD with feature environments

* Pluggable AI model support (AWS Bedrock, OpenAI) with RAG, image-processing and code-interpretation plugins.
* Seamless authentication and role-based authorization (RBAC) against AWS Cognito.
* Collaborative chats, workspaces and documents over WebSockets and WebRTC.
* CI/CD with unit and end-to-end tests (Playwright), feature environments, performance testing and code-quality reviews.

## Data Platforms

<div style="display: flex; flex-direction: row; justify-content: space-between">
<div>06.2024 - 12.2026<br/><strong>Unified vehicle data streaming platform</strong></div>
<div>
Senior Java Developer / DevOps  <i>Automotive manufacturer</i>
</div>
</div>

A self-service platform through which data consumers order vehicle data: they pick schemas and data, the platform provisions Kafka topics, access and Flink pipelines, and the data arrives as streams or, downstream, as Apache Iceberg tables in Databricks.

Stack: Java, Quarkus, reactive Hibernate, Flyway • Apache Flink 2.3, Confluent Kafka, Schema Registry • Databricks, Apache Iceberg • Azure Kubernetes Service, API Management, Postgres, Redis • Terraform, Terragrunt, Argo CD, Helm, Cilium, Kyverno • Prometheus, Grafana • Testcontainers, WireMock

* Designed and built the Management API (schemas, data orders, pipelines, provisioning) and the Deployment Service that provisions Kafka topics, ACLs and identity pools on Confluent; delivered about a quarter of the ~60 customer-facing endpoints personally.
* Owned the Flink layer: pipeline persistence with automatic restart of failed jobs, a Redis-backed rules cache, and resumable tooling that migrated and upgraded every pipeline to Flink 2.3.
* Scaled the Azure edge to **~1.5B requests/day** with peaks of **~40K req/s**: tuned API Management and deployed its self-hosted gateway, **cutting average latency from 21 to 16 ms**, and removed **~5M redundant authorization calls per 12 h** with a shared Redis cache at a 99% hit rate.
* mTLS for consumers, managed identity instead of secrets, NIST 8000 security requirements, Terraform/Terragrunt for five environments, and the move to the customer's new Kubernetes platform.
* Root-cause analyses of production incidents, 2nd/3rd-level support, and mentoring of junior and mid-level developers.

---

<div style="display: flex; flex-direction: row; justify-content: space-between">
<div>08.2026 - 09.2026<br/><strong>Asset data platform — reference implementation</strong></div>
<div>
Solution Architect / Data Engineer  <i>Industrial asset management, discovery phase</i>
</div>
</div>

A working slice of a modern document data platform, built to be shown rather than described: documents land in object storage, are parsed by [docling.rs](https://github.com/docling-project/docling.rs) and end up as queryable Apache Iceberg tables. It runs from a clean clone with one command against emulated S3 — no cloud account, no credentials, no client data.

Stack: Python, Polars, PyArrow, DuckDB • Apache Iceberg (PyIceberg) • docling.rs • S3, SQS (LocalStack, moto) • Dagster • Ollama (bge-m3) • WebSocket UI

* Zoned storage (raw, bronze, silver, quarantine) with content-hash identity and versioned reprocessing: an unchanged document is skipped, a new parser version writes a new prefix beside the old one, and history is never overwritten.
* Broken or unsupported documents go to quarantine with an error class and the batch finishes; the ML parsing tier refuses to run without its pinned model bundle, so every output path stays reproducible.
* Web UI for upload, live processing over WebSocket, semantic search with citations back to the source passage, and a view of the Iceberg tables themselves — schema, snapshots, Parquet files.
* 51 tests run the shipping code against an S3 emulator in CI; a written list of discovery questions settles data access before any client code is written.

## Full-Stack & DevOps

<div style="display: flex; flex-direction: row; justify-content: space-between">
<div>06.2026 - 09.2026<br/><strong>Scheduling, billing and contract platform</strong></div>
<div>
Solution Architect / FullStack  <i>Concert organiser group, Vienna</i>
</div>
</div>

Schedules, staffs, bills and contracts everyone who puts on concerts — musicians, singers, conductors, dancers and the staff around them — for several legally separate companies at once, under one login per person.

Stack: TypeScript, Bun • GraphQL, Prisma, PostgreSQL • React, Redux • Google OAuth • AWS ECS Fargate • Terraform, Terragrunt, GitHub Actions • Claude Code

* Multi-tenant model where one login holds several roles, and every query is scoped through explicit per-company access grants (RBAC) that can be gated on a signed contract.
* Scheduling from event recurrences or from the external Palisis ticketing feed, with an immutable snapshot of each performed concert, because invoices and fee confirmations are built from it.
* Visual venue editor, localized contract generation with a custom template engine, SMS notifications, and user manuals in English and German.
* Built end to end with Claude Code as a production-scale case study in AI-assisted development.

---

<div style="display: flex; flex-direction: row; justify-content: space-between">
<div>01.2024 - 06.2024<br/><strong>Online sales forecasting tool</strong></div>
<div>
DevOps Engineer / Senior Developer  <i>Sales forecasting product</i>
</div>
</div>

Moved a forecasting product with API and ML inference services in three languages from AWS (CloudFormation) to a private OpenShift cluster with continuous deployment.

Stack: Java (Spring Boot), Python (FastAPI), R (plumber) • Docker • OpenShift, Helm, Tekton • GitHub Actions • AWS (RDS, EC2, CloudFormation)

* Refactored the Java, Python and R microservices for Kubernetes: health checks, external configuration, faster and versioned Docker builds.
* Migrated the legacy AWS infrastructure (RDS and EC2 on CloudFormation) to OpenShift with Helm charts, Tekton triggers and pipelines.
* Built the GitHub Actions CI/CD framework, including a custom action for HTTP polling in deployment pipelines.

---

<div style="display: flex; flex-direction: row; justify-content: space-between">
<div>08.2022 - 12.2023<br/><strong>Cashier-free store backend and infrastructure</strong></div>
<div>
Senior FullStack Developer / DevOps  <i>Retail technology</i>
</div>
</div>

Backend services and infrastructure for a checkout-free store, connecting an in-store computer-vision system with payments and analytics.

Stack: Azure Kubernetes Service • Terraform, Helm • Elasticsearch • Fiserv, Adyen, PayPal • Azure DevOps, Snyk

* Integrated the computer-vision system into the shopping journey and the payment providers Fiserv, Adyen and PayPal, with a whitelist system that blocks unsupported payment methods.
* Deployment on Azure Kubernetes Service with Terraform and Helm, performance work, Elasticsearch integration and on-site analytics.
* Distributed database migrations as Kubernetes jobs with init-containers, so parallel deployments never collide; Snyk Code and Snyk Container security testing in the Azure DevOps pipeline.

## Related Open Source

* **[docling.rs](https://github.com/docling-project/docling.rs)** — The Rust document converter behind the asset data platform reference implementation: 30+ formats into one `DoclingDocument` for AI and RAG pipelines, now part of the official Docling project.
* **[KateChat](https://github.com/artiz/kate-chat)** — Self-hosted multi-provider LLM chat platform (AWS Bedrock, OpenAI, RAG, MCP); its UI kit is the front end of the LLM-as-a-Judge quality monitor.
