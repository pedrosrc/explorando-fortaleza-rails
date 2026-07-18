# Explorando Fortaleza 🏖️

**Explorando Fortaleza** is a web-based tourism catalog and administrative dashboard built with **Ruby on Rails 8** and **Tailwind CSS**. It is designed to list, search, and manage various points of interest (Places) in the beautiful city of Fortaleza, Ceará, Brazil.

This application provides a public directory of places categorized by interests (e.g., beaches, nature, culture, restaurants) and an administrative panel where authenticated administrators can perform full CRUD (Create, Read, Update, Delete) operations.

---

## 🚀 Key Features

- **Tourism Directory**: Explore a rich list of places of interest in Fortaleza.
- **Categorization**: Multi-category tagging (many-to-many relationship) for each place (e.g., Beaches 🏖️, Bars 🍻, Sports ⚽, Nature 🌳).
- **Administrative Panel**: Secured area to manage places (CRUD).
- **Custom Session-Based Authentication**: Secure administrator login/logout powered by Rails `has_secure_password` (`bcrypt`).
- **Pagination**: Efficient item listings with `will_paginate` (20 items per page).
- **Modern UI/UX**: Built with a clean, fully responsive layout using Tailwind CSS.
- **API Support**: Includes placeholders and configurations for a JSON API namespace under `/api/v1/places`.

---

## 🛠️ Tech Stack & Requirements

- **Ruby**: `4.0.5`
- **Ruby on Rails**: `8.0.2`
- **Node.js**: `24.14.0` (for asset compilation & styling)
- **Database**: PostgreSQL (requires an active PostgreSQL server instance)
- **Styling**: Tailwind CSS (compiled via `tailwindcss-rails`)
- **Key Gems**:
  - `bcrypt` for secure authentication
  - `will_paginate` for list pagination
  - `pg` for PostgreSQL integration
  - `solid_cache`, `solid_queue`, `solid_cable` for modern Rails 8 database-backed engines

---

## ⚙️ Installation & Setup

Follow these steps to get the application running locally.

### 1. Prerequisites
Ensure you have Ruby, Node.js, and PostgreSQL installed on your system. Verify versions with:
```bash
ruby -v
node -v
psql --version
```

### 2. Clone the Repository
```bash
git clone <repository-url>
cd explorando-fortaleza-rails
```

### 3. Install Dependencies
Install all required gems:
```bash
bundle install
```

### 4. Configure Environment Variables
Create a `.env` file in the root directory (or update the existing one) with your PostgreSQL credentials:
```ini
POSTGRES_USER=your_postgres_username
POSTGRES_PASSWORD=your_postgres_password
POSTGRES_HOST=localhost
API_KEY=your_secure_api_key
```

### 5. Setup the Database
Run the migrations and seed the database. The seed file (`db/seeds.rb`) will automatically populate the database with several real-world spots in Fortaleza (e.g., Praia de Iracema, Dragão do Mar, Parque do Cocó) and their corresponding categories:
```bash
bin/rails db:prepare
```
*(This command will create the database, run migrations, and execute the seeds).*

---

## 🔑 Administrative Access

Since the administrative panel is protected by authentication, you need an admin account to create, edit, or delete places.

### Create an Admin User
There is no default user seeded. To create your first administrative user, open the Rails console:
```bash
bin/rails console
```

Inside the console, run:
```ruby
User.create!(
  email: "admin@explorandofortaleza.com",
  password: "securepassword123",
  password_confirmation: "securepassword123"
)
```

Exit the console with `exit` or `Ctrl + D`. You can now navigate to `/login` to access the admin area with these credentials.

---

## 🏃 Running the Application

To run the Rails application with the Tailwind CSS compilation watched in real-time, execute:
```bash
bin/dev
```
If you want to run the server in a simpler mode without Tailwind hot-reloading:
```bash
bin/rails server
```
Then, open your browser and navigate to:
`http://localhost:3000`

---

## 🧪 Testing

To run the test suite (models, controllers, and system tests):
```bash
bin/rails test
```

---

## 📂 Database Schema Overview

The database contains the following main tables:
1. **`users`**: Stores emails and encrypted passwords (`password_digest`) for administrators.
2. **`places`**: Stores tourist spots with `name`, `description`, `content` (detailed description), `address`, `latitude`, and `longitude`.
3. **`categories`**: Stores tags like `Praia` or `Natureza` with their respective icons and unique slugs.
4. **`place_categories`**: Junction table for the many-to-many relationship between places and categories.

---

## ✅ Running RSpec Tests

Besides the Minitest suite (`bin/rails test`), the project also has RSpec tests (models and controllers) located under `/test`.

Prepare the test database (only needed once, or after schema changes):
```bash
bin/rails db:test:prepare
```

Run the full RSpec suite:
```bash
bundle exec rspec
```

Run a single spec file:
```bash
bundle exec rspec test/models/place_spec.rb
```

---

## 📚 Additional Documentation

- [RubyLLM Integration](docs/ruby_llm.md) — how AI-generated place descriptions work, from the admin settings panel down to the `RubyLLM` API calls.
