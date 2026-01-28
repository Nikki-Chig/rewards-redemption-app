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

The system follows a backend-first architecture where all business logic is centralized in service objects. Both RESTful controllers and the command-line interface (CLI) boot the Rails environment and delegate business operations to shared service objects. These services perform transactional operations using ActiveRecord models backed by a SQLite database.

---

### Design Principles
- Controllers are thin and delegate business logic
- Business logic lives in service objects
- Models focus on associations and persistence concerns
- Database constraints enforce correctness
- All state-changing operations are transactional

---

## Project Structure

```
rewards-redemption-app/
├── app/
│   ├── controllers/ # RESTful API endpoints 
│   ├── models/ # ActiveRecord models
│   ├── services/  # Business logic 
│   ├── cli/  # Command-line interface
├── bin/
│   ├── rewards_cli/ # CLI entry point
├── config/
│   ├── routes.rb
│   ├── application.rb
├── db/
│   ├── migrate/ # Database schema and constraints
│   ├── seeds.rb # Seed data for local testing
├── spec/
│   ├── requests/ # API request specs
│   ├── services/ # Service object specs
│   └── models/ # Model specs

```
---

## Setup (Local)
```bash
bundle install
bin/rails db:setup
bin/rewards_cli
```
*Seed Data* :  The project includes seed data to make evaluation easier.
Running `bin/rails db:setup` will create:
- A default user with 500 points
- A small set of active rewards
This allows the CLI and API to be exercised immediately without manual setup.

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
AI tools were used as an assistant for debugging, reviewing edge cases, and refining documentation. All design and implementation decisions were fully reviewed and understood by the author.

---

### Note - General
- CSRF protection is configured for API usage using null_session to support CLI and external clients.
- All API endpoints were manually verified using Postman.
---

## Note - Pagination
For simplicity, API responses are not paginated in this implementation.

In a production system, pagination would be especially important for redemption history, which is an append-only and potentially unbounded dataset. A cursor-based pagination strategy ordered by `created_at` would be a natural fit to ensure consistent performance and predictable result sets as data volume grows.

Pagination would also be considered for browsing rewards if the dataset were to grow significantly, though in most cases the rewards catalog is expected to remain relatively small.

Pagination was intentionally omitted here to keep the solution focused on core correctness, transactional safety, and concurrency handling.

---

## Note - Testing Scope
The test suite focuses primarily on service objects and request-level behavior.

Service objects are extensively tested because they encapsulate all critical business logic, including transactional integrity, locking, and edge-case handling for reward redemption. Request specs validate API behavior end-to-end without tightly coupling tests to controller implementation details.

Dedicated controller unit tests were intentionally omitted, as controllers are thin and primarily delegate work to services. Model tests are minimal because most domain rules are enforced through database constraints and service-level logic rather than complex model behavior.

In a larger production system, additional model and controller tests could be added as complexity grows.

---
