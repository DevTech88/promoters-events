# 🎟️ Promoters & Events — Rails 8 App

A modern web application built with **Ruby on Rails 8**, **ESBuild**, **TailwindCSS**, and **PostgreSQL**, designed to manage **Promoters** and their associated **Events**.  
This project demonstrates a clean, maintainable Rails 8 stack powered by **Hotwire (Turbo + Stimulus)** for real-time interactivity without heavy JavaScript frameworks.

---

## 🧱 Tech Stack

| Layer               | Technology                                  |
| ------------------- | ------------------------------------------- |
| **Backend**         | Ruby on Rails 8                             |
| **Frontend**        | ESBuild, TailwindCSS, Turbo, Stimulus       |
| **Database**        | PostgreSQL                                  |
| **Testing**         | RSpec & FactoryBot (optional)               |
| **Job Queue**       | Solid Queue (default in Rails 8) or Sidekiq |
| **Version Control** | Git + GitHub                                |
| **Deployment**      | (Heroku / Fly.io / Render)                  |

---

## 🚀 Features

- Manage **Promoters** (CRUD)
- Manage **Events** linked to Promoters
- Prevent deletion of Promoters with existing Events
- Real-time updates via **Turbo Streams**
- Interactive UI with **Stimulus Controllers**
- Responsive design using **TailwindCSS**
- Flash notifications for success/error handling

---

## 🧩 Requirements

Before you start, make sure you have:

- **Ruby** 3.3+
- **Rails** 8.0+
- **PostgreSQL** 14+
- **Node.js** 22+ and **Yarn** or **npm**
- **ESBuild** (handled automatically by Rails)
- **Redis** (optional, if using background jobs or ActionCable)
- **Background Job** Sidekiq

---

## ⚙️ Setup Instructions

### 1. Clone the repository

```bash
git clone https://github.com/rolandoalvarado/zipcova.git
cd zipcova
```
