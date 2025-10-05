# Marketing Multi-Agent System - Complete Project Structure

## 📁 Project Overview

This is a **production-ready** marketing automation system with three specialized AI agents collaborating through MCP (Model Context Protocol) and JSON-RPC 2.0 communication.

## 🏗️ Complete File Structure

```
marketing-multi-agent-system/
│
├── src/
│   ├── agents/                        # Multi-agent system
│   │   ├── base_agent.py              # Base agent class with lifecycle management
│   │   ├── lead_triage_agent.py       # Lead categorization & scoring
│   │   ├── engagement_agent.py        # Personalized outreach & campaigns
│   │   ├── campaign_optimization_agent.py  # Performance monitoring
│   │   ├── agent_orchestrator.py      # Workflow orchestration
│   │   ├── handoff_manager.py         # Inter-agent communication
│   │   └── __init__.py
│   │
│   ├── memory/                        # 4-tier adaptive memory system
│   │   ├── memory_manager.py          # Unified memory interface
│   │   ├── short_term_memory.py       # Redis-based ephemeral storage
│   │   ├── long_term_memory.py        # PostgreSQL persistent storage
│   │   ├── episodic_memory.py         # Pattern learning storage
│   │   ├── semantic_memory.py         # Neo4j knowledge graph
│   │   ├── memory_consolidation.py    # Memory transfer & cleanup
│   │   ├── graph_store.py             # Graph database utilities
│   │   └── __init__.py
│   │
│   ├── mcp/                           # Model Context Protocol
│   │   ├── mcp_server.py              # MCP server implementation
│   │   ├── mcp_client.py              # MCP client
│   │   ├── jsonrpc_handler.py         # JSON-RPC 2.0 handler
│   │   ├── transport_websocket.py     # WebSocket transport
│   │   ├── transport_http.py          # HTTP transport
│   │   ├── resource_manager.py        # Data resource management
│   │   └── __init__.py
│   │
│   ├── api/                           # REST API
│   │   ├── fastapi_app.py             # Main FastAPI application
│   │   ├── routes.py                  # API endpoints
│   │   ├── websocket_handler.py       # Real-time WebSocket
│   │   ├── middleware.py              # Security & logging middleware
│   │   └── __init__.py
│   │
│   ├── models/                        # Data models
│   │   ├── lead.py                    # Lead data model
│   │   ├── campaign.py                # Campaign model
│   │   ├── interaction.py             # Interaction model
│   │   ├── conversation.py            # Conversation model
│   │   ├── agent_action.py            # Agent action model
│   │   ├── memory_models.py           # Memory data models
│   │   └── __init__.py
│   │
│   ├── utils/                         # Utilities
│   │   ├── logger.py                  # Logging configuration
│   │   ├── data_loader.py             # CSV data loader
│   │   ├── metrics.py                 # Marketing metrics calculator
│   │   ├── validators.py              # Data validation
│   │   ├── security.py                # Security utilities
│   │   └── __init__.py
│   │
│   └── config/                        # Configuration
│       ├── settings.py                # Application settings
│       ├── agent_config.yaml          # Agent configurations
│       ├── mcp_config.yaml            # MCP settings
│       ├── memory_config.yaml         # Memory system config
│       └── __init__.py
│
├── tests/                             # Test suite
│   ├── conftest.py                    # Test fixtures
│   ├── test_agents.py                 # Agent tests
│   ├── test_memory.py                 # Memory tests
│   ├── test_mcp.py                    # MCP tests
│   ├── test_integration.py            # Integration tests
│   └── test_performance.py            # Performance tests
│
├── docs/                              # Documentation
│   ├── ADR-001-agent-architecture.md  # Architecture decisions
│   ├── ADR-002-memory-system.md       # Memory design
│   ├── ADR-003-mcp-integration.md     # MCP integration
│   ├── ADR-004-scalability-strategy.md # Scalability plan
│   ├── api-specification.yaml         # OpenAPI spec
│   ├── deployment-runbook.md          # Deployment guide
│   ├── security-hardening.md          # Security guide
│   └── conversation-flows.md          # Workflow diagrams
│
├── deployment/                        # Deployment configs
│   ├── Dockerfile                     # Docker image
│   ├── docker-compose.yml             # Multi-container setup
│   ├── kubernetes/                    # K8s manifests
│   │   ├── deployment.yaml
│   │   ├── service.yaml
│   │   └── ingress.yaml
│   ├── nginx.conf                     # Nginx config
│   └── supervisord.conf               # Process manager
│
├── data/                              # Data directory
│   └── .gitkeep                       # (CSV files go here)
│
├── .github/
│   └── workflows/
│       └── ci.yml                     # CI/CD pipeline
│
├── requirements.txt                   # Python dependencies
├── setup.py                           # Package setup
├── pyproject.toml                     # Build configuration
├── README.md                          # Project documentation
├── .env.example                       # Environment template
├── .gitignore                         # Git ignore rules
├── .dockerignore                      # Docker ignore rules
├── Makefile                           # Build commands
├── LICENSE                            # MIT License
├── CONTRIBUTING.md                    # Contribution guidelines
└── prometheus.yml                     # Monitoring config
```

