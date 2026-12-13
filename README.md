Markdown# 🍊 ZingBites – Online Food Delivery Application

> **Discover Food. Order Easily. Enjoy Every Bite.**  
> A Java Full Stack food delivery web application with a Customer Storefront and Admin Panel that allows customers to explore restaurants, view menus, manage their cart, and place food orders, while administrators monitor analytics, manage restaurants and menus, and track live orders.

---

## 📌 Project Overview

**ZingBites** is an online food delivery application developed using Java web technologies. The application follows an MVC-based structure and connects to a MySQL database through JDBC.

Customers can create an account, log in, browse restaurants, view food items, add items to their cart, update quantities, enter delivery details, select a payment method, and place an order.

Administrators have a dedicated **Admin Panel** (`/adminDashboard` and `/adminOrders`) to monitor live platform statistics (restaurants, menu items, customers, and total orders), manage restaurants and menus, search and filter customer orders, update order statuses in real time, and view a continuous sliding **Recent Orders** banner.

The project was developed to practise and demonstrate Java Full Stack development concepts, including JSP, Servlets, JDBC, MySQL, session management, and CRUD operations.

---

## 🛠️ Technologies Used

| Technology | Purpose |
|------------|---------|
| Java | Backend programming |
| JSP | Dynamic customer and admin web pages |
| Servlets | Request handling and controller logic |
| JDBC | Java-to-MySQL database connectivity |
| MySQL | Database management |
| HTML5 | Web page structure |
| CSS3 | Styling, animations, and responsive layouts |
| JavaScript | Real-time order filtering and continuous banner synchronization |
| Apache Tomcat | Web application server |
| Eclipse IDE | Development environment |

---

## 📁 Project Structure

