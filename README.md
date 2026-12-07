# 🍊 ZingBites – Online Food Delivery Application

> **Discover Food. Order Easily. Enjoy Every Bite.**  
> A Java Full Stack food delivery web application that allows customers to explore restaurants, view menus, manage their cart, and place food orders.

---

## 📌 Project Overview

**ZingBites** is an online food delivery application developed using Java web technologies. The application follows an MVC-based structure and connects to a MySQL database through JDBC.

Customers can create an account, log in, browse restaurants, view food items, add items to their cart, update quantities, enter delivery details, select a payment method, and place an order.

The project was developed to practise and demonstrate Java Full Stack development concepts, including JSP, Servlets, JDBC, MySQL, session management, and CRUD operations.

---

## 🛠️ Technologies Used

| Technology | Purpose |
|------------|---------|
| Java | Backend programming |
| JSP | Dynamic web pages |
| Servlets | Request handling and controller logic |
| JDBC | Java-to-MySQL database connectivity |
| MySQL | Database management |
| HTML5 | Web page structure |
| CSS3 | Styling and responsive layouts |
| Apache Tomcat | Web application server |
| Eclipse IDE | Development environment |

---

## 📁 Project Structure

```text
ZingBites/
│
├── src/main/java/
│   └── com/tap/
│       ├── dao/                 ← DAO interfaces
│       ├── daoimplementation/  ← Database operation implementations
│       ├── module/             ← Model / Java bean classes
│       ├── servlet/            ← Request handling
│       └── utility/            ← Database connection utility
│
├── src/main/webapp/
│   ├── css/                    ← Stylesheets
│   ├── images/                 ← Application images
│   ├── login.html              ← Login page
│   ├── signUp.html             ← Registration page
│   ├── restaurant.jsp          ← Restaurant listing
│   ├── cart.jsp                ← Shopping cart
│   ├── checkout.jsp            ← Checkout page
│   ├── profile.jsp             ← Customer profile
│   └── orderConfirmation.jsp   ← Order confirmation
│
└── README.md
```

*Note: This is the logical structure of the application. Some file names or folders may differ in the current Eclipse project.*

---

## ⚙️ Prerequisites

Make sure the following software is installed:

| Tool | Requirement |
|------|-------------|
| Java JDK | Installed and configured |
| Eclipse IDE | IDE for Java web development |
| Apache Tomcat | Configured in Eclipse |
| MySQL Server | Running |
| MySQL Workbench | Optional, for database management |

---

## 🚀 Setup Instructions

### Step 1 — Import the Project into Eclipse

1. Open Eclipse IDE.
2. Select **File → Import**.
3. Choose **Existing Projects into Workspace** or the appropriate Maven project import option.
4. Browse to the ZingBites project folder.
5. Finish the import.
6. Make sure the project is configured with Apache Tomcat.

### Step 2 — Create the Database

Open MySQL Workbench or your MySQL client and create the database:

```sql
CREATE DATABASE tapfoods;
```

Select the database before creating or importing the project's tables:

```sql
USE tapfoods;
```

Run the SQL table creation scripts used by the project. The database and column names must match the names used in the Java DAO classes.

### Step 3 — Configure the Database Connection

Open the database connection utility:

```text
src/main/java/com/tap/utility/DBconnection.java
```

Check that the connection details match your local MySQL configuration.

Typical connection details include:

```java
String url = "jdbc:mysql://localhost:3306/tapfoods";
String username = "root";
String password = "your_mysql_password";
```

Use your own local MySQL password. Do not publish real database passwords in a public repository.

### Step 4 — Add the MySQL JDBC Driver

Make sure the MySQL Connector/J driver is available to the project.

If the project uses Maven, add the MySQL Connector/J dependency to `pom.xml`. If it uses a manually configured library, add the driver JAR to the project's build path and deployment configuration.

### Step 5 — Run the Application

1. Start MySQL Server.
2. Start Apache Tomcat from Eclipse.
3. Right-click the project.
4. Select **Run As → Run on Server**.
5. Choose the configured Tomcat server.
6. Open the application URL shown in the browser.

The local URL commonly follows this pattern:

```text
http://localhost:8080/YourProjectContextPath/
```

Replace `YourProjectContextPath` with the actual context path configured in Eclipse.

---

## 🌟 Features Overview

### 🔐 User Registration and Login

