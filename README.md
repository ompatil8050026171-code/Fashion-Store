# 👗 FashionStore

FashionStore is a full-stack online fashion shopping web application where users can browse products, view product details, select product variants, add products to their cart, place orders, and manage their account.

---

## 📌 Project Overview

FashionStore provides a simple and user-friendly interface for online fashion shopping.

The application is developed using **Java, Spring MVC, JSP, JDBC, MySQL, HTML, CSS, and JavaScript**.

The project follows the **MVC architecture** and uses the **DAO design pattern** to separate database operations from the application logic.

Users can browse products, view product details, manage their cart, proceed to checkout, place orders, and view their previous orders.

---

# 🚀 Features

## 👤 User Authentication

- User Registration
- User Login
- User Logout
- Session Management
- User Account Management

## 🛍️ Product Browsing

- View available products
- Browse products by category
- View product images
- View product details
- View product variants

## 👕 Product Details

Users can view detailed information about individual products, including:

- Product Name
- Product Description
- Product Price
- Product Category
- Product Image
- Product Variant

## 🛒 Shopping Cart

Users can:

- Add products to cart
- View cart items
- Update cart items
- Remove products from cart
- View cart total
- Proceed to checkout

## 💳 Checkout

Users can review their cart and proceed with the checkout process.

## 📦 Order Management

Users can:

- Place orders
- View order confirmation
- View previous orders
- View order details

## 👤 Account Management

Users can manage their account and access their shopping-related information.

---

# 🛠️ Technologies Used

## Frontend

- HTML5
- CSS3
- JavaScript
- JSP

## Backend

- Java
- Spring MVC
- JDBC
- DAO Pattern
- MVC Architecture

## Database

- MySQL

## Server

- Apache Tomcat

## Build Tool

- Maven

## Development Tools

- Eclipse IDE
- MySQL
- Git
- GitHub

- # 🏗️ Project Architecture

FashionStore follows the **MVC (Model-View-Controller) architecture** along with the **DAO design pattern**.

```text
                    USER
                      ↓
                 JSP / HTML
                      ↓
                 Controller
                      ↓
                   Service
                      ↓
                    DAO
                      ↓
                  MySQL
                      ↓
                    DAO
                      ↓
                 Controller
                      ↓
                    JSP
```
MVC Components
📌 Model

The Model layer represents the data and business entities used in the application.

It includes:

User
Product
ProductVariant
Category
Cart
CartItem
Order
OrderItem
🖥️ View

The View layer is implemented using JSP pages.

It is responsible for displaying:

Home page
Products
Product details
Login
Registration
Cart
Checkout
Orders
Order confirmation
🎮 Controller

The Controller layer is implemented using Spring MVC Controllers.

Controllers handle user requests and coordinate between the View and DAO layers.

Examples include:

HomeController
LoginController
RegisterController
ProductController
ProductDetailsController
CartController
AddToCartController
RemoveFromCartController
OrderController
LogoutController
🗄️ DAO

The DAO layer handles database operations.

DAO interfaces include:

UserDAO
ProductDAO
CategoryDAO
CartDAO
OrderDAO

The corresponding DAOImpl classes contain the implementation of database operations.

📂 Project Structure
```
FashionStore
│
├── screenshots
│   ├── cart.png
│   ├── home.png
│   ├── login.png
│   ├── orderConfirmation.png
│   ├── productDetails.png
│   ├── products.png
│   └── register.png
│
├── src
│   └── main
│       ├── java
│       │   └── com.fashionstore
│       │       │
│       │       ├── controller
│       │       │   ├── AddToCartController
│       │       │   ├── CartController
│       │       │   ├── HomeController
│       │       │   ├── LoginController
│       │       │   ├── LogoutController
│       │       │   ├── OrderController
│       │       │   ├── ProductController
│       │       │   ├── ProductDetailsController
│       │       │   ├── RegisterController
│       │       │   └── RemoveFromCartController
│       │       │
│       │       ├── dao
│       │       │   ├── CartDAO
│       │       │   ├── CategoryDAO
│       │       │   ├── OrderDAO
│       │       │   ├── ProductDAO
│       │       │   ├── UserDAO
│       │       │   │
│       │       │   └── impl
│       │       │       ├── CartDAOImpl
│       │       │       ├── CategoryDAOImpl
│       │       │       ├── OrderDAOImpl
│       │       │       ├── ProductDAOImpl
│       │       │       └── UserDAOImpl
│       │       │
│       │       ├── model
│       │       │   ├── Cart
│       │       │   ├── CartItem
│       │       │   ├── Category
│       │       │   ├── Order
│       │       │   ├── OrderItem
│       │       │   ├── Product
│       │       │   ├── ProductVariant
│       │       │   └── User
│       │       │
│       │       └── util
│       │           └── DBConnection
│       │
│       └── webapp
│           ├── assets
│           │   ├── css
│           │   └── images
│           │
│           ├── WEB-INF
│           │   └── views
│           │       ├── partials
│           │       │   ├── header.jsp
│           │       │   └── footer.jsp
│           │       │
│           │       ├── cart.jsp
│           │       ├── checkout.jsp
│           │       ├── home.jsp
│           │       ├── login.jsp
│           │       ├── order-success.jsp
│           │       ├── orders.jsp
│           │       ├── product-details.jsp
│           │       ├── products.jsp
│           │       └── register.jsp
│           │
│           ├── index.jsp
│           └── web.xml
│
├── pom.xml
└── FRONTEND_ENHANCEMENTS.md
```
📦 Package Description
```
| Package         | Purpose                                             |
| --------------- | --------------------------------------------------- |
| `controller`    | Handles HTTP requests and controls application flow |
| `dao`           | Contains DAO interfaces for database operations     |
| `dao.impl`      | Contains implementations of DAO interfaces          |
| `model`         | Contains Java model/entity classes                  |
| `util`          | Contains database connection and utility classes    |
| `WEB-INF/views` | Contains JSP pages used as the application views    |
| `assets/css`    | Contains CSS files for styling                      |
| `assets/images` | Contains product and application images             |
| `screenshots`   | Contains screenshots used in the GitHub README      |

```