```text
ZingBites/
│
├── src/main/java/
│   └── com/tap/
│       ├── dao/                 ← DAO interfaces (including AdminDashboardDao, AdminOrderDao, AdminMenuDao)
│       ├── daoimplementation/  ← Database operation implementations
│       ├── module/             ← Model / Java bean classes (AdminDashboard, AdminOrder, etc.)
│       ├── servlet/            ← Request handling (Customer & Admin Servlets)
│       └── utility/            ← Database connection utility
│
├── src/main/webapp/
│   ├── admin/
│   │   ├── dashboard.jsp       ← Admin Dashboard with stats, Order Management & Recent Orders banner
│   │   └── orders.jsp          ← Dedicated View Orders & status management page
│   ├── css/                    ← Stylesheets
│   ├── images/                 ← Application images
│   ├── login.html              ← Login page
│   ├── signUp.html             ← Registration page
│   ├── restaurant.jsp          ← Restaurant listing
│   ├── menu.jsp                ← Restaurant food menu
│   ├── cart.jsp                ← Shopping cart
│   ├── checkout.jsp            ← Checkout page
│   ├── order.jsp               ← Order processing page
│   ├── success.jsp             ← Order confirmation / success page
│   └── profile.jsp             ← Customer profile
│
└── README.md
Note: This reflects the core structure of the application; additional admin or supporting files may exist in the Eclipse project.⚙️ PrerequisitesMake sure the following software is installed:ToolRequirementJava JDKInstalled and configuredEclipse IDEIDE for Java web developmentApache TomcatConfigured in EclipseMySQL ServerRunningMySQL WorkbenchOptional, for database management🚀 Setup InstructionsStep 1 — Import the Project into EclipseOpen Eclipse IDE.Select File → Import.Choose Existing Projects into Workspace or the appropriate Maven project import option.Browse to the ZingBites project folder.Finish the import.Make sure the project is configured with Apache Tomcat.Step 2 — Create the DatabaseOpen MySQL Workbench or your MySQL client and create the database:SQLCREATE DATABASE tapfoods;
Select the database before creating or importing the project's tables:SQLUSE tapfoods;
Run the SQL table creation scripts used by the project (user, restaurant, menu, order, etc.). The database and column names must match the names used in the Java DAO classes.Step 3 — Configure the Database ConnectionOpen the database connection utility:Plaintextsrc/main/java/com/tap/utility/DBconnection.java
Check that the connection details match your local MySQL configuration.Typical connection details include:JavaString url = "jdbc:mysql://localhost:3306/tapfoods";
String username = "root";
String password = "your_mysql_password";
Use your own local MySQL password. Do not publish real database passwords in a public repository.Step 4 — Add the MySQL JDBC DriverMake sure the MySQL Connector/J driver is available to the project.If the project uses Maven, add the MySQL Connector/J dependency to pom.xml. If it uses a manually configured library, add the driver JAR to the project's build path and deployment configuration.Step 5 — Run the ApplicationStart MySQL Server.Start Apache Tomcat from Eclipse.Right-click the project.Select Run As → Run on Server.Choose the configured Tomcat server.Open the application URL shown in the browser.The local URL commonly follows this pattern:Plaintexthttp://localhost:8080/YourProjectContextPath/
Replace YourProjectContextPath with the actual context path configured in Eclipse.🌟 Features Overview👤 Customer Storefront Features🔐 User Registration and LoginNew customer registration.Customer login with session-based user authentication.Access to customer-specific pages after login.🍽️ Restaurant Listing & Food MenuDisplay available restaurants with categories and cuisine information.Browse restaurants and view menu items with prices, availability, and ratings.Add food items to the shopping cart.🛒 Shopping CartAdd items to the cart, increase or decrease quantities, and remove items.Calculate item totals and cart subtotal using HttpSession.💳 Checkout & Order ConfirmationReview the cart, enter delivery details, and select an available payment method (cash, card, upi).Display the order summary, applicable charges, and total amount.Submit the order, persist records in MySQL, and display the order confirmation page (success.jsp).Payment method selection in the application simulates checkout payment choices rather than live payment gateway processing.🧾 Customer Profile & LogoutView and manage customer profile details.Invalidate the active session on logout and redirect to the login page.🛡️ Admin Panel Features (/adminDashboard & /adminOrders)📊 Admin Dashboard OverviewDisplays live summary cards for Total Restaurants, Total Menu Items, Total Customers, and Total Orders fetched via AdminDashboardDaoImpl.Quick navigation sidebar for Dashboard, Manage Restaurants, Manage Menu, View Orders, Admin Profile, and Logout.📦 Order Management & Live FilteringDisplays all customer orders joined across order, user, and restaurant tables via AdminOrderDaoImpl.Filter orders in real time by Order ID, Customer Name, or Restaurant Name, as well as quick date filters (All Orders, Today, This Week, This Month) and custom From / To date ranges.Update order statuses (pending, process, paid, unpaid) directly from both the Admin Dashboard and the dedicated View Orders page (/adminOrders).🎞️ Continuous Sliding Recent Orders BannerFull-frame horizontal marquee banner on the dashboard showcasing the latest customer orders with order ID, customer name, restaurant, timestamp, total amount, and live status badge.Pauses smoothly on hover for easy inspection.🏛️ Application Architecture – MVCZingBites follows the Model–View–Controller (MVC) design pattern across both Customer and Admin modules.Plaintext            CUSTOMER / ADMIN
                    |
                    v
           JSP / HTML / CSS / JS
                  (VIEW)
                    |
                    v
                 SERVLET
               (CONTROLLER)
                    |
                    v
              JAVA MODEL
                    |
                    v
                  DAO
             (DATA ACCESS)
                    |
                    v
                  JDBC
                    |
                    v
              MYSQL DATABASE
                  tapfoods
MVC Components1. ModelJava bean classes representing domain and admin entities (AdminDashboard, AdminOrder, etc.).2. ViewCustomer pages (restaurant.jsp, menu.jsp, cart.jsp, checkout.jsp, success.jsp, profile.jsp) and Admin pages (/admin/dashboard.jsp, /admin/orders.jsp).3. ControllerServlets (AdminDashboardServlet, AdminOrderServlet, OrderServlet, etc.) that process HTTP requests, invoke DAO methods, and route responses.4. DAO (Data Access Object)Interfaces (AdminDashboardDao, AdminOrderDao) and implementations (AdminDashboardDaoImpl, AdminOrderDaoImpl) encapsulating SQL queries and status updates.5. JDBCEstablishes database connectivity between Java and MySQL via DBconnection.java.🔄 Application WorkflowPlaintextCustomer Flow:
Registration / Login -> Restaurant Listing -> View Menu -> Add to Cart -> Checkout -> Place Order -> Order Confirmation

Admin Flow:
Admin Dashboard -> View Live Stats -> Filter & Manage Orders -> Update Order Status -> Monitor Sliding Recent Orders
🧩 Package DescriptionPackageResponsibilitycom.tap.daoDeclares DAO interfaces and database operation contractscom.tap.daoimplementationImplements JDBC/SQL DAO methodscom.tap.moduleContains model and Java bean classescom.tap.servletHandles HTTP GET/POST requests and redirects/forwardscom.tap.utilityProvides database connection utility classes🗄️ DatabaseDatabase Name: tapfoodsDatabase Management System: MySQLThe database stores customer, restaurant, menu, and order records:user: Stores registered customers and admin users (id, name, role, etc.).restaurant: Stores restaurant listings (restaurantId, name, etc.).menu: Stores food items (deletedAt used for active item counts).order: Stores customer orders (orderId, id foreign key referencing user.id, restaurantId, orderDate, totalAmount, status, paymentMethod).🎨 User InterfaceZingBites uses a warm food-inspired palette across its Customer Storefront and Admin Panel:UI AreaPaletteCustomer StorefrontCream (#FAF7F0), Burgundy, Terracotta (#D96C45), Mustard (#E8B44A), Forest Green (#244C3A)Admin PanelCoral-Orange (#FF5E3A), Gold (#F5B971), Crisp White (#FFFFFF), Soft Cool Grey (#F4F5FA), Dark Espresso (#1D1B26)🔒 Basic Security and Session HandlingUser and admin session state is maintained using HttpSession.Parameterized PreparedStatement queries are used across DAO implementations to prevent SQL injection.Logout invalidates the active session.Database credentials should be kept private and excluded from public commits.🎯 Learning OutcomesThrough this project, I practised:Core Java and Object-Oriented Programming.JSP and Servlet-based web application development.MVC architecture across Customer and Admin workflows.JDBC connectivity with MySQL and multi-table SQL JOIN queries.DAO design pattern and parameterized CRUD operations.Session management and Post-Redirect-Get (PRG) form handling.HTML5, CSS3 animations, and JavaScript DOM filtering.Debugging and integrating frontend pages with backend logic.👨‍💻 DeveloperKrishnakumar P.Java Full Stack Developer AspirantProject: ZingBites – Online Food Delivery Application# 🍊 ZingBites – Online Food Delivery Application

> **Discover Food. Order Easily. Enjoy Every Bite.**  
> A Java Full Stack food delivery web application featuring a customer ordering storefront and an interactive Admin Dashboard for managing restaurants, menus, and live customer orders.

---

## 📌 Project Overview

**ZingBites** is a full-stack web application built using **Java (JSP, Servlets, JDBC)** and **MySQL**, structured around the **MVC (Model–View–Controller)** and **DAO (Data Access Object)** architectural patterns.

- **Customer Storefront:** Users can register, log in, browse restaurants, explore menus, manage their shopping cart in session, enter delivery details, choose a payment method, and place orders with instant order confirmation.
- **Admin Dashboard (`/adminDashboard` & `/adminOrders`):** Administrators can monitor live platform statistics, search and filter customer orders by keyword or date range, update order statuses in real time (`pending`, `process`, `paid`, `unpaid`), and manage restaurants and menu items.

---

## 🛠️ Tech Stack

| Layer | Technologies |
| :--- | :--- |
| **Backend** | Java, Jakarta Servlets, JSP, JDBC |
| **Database** | MySQL (`tapfoods` schema) |
| **Frontend** | HTML5, CSS3 (Custom Variables, Grid/Flexbox, Keyframe Animations), JavaScript |
| **Server & Tools** | Apache Tomcat, Eclipse IDE, MySQL Workbench, Git & GitHub |

---

## 🌟 Key Features

### 🛍️ Customer Experience
- **Authentication & Sessions:** Customer sign-up, login, `HttpSession`-based access control, and secure logout.
- **Restaurant & Menu Discovery:** Browse listed restaurants and view dish details, pricing, and availability.
- **Dynamic Shopping Cart:** Add items, increment/decrement quantities, remove items, and calculate live subtotals.
- **Checkout & Order Confirmation:** Review cart summary, enter delivery details, select payment mode (`cash`, `card`, `upi`), and view order confirmation (`success.jsp`).
- **Customer Profile:** View and manage customer account information (`profile.jsp`).

### 📊 Admin Panel (`/adminDashboard` & `/adminOrders`)
- **Live Overview Metrics:** Real-time counts for active restaurants, listed menu items, registered customers, and total orders.
- **Order Management Table:** Displays joined order, customer, and restaurant data with instant search (Order ID, Customer, Restaurant), quick date filters (`Today`, `This Week`, `This Month`), custom date range filtering, and inline status updates.
- **Animated Recent Orders Banner:** Continuous horizontal marquee displaying recent customer orders alongside platform activity summaries.
- **Restaurant & Menu Administration:** Dedicated views to manage restaurant listings and menu catalogs.

---

## 🏛️ Architecture & Request Flow

ZingBites separates presentation, routing, business models, and database persistence:

```text
Browser (JSP / HTML / CSS / JS)
              │
              ▼
   Servlets (Controller Layer)
   ├── /adminDashboard  → AdminDashboardServlet
   ├── /adminOrders     → AdminOrderServlet
   └── Customer Flows   → Login, Cart, Checkout & Order Servlets
              │
              ▼
   Java Models / Beans (com.tap.module)
              │
              ▼
   DAO Interfaces & Implementations (com.tap.dao / daoimplementation)
              │
              ▼
   JDBC Utility (DBconnection.java) ──► MySQL Database (tapfoods)
