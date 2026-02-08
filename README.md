# Michael vs LeBron Tic Tac Toe

A Rails 8 authentication app with a fully functional Tic Tac Toe game, featuring split-screen Michael Jordan and LeBron James highlights playing in the background.

## Features

### Authentication
- Session-based login with bcrypt password hashing
- Forced password change on first login
- NIST SP 800-63B compliant password policy:
  - Minimum 12 characters
  - Not a commonly used password
  - Cannot match username
- Real-time password strength validation via Stimulus
- Security question-based password recovery (Forgot Password)

### Tic Tac Toe Game
- Play as X against an AI opponent (O)
- AI strategy: tries to win, blocks your wins, takes center/corners
- 3D board design with bold blue X and pink O SVG pieces
- Split-screen YouTube background (Jordan left, LeBron right)
- Turbo-powered moves with no full page reloads

### Design
- Apple-inspired dark UI aesthetic
- Inter/SF Pro typography
- Tailwind CSS v4 styling
- Responsive layout

## Tech Stack

- **Ruby** 4.0.1
- **Rails** 8.1.2
- **Hotwire** (Turbo + Stimulus)
- **Tailwind CSS** v4
- **SQLite3**
- **bcrypt** for password hashing

## Getting Started

### Prerequisites

- Ruby 4.0.1
- Bundler

### Setup

```bash
bundle install
bin/rails db:migrate
bin/rails db:seed
bin/rails tailwindcss:build
bin/rails server
```

Open http://localhost:3000

### Default Credentials

| Username | Password | Note |
|----------|----------|------|
| jermaine | vpn123   | Will prompt for password change on first login |

### Security Question (Forgot Password)

| Question | Answer |
|----------|--------|
| What is the name of your first pet? | buddy |

## Project Structure

```
app/
  controllers/
    sessions_controller.rb      # Login/logout
    passwords_controller.rb     # Password change (NIST)
    forgot_passwords_controller.rb # Security question reset
    games_controller.rb         # Tic Tac Toe + AI
  models/
    user.rb                     # has_secure_password + NIST validation
  views/
    sessions/new.html.erb       # Login page
    passwords/edit.html.erb     # Password change form
    forgot_passwords/           # Forgot password flow
    games/show.html.erb         # Game with YouTube background
    games/_board.html.erb       # 3D board partial
  javascript/controllers/
    password_toggle_controller.js  # Show/hide password
    password_form_controller.js    # Real-time NIST validation
    flash_controller.js            # Auto-dismiss notifications
```

## Screenshots

### Login
Dark teal login screen with social sign-in buttons, matching Apple design aesthetics.

### Password Change
NIST password requirements with real-time validation checkmarks and security question setup.

### Game
Split-screen Jordan vs LeBron highlights with a 3D Tic Tac Toe board overlay.