## 🎯 Key Components

### **1. Three Specialized Agents**
- **Lead Triage Agent**: Categorizes leads, calculates scores, enriches data
- **Engagement Agent**: Manages multi-channel outreach (email, SMS, social)
- **Campaign Optimization Agent**: Monitors KPIs, A/B testing, auto-optimization

### **2. Four-Tier Memory System**
- **Short-term**: Redis (1-hour TTL, active conversations)
- **Long-term**: PostgreSQL (customer history, preferences)
- **Episodic**: PostgreSQL (successful patterns for learning)
- **Semantic**: Neo4j (knowledge graph, relationships)

### **3. MCP Protocol Implementation**
- JSON-RPC 2.0 for method calls
- HTTP and WebSocket transports
- Secure resource access management
- Real-time bidirectional communication

### **4. Production-Ready Features**
- JWT authentication & RBAC
- Rate limiting & request validation
- Comprehensive error handling
- Structured logging with correlation IDs
- Health checks & monitoring
- Docker & Kubernetes support

## 🚀 Quick Start

```bash
# 1. Clone and setup
git clone <repo-url>
cd marketing-multi-agent-system
cp .env.example .env

# 2. Install dependencies
pip install -r requirements.txt

# 3. Start services
docker-compose up -d

# 4. Run application
python src/api/fastapi_app.py

# 5. Access
# API: http://localhost:8000
# Docs: http://localhost:8000/docs
# MCP: http://localhost:8001
```

## 📊 Technology Stack

- **Python 3.11+**: Core language
- **FastAPI**: REST API framework
- **PostgreSQL 15**: Relational database
- **Redis 7**: Cache & short-term memory
- **Neo4j 5**: Graph database
- **WebSockets**: Real-time communication
- **Docker/K8s**: Containerization
- **Prometheus/Grafana**: Monitoring

## 🔧 Development Commands

```bash
make install      # Install dependencies
make test         # Run test suite
make lint         # Run linters
make run          # Run locally
make docker-up    # Start Docker services
```

## 📈 Scalability

Designed to handle **10x load increase**:
- Horizontal scaling (stateless API)
- Connection pooling
- Redis caching
- Async processing
- Rate limiting
- Target: 100K+ leads/day, 1000+ req/s

## 🔒 Security

- JWT-based authentication
- Role-based access control
- Input validation & sanitization
- SQL injection prevention
- XSS protection
- HTTPS/TLS only
- Audit logging

## 📝 API Endpoints

```
POST   /api/v1/leads              # Create lead
GET    /api/v1/leads/{id}         # Get lead
POST   /api/v1/agents/triage      # Trigger triage
POST   /api/v1/agents/engage      # Trigger engagement
POST   /api/v1/agents/optimize    # Trigger optimization
POST   /api/v1/campaigns          # Create campaign
GET    /api/v1/campaigns/{id}/metrics  # Get metrics
POST   /api/v1/workflows          # Execute workflow
GET    /api/v1/memory/stats       # Memory statistics
```

## 🧪 Testing

```bash
pytest tests/ -v --cov=src --cov-report=html
```

Coverage target: **80%+**

## 📚 Documentation

All documentation is in the `docs/` folder:
- Architecture Decision Records (ADRs)
- API specifications (OpenAPI)
- Deployment runbooks
- Security hardening guide
- Conversation flow diagrams

## 🤝 Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

## 📄 License

MIT License - See [LICENSE](LICENSE) file

## 👥 Support

- GitHub Issues: For bug reports
- Documentation: `/docs` folder
- API Docs: `/docs` endpoint when running

---

**Built by Purple Merit Technologies for enterprise marketing automation** 🚀
