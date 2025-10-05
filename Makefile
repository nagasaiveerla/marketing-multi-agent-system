.PHONY: help install test lint run docker-build docker-up docker-down clean

help:
	@echo "Marketing Multi-Agent System - Make Commands"
	@echo ""
	@echo "install      Install dependencies"
	@echo "test         Run tests"
	@echo "lint         Run linters"
	@echo "run          Run application locally"
	@echo "docker-build Build Docker image"
	@echo "docker-up    Start Docker services"
	@echo "docker-down  Stop Docker services"
	@echo "clean        Clean build artifacts"

install:
	pip install -r requirements.txt
	pip install -e .

test:
	pytest tests/ -v --cov=src --cov-report=html

lint:
	flake8 src/
	black src/ --check
	mypy src/

format:
	black src/
	isort src/

run:
	python -m uvicorn src.api.fastapi_app:app --reload

docker-build:
	docker build -t marketing-agent-system:latest .

docker-up:
	docker-compose up -d

docker-down:
	docker-compose down

docker-logs:
	docker-compose logs -f

clean:
	find . -type d -name "__pycache__" -exec rm -rf {} +
	find . -type f -name "*.pyc" -delete
	find . -type f -name "*.pyo" -delete
	find . -type d -name "*.egg-info" -exec rm -rf {} +
	rm -rf build/ dist/ .pytest_cache/ htmlcov/ .coverage