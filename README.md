# Rewards Redemption App

A backend-focused rewards redemption system built with Ruby on Rails.  
The application exposes RESTful APIs and provides a command-line interface (CLI) to interact with them.

---

## Tech Stack
- Ruby 3.4.3
- Rails 8.0.2
- SQLite (for simplicity and ease of setup)
- RSpec (testing)
- RuboCop (linting, Rails Omakase style)

---

## Interface Choice: Command-Line Interface (CLI)

This project intentionally uses a command-line interface instead of a web-based UI.

The goal of this exercise is to focus on backend correctness, data integrity, and concurrency handling, which are critical concerns for a rewards redemption system. Using a CLI allows the application to remain simple, avoids unnecessary frontend complexity, and still provides a clear way to interact with all backend functionality.

---

## High-Level Architecture

![Rewards Redemption Architecture](docs/architecture.png)


The system follows a simple, backend-first architecture where all business logic is centralized in service objects and accessed via RESTful controllers. The flow starts from a CLI interface, which invokes REST controllers. Controllers delegate all business logic to service objects, which perform transactional operations using ActiveRecord models backed by a SQLite database. A command-line interface (CLI) is used to interact with the application through Rails runner.

---

### Design Principles
- Controllers are thin and delegate business logic
- Business logic lives in service objects
- Models contain associations and validations only
- Database constraints enforce correctness
- All state-changing operations are transactional

### Note
- CSRF protection is configured for API usage using null_session to support CLI and external clients.
- All API endpoints were manually verified using Postman.

---

## Project Structure

```
thanx-rewards/
├── app/
│   ├── controllers/ # RESTful API endpoints 
│   ├── models/ # ActiveRecord models
│   ├── services/  # Business logic (e.g. reward redemption)
│   ├── cli/  # Command-line interface
├── spec/
│   ├── requests/ # API request specs
│   ├── services/ # Service object specs
│   └── models/ # Model specs

```
---

## Setup (Local)
```bash
bundle install
rails db:setup
bin/rewards_cli
```

---

## CLI Usage

After setting up the application, you can interact with the system using the CLI:

```bash
bin/rewards_cli
```
The CLI allows you to:
- View points balance
- Browse available rewards
- Redeem a reward
- View redemption history

---

## AI Usage
AI tools were used as an assistant for reviewing requirements, identifying edge cases, and refining architecture decisions. All code and design decisions were fully reviewed and understood by the author.

---