- New customer registration.
- Customer login.
- Session-based user authentication.
- Access to customer-specific pages after login.

### 🍽️ Restaurant Listing

- Display available restaurants.
- Show restaurant information.
- Browse restaurants and navigate to their menus.
- Support restaurant categories and cuisine information as implemented in the database.

### 📋 Menu Management and Food Items

- Display menu items for a selected restaurant.
- Show food item details, prices, availability, and ratings where provided.
- Add food items to the shopping cart.

### 🛒 Shopping Cart

- Add items to the cart.
- Increase or decrease item quantities.
- Remove items from the cart.
- Calculate item totals and cart subtotal.
- Maintain cart information using the HTTP session.

### 💳 Checkout

- Review the cart before placing an order.
- Enter delivery information.
- Select an available payment method.
- Display the order summary, applicable charges, and total amount.

*Payment method selection in the application should not be described as live payment gateway processing unless a payment gateway has actually been integrated.*

### 📦 Order Placement and Confirmation

- Submit the order from the checkout page.
- Save order information through the backend database layer.
- Display an order confirmation after successful order placement.

### 👤 Customer Profile

- View customer profile information.
- Manage customer details through the profile functionality implemented in the application.

### 🚪 Logout

- End the current user session.
- Redirect the customer to the login page.

---

## 🏛️ Application Architecture – MVC

ZingBites follows the Model–View–Controller (MVC) design pattern.

```text
                 CUSTOMER
                    |
                    v
             JSP / HTML / CSS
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
```

### MVC Components

**1. Model**
- Contains Java classes that represent application data.
- Holds the data used by the application.

**2. View**
- JSP, HTML, and CSS pages display information to the customer.
- Examples include restaurant, cart, checkout, and profile pages.

**3. Controller**
- Servlets receive requests from the browser.
- They process the request, call the required DAO methods, and select the next page or response.

**4. DAO (Data Access Object)**
- Contains database operation methods.
- Separates database-related code from servlet and presentation logic.

**5. JDBC**
- Establishes communication between Java application code and MySQL.

---

## 🔄 Application Workflow

```text
Customer
   |
   v
Registration / Login
   |
   v
Restaurant Listing
   |
   v
Select Restaurant
   |
   v
View Food Menu
   |
   v
Add Items to Cart
   |
   v
Update Cart
   |
   v
Checkout
   |
   v
Enter Delivery Details
   |
   v
Select Payment Method
   |
   v
Place Order
   |
   v
Order Confirmation
```

---

## 🧩 Package Description

| Package | Responsibility |
|---------|----------------|
| `com.tap.dao` | Declares DAO interfaces and database operation contracts |
| `com.tap.daoimplementation` | Implements DAO methods |
| `com.tap.module` | Contains model and Java bean classes |
| `com.tap.servlet` | Handles HTTP requests and responses |
| `com.tap.utility` | Provides database connection utility classes |

---

## 🗄️ Database

**Database Name:** `tapfoods`  
**Database Management System:** MySQL

The database stores the information required by the food delivery application, such as customer, restaurant, menu, cart/order-related data.

The exact table definitions and relationships should be taken from the SQL scripts used in the project.

---

## 🎨 User Interface

ZingBites uses a **Peach + Coral + Cream** visual theme.

| UI Element | Theme |
|------------|-------|
| Primary | Coral |
| Secondary | Peach |
| Background | Cream |
| Cards | White / light cream |
| Text | Dark brown |

The interface is styled with CSS to provide a consistent look across the application's pages.

---

## 🔒 Basic Security and Session Handling

- Customer login state is maintained using `HttpSession`.
- Customer-specific information is accessed through the session.
- Logout invalidates the active session.
- Database operations are handled in the DAO layer.
- Database credentials should be kept private and should not be committed to a public repository.

---

## 🎯 Learning Outcomes

Through this project, I practised:

- Core Java and Object-Oriented Programming.
- JSP and Servlet-based web application development.
- MVC architecture.
- JDBC connectivity with MySQL.
- DAO design pattern.
- CRUD operations.
- Session management.
- HTML and CSS page development.
- Debugging and integrating frontend pages with backend logic.

---

## 👨‍💻 Developer

**Krishnakumar P.**  
Java Full Stack Developer Aspirant

**Project:** ZingBites – Online Food Delivery Application
