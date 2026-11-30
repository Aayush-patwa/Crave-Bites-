# CraveBites | Full-Stack Bakery E-Commerce Application

CraveBites is a full-stack bakery storefront prototype that connects a browser-based shopping experience with a Node.js backend and MySQL database. Customers can browse bakery products, create an account, manage a shopping cart, submit a demonstration order, and view their order history.

The project demonstrates client–server integration, session-based authentication, REST-style APIs, relational data persistence, and an end-to-end order workflow.

> **Project status:** Portfolio prototype intended for local demonstration. This repository does not process or verify real payments and is not production-ready.

## Features

| Module | Functionality |
| --- | --- |
| Storefront | Home page, product categories, product images, and contact form |
| Product catalog | 24 products across cakes, cheesecakes, cookies, and donuts |
| User accounts | Registration, login, logout, and session-based authentication |
| Shopping cart | Add/remove products, update quantities, calculate totals, and retain cart in browser local storage |
| Checkout | Generate order references, create checkout sessions, and submit a fictional transaction reference |
| Order management | Store orders and individual order items in MySQL; retrieve order history for the current user |
| Contact management | Store customer contact submissions in the database |
| Administration | Includes an admin dashboard UI prototype; corresponding admin APIs are not implemented |

## Technology Stack

| Layer | Technologies |
| --- | --- |
| Frontend | HTML5, CSS3, vanilla JavaScript, Fetch API, browser localStorage |
| Backend | Node.js, Express.js, body-parser |
| Database | MySQL, mysql2 |
| Authentication | express-session |
| Payment workflow | UPI-inspired demonstration checkout; separate unfinished Razorpay checkout UI |
| Development | npm, Git, GitHub |

The supplied source uses plain HTML, CSS and JavaScript, not Angular or AngularJS. Although `bcrypt` and `razorpay` are listed as dependencies, the main server does not currently use them to implement password hashing or payment verification.

## System Architecture

```mermaid
flowchart LR
    U[Customer browser] --> F[HTML / CSS / JavaScript]
    F <--> C[Local storage cart]
    F <-->|HTTP requests / JSON| B[Node.js / Express]
    B <--> S[Session state]
    B <-->|SQL queries via mysql2| D[(MySQL)]
    D --- T[Users / Orders / Items / Contact submissions]
```

### Application Workflow

1. The customer browses the product catalog and registers or logs in.
2. Express creates a session and the client checks authentication before adding products to the cart.
3. Cart items and quantities are maintained in browser local storage.
4. The server generates an order reference and creates a pending checkout session.
5. The customer submits a fictional transaction reference on the demonstration checkout page.
6. The backend writes order and item records to MySQL.
7. The order dashboard requests the logged-in user's orders from the backend.

## Project Structure

```text
CraveBites/
├── public/
│   ├── index.html               # Storefront homepage
│   ├── about.html               # About page
│   ├── product.html             # Product catalog and cart
│   ├── login.html               # Login form
│   ├── signup.html              # Registration form
│   ├── upi-checkout.html         # Demo checkout
│   ├── dashboard.html           # Customer order history
│   ├── admin-dashboard.html     # Admin UI prototype
│   ├── checkout.html            # Unfinished Razorpay UI
│   ├── payment-success.html      # Alternate confirmation UI
│   ├── User-Dashboard.html       # Alternate dashboard prototype
│   ├── xyz.js                   # Cart and client-side API integration
│   ├── scr.js                   # Homepage slideshow
│   ├── *.css                    # Stylesheets
│   └── ...                      # Product images and visual assets
├── database/
│   └── schema.sql               # Reconstructed starter database schema
├── server.js                    # Express server and application routes
├── dbconnectivity.js            # MySQL connection configuration
├── dbretrive.js                 # Local database query utility
├── package.json                 # Dependencies and startup command
├── package-lock.json            # Locked dependency versions
├── .env.example                 # Local configuration template
├── .gitignore                   # Excludes dependencies and secrets
└── README.md
```

## Local Setup

### Prerequisites

- Node.js 22 or newer and npm
- MySQL Server and a local database client (e.g., MySQL Workbench)
- Git (if cloning the repository)

### 1. Obtain the source

Clone this repository using the URL shown under GitHub's **Code** button, or download and extract the source. Open a terminal in the folder containing `package.json`.

### 2. Install dependencies

```bash
npm ci
```

### 3. Create the database

Run `database/schema.sql` in MySQL Workbench or an equivalent MySQL client. The SQL file creates `cravebites_db` and the four tables used by the backend. The original database export was not included, so this starter schema was reconstructed from the source queries and may differ from the original schema. Use a new local database rather than overwriting existing data.

### 4. Configure environment variables

In Windows PowerShell:

```powershell
Copy-Item .env.example .env
```

On macOS/Linux or Git Bash:

```bash
cp .env.example .env
```

Edit `.env` with your local MySQL settings and a unique session secret:

```dotenv
PORT=3000
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=your_local_mysql_password
DB_NAME=cravebites_db
SESSION_SECRET=your_long_random_session_secret
```

Generate a session secret locally, if needed:

```bash
node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"
```

Do not commit `.env` or share real credentials.

### 5. Start the application

```bash
npm start
```

Open <http://localhost:3000> in a browser. The health endpoint is available at <http://localhost:3000/api/health>.

For a local demonstration, register with fictional account details, add a product, proceed to checkout, enter a fictional reference such as `DEMO-001`, and review the order dashboard. Do not enter a real banking reference or personal password.

## Main Backend Routes

| Method | Endpoint | Purpose |
| --- | --- | --- |
| GET | `/` | Serve the storefront |
| GET / POST | `/signup` | Display registration form / create account |
| GET / POST | `/login` | Display login form / establish session |
| GET | `/logout` | Destroy session |
| GET | `/api/user` | Return current authentication state |
| GET | `/api/check-auth` | Check authentication state |
| GET | `/api/generate-order-id` | Generate pending order reference |
| POST | `/api/create-checkout` | Store cart information in checkout session |
| POST | `/api/confirm-payment` | Record demonstration order and items (not payment verification) |
| GET | `/api/user-orders` | Retrieve current user's order history |
| GET | `/api/validate-order/:orderId` | Validate a pending session order |
| POST | `/submit-contact` | Save a contact submission |
| GET | `/api/health` | Basic application health check |
| GET | `/api/diagnostics` | Authenticated database connectivity check |

## Database Design

| Table | Purpose |
| --- | --- |
| `user_login` | Customer account information |
| `orders` | Order reference, customer, total, status, and transaction reference |
| `order_items` | Individual products, prices, and quantities linked to an order |
| `contact_submissions` | Customer contact messages |

The order-to-order-items relationship supports multiple products per order; customer order history is retrieved using a SQL join.

## Known Limitations and Future Improvements

- Replace plaintext password storage and matching with bcrypt password hashing.
- Validate product prices and order totals on the server; currently these are supplied by the browser.
- Implement verified payment-provider callbacks and idempotent, transactional order creation before considering real payments.
- Complete role-based authorization and the missing administration endpoints.
- Consolidate duplicate backend routes and legacy dashboard implementations; improve validation, error handling, and session security.
- Add automated tests, a production session store, and deployment configuration.
- Review rights and attribution for all product images and other visual assets before public distribution.

The local MySQL integration has not been end-to-end tested during repository preparation.
