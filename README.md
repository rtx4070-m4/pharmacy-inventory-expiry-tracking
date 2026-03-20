
# Pharmacy Inventory & Expiry Tracking System

## Features
- Batch-level inventory tracking
- Expiry alerts (<= 30 days)
- Transaction-safe deduction (MySQL stored procedure)
- Audit logging
- Python CLI
- Dockerized MySQL

## Setup

### 1. Start MySQL
docker-compose up -d

### 2. Install Python deps
cd app
pip install -r requirements.txt

### 3. Run CLI
python pharmacy_cli.py

## Example Usage
- View inventory
- Deduct stock safely
- View expiry alerts

## Architecture
MySQL (core logic) + Python CLI + Docker