1️⃣ User Registration
```
User
 ↓
Register Page
 ↓
RegisterController
 ↓
UserDAO
 ↓
UserDAOImpl
 ↓
MySQL Database
 ↓
Account Created
```
The user provides the required registration details and the information is stored in the database.

2️⃣ User Login
```
User
 ↓
Login Page
 ↓
LoginController
 ↓
UserDAO
 ↓
UserDAOImpl
 ↓
Validate Credentials
 ↓
Create Session
 ↓
Home Page
```
After successful authentication, the user can access the shopping features of the application.

3️⃣ Browse Products
```
Home Page
 ↓
ProductController
 ↓
ProductDAO
 ↓
ProductDAOImpl
 ↓
MySQL Database
 ↓
Product List
 ↓
Products Page
```
Users can browse the available fashion products.

4️⃣ View Product Details
```
Products Page
 ↓
Select Product
 ↓
ProductDetailsController
 ↓
ProductDAO
 ↓
MySQL Database
 ↓
Product Details
 ↓
Product Details Page
```
Users can view detailed information about a selected product.

5️⃣ Add Product to Cart
```
Product Details
 ↓
Select Product / Variant
 ↓
Add to Cart
 ↓
AddToCartController
 ↓
Cart
 ↓
Cart Page
```
The selected product is added to the user's cart.

6️⃣ Cart Management
```
Cart Page
 ↓
CartController
 ↓
CartDAO
 ↓
CartDAOImpl
 ↓
MySQL Database
 ↓
Updated Cart
```
Users can view and manage the products in their cart.

Cart operations include:

Add products
View cart
Remove products
Update cart information
Calculate cart total

7️⃣ Order Confirmation
```
Order
 ↓
Order Successfully Placed
 ↓
Order Confirmation Page
```

# 🗄️ Database Design

FashionStore uses **MySQL** to store and manage application data.

## Main Tables
```
| Table | Purpose |
|---|---|
| `users` | Stores user registration and account information |
| `category` | Stores product categories |
| `product` | Stores product information |
| `product_variant` | Stores product variants such as size or other variations |
| `cart` | Stores cart information |
| `order` | Stores placed order information |
| `order_item` | Stores individual products belonging to an order |
```
### Database Relationship

```text
              USER
                │
                ▼
              CART
                │
                ▼
             PRODUCT
                │
                ▼
          PRODUCT_VARIANT


              USER
                │
                ▼
              ORDER
                │
                ▼
           ORDER_ITEM
                │
                ▼
             PRODUCT


           CATEGORY
                │
                ▼
             PRODUCT
```

🖥️ User Interface

FashionStore provides a user-friendly interface for browsing products, viewing product details, managing the cart, and placing orders.

## 🔐 Login Page

![Login Page](FashionStore/screenshots/login.png)

---

## 📝 Registration Page

![Registration Page](FashionStore/screenshots/register.png)

---

## 🏠 Home Page

![Home Page](FashionStore/screenshots/home.png)

---

## 🛍️ Products Page

![Products Page](FashionStore/screenshots/products.png)

---

## 👕 Product Details

![Product Details](FashionStore/screenshots/productDetails.png)

---

## 🛒 Cart Page

![Cart Page](FashionStore/screenshots/cart.png)

---

## ✅ Order Confirmation

![Order Confirmation](FashionStore/screenshots/orderConfirmation.png)

# 🔐 Security

FashionStore implements basic security mechanisms to protect user accounts and application data.

The application includes:

- User authentication
- Login validation
- Session management
- User-specific cart management
- User-specific order information
- Logout functionality

User sessions are used to maintain the logged-in user's information while navigating through the application.

---

# 🧠 Java Concepts Implemented

This project demonstrates the practical use of several Java and Spring concepts:

- Object-Oriented Programming
- Encapsulation
- Interfaces
- Collections
- MVC Architecture
- DAO Design Pattern
- JDBC
- JSP
- HTTP Sessions
- Maven
- Exception Handling
- MySQL Database Connectivity

### 🏗️ Architecture Used

```text
Spring MVC
     +
DAO Pattern
     +
JDBC
     +
MySQL
     +
JSP

```
🚀 Future Enhancements

Possible future improvements include:

Online Payment Integration
Wishlist
Product Search
Product Filtering
Product Sorting
User Reviews and Ratings
Admin Dashboard
Inventory Management
Order Tracking
Email Notifications
Responsive Mobile Design


After this, your README is basically **complete**. Then we'll do the GitHub **repository Description + Topics**, just like we did for FoodieStore.