```

---

## 📁 Project Structure

```text
ZingBites/
├── src/main/java/
│   └── com/tap/
│       ├── dao/                  # DAO interfaces (AdminDashboardDao, AdminOrderDao, AdminMenuDao, etc.)
│       ├── daoimplementation/    # JDBC implementations using PreparedStatement
│       ├── module/               # Model classes / JavaBeans (AdminDashboard, AdminOrder, etc.)
│       ├── servlet/              # Jakarta Servlets (AdminDashboardServlet, AdminOrderServlet, etc.)
│       └── utility/              # Database connection helper (DBconnection.java)
│
├── src/main/webapp/
│   ├── admin/                    # Admin panel JSP views (dashboard.jsp, orders.jsp, etc.)
│   ├── css/                      # Modular stylesheets (cart.css, checkout.css, profile.css, etc.)
│   ├── images/                   # Brand, banner, category, and restaurant assets
│   ├── videos/                   # Promotional storefront media
│   ├── cart.jsp                  # Shopping cart view
│   ├── checkout.jsp              # Delivery & payment checkout view
│   ├── menu.jsp                  # Restaurant menu view
│   ├── order.jsp                 # Customer order view
│   ├── profile.jsp               # Customer profile view
│   ├── restaurant.jsp            # Restaurant listing view
│   ├── success.jsp               # Order confirmation view
│   ├── login.html                # Customer login page
│   └── signUp.html               # Customer registration page
│
└── README.md
```

---

## 🗄️ Database Schema Overview (`tapfoods`)

The MySQL database stores core entities and relationships:

- **`user`:** Customer and admin accounts (`id`, `name`, `email`, `password`, `role`, etc.).
- **`restaurant`:** Restaurant profiles (`restaurantId`, `name`, cuisine/rating details).
- **`menu`:** Food items linked to restaurants (`menuId`, `restaurantId`, `itemName`, `price`, `deletedAt`, etc.).
- **`order`:** Customer orders (`orderId`, `id` → foreign key referencing `user.id`, `restaurantId` → foreign key referencing `restaurant.restaurantId`, `orderDate`, `totalAmount`, `status`, `paymentMethod`).

---

## 🚀 Getting Started

### Prerequisites
- **Java JDK** (JDK 17+ recommended)
- **Apache Tomcat** (Tomcat 10+ for `jakarta.servlet.*`)
- **MySQL Server** & **MySQL Connector/J**
- **Eclipse IDE for Enterprise Java and Web Developers**

### Setup Steps

1. **Clone the Repository**
   ```bash
   git clone https://github.com/Krishnan045/ZingBites.git
   ```

2. **Import into Eclipse**
   - Open Eclipse → **File → Import → Existing Projects into Workspace**.
   - Select the cloned `ZingBites` directory and verify **Apache Tomcat** is set under **Project Properties → Targeted Runtimes**.

3. **Set Up MySQL Database**
   ```sql
   CREATE DATABASE tapfoods;
   USE tapfoods;
   ```
   Execute your table creation scripts to create `user`, `restaurant`, `menu`, and `order`.

4. **Configure Database Credentials**
   Open `src/main/java/com/tap/utility/DBconnection.java` and update your local connection settings:
   ```java
   String url = "jdbc:mysql://localhost:3306/tapfoods";
   String username = "root";
   String password = "your_mysql_password";
   ```

5. **Run on Tomcat**
   - Right-click the project in Eclipse → **Run As → Run on Server**.
   - Access the storefront at `http://localhost:8080/ZingBites/` or the admin dashboard at `http://localhost:8080/ZingBites/adminDashboard`.

---

## 🎨 UI & Design System

ZingBites pairs warm, appetite-driven palettes with responsive card layouts:
- **Customer Storefront:** Burgundy, Terracotta, Mustard, and Cream tones.
- **Admin Dashboard:** Coral (`#ff5e3a`), Warm Gold (`#f5b971`), Soft Slate (`#f4f5fa`), and Deep Espresso (`#1d1b26`) with color-coded order status badges and smooth CSS keyframe animations.

---

## 👨‍💻 Developer

**Krishnakumar P.**  
Java Full Stack Developer Aspirant  
- **GitHub:** [Krishnan045](https://github.com/Krishnan045)
