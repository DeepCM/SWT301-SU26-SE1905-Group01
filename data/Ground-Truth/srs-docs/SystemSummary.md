# Software Requirements Specification (SRS) for Shopping Cart System

## 1. Overview
This document serves as a Software Requirements Specification (SRS) for the Shopping Cart System. It captures functionalities, business logic, user roles, data mappings, and acceptance scenarios based on the provided Java MVC2 source code and SQL schema. It will be utilized for mutation testing and future system development.

---

## 2. Actors & Roles
- **Guest**
  - Can browse products.
  - Must register or log in to add products to the cart, place orders, or access user profile.
  
- **Admin**
  - Manages the shopping cart system.
  - Can add, update, remove products.
  - Views inventory and orders (both shipped and unshipped).
  
- **Registered User (Customer)**
  - Can log in and view products.
  - Manages personal cart and places orders.
  - Can view order history and profile details.

---

## 3. Core Functions
### 3.1 User Authentication & Registration Functionality
   - **Technical Description**: Logic implemented in the `login.jsp` and `register.jsp` pages with corresponding servlets (`LoginSrv`, `RegisterSrv`). User credentials are validated against the `user` table in the database.
   - **Data Mappings**:
     - **Read**: `user (email, name, password, mobile, address, pincode)`
     - **Write**: `user (email, name, mobile, address, pincode, password)` (on registration)

   - **Acceptance Scenarios**:
     1. **Success**: User provides valid credentials and is authenticated.
     2. **Failure**: User provides invalid credentials; appropriate error message is displayed.
     3. **Boundary**: Username and password are empty or not properly formatted during registration.

### 3.2 Product Management
   - **Technical Description**: Admins manage products through JSP forms (`addProduct.jsp`, `updateProduct.jsp`, `removeProduct.jsp`) and servlets (`AddProductSrv`, `UpdateProductSrv`, `RemoveProductSrv`). Operations may read and modify the `product` table.
   - **Data Mappings**:
     - **Read**: `product (pid, pname, ptype, pinfo, pprice, pquantity)`
     - **Write**: `product (pid, pname, ptype, pinfo, pprice, pquantity)` (add/update)
     - **Delete**: `product (pid)` (remove)

   - **Acceptance Scenarios**:
     1. **Success**: Admin adds/updates/removes a product successfully.
     2. **Failure**: Attempt to add a product with an existing PID results in an error; product not added.
     3. **Boundary**: Admin fails to provide required fields specifically when adding or updating a product.

### 3.3 Cart Management
   - **Technical Description**: Users can add or remove products from their cart using `cartDetails.jsp` and related servlets (`AddtoCart`, `UpdateToCart`, `RemoveFromCart`). Cart data is managed using the `usercart` and `user_demand` tables.
   - **Data Mappings**:
     - **Read**: `usercart (username, prodid, quantity)`
     - **Write**: `usercart (username, prodid, quantity)` (add/remove)

   - **Acceptance Scenarios**:
     1. **Success**: Product is successfully added or removed from the cart.
     2. **Failure**: Product cannot be added due to insufficient stock; user is notified.
     3. **Boundary**: Attempts to add a product when quantity exceeds available stock.

### 3.4 Order Processing
   - **Technical Description**: Users can place an order through `payment.jsp`, and the process is handled in `OrderServlet`. Order details are recorded in the `orders` table upon successful transaction completion.
   - **Data Mappings**:
     - **Read**: `usercart` (to retrieve items in the cart for ordering)
     - **Write**: `orders (orderid, prodid, quantity, amount)` (creating new orders)

   - **Acceptance Scenarios**:
     1. **Success**: Order placed successfully and reflected in `orders` table.
     2. **Failure**: Transaction fails due to invalid payment details; user is informed.
     3. **Boundary**: Overlapping orders for the same product; conflict in quantities need to be handled.

### 3.5 Viewing Order History
   - **Technical Description**: Users can view their past orders through `orderDetails.jsp`. Query the `orders` table using the user's email to fetch order information.
   - **Data Mappings**:
     - **Read**: `orders (orderid, prodid, quantity, amount, shipped)` (retrieving user order history)

   - **Acceptance Scenarios**:
     1. **Success**: User successfully retrieves and views order history.
     2. **Failure**: User with no prior orders receives an appropriate message.
     3. **Boundary**: User views more orders than available on the UI.

### 3.6 Inventory and Stock Management
   - **Technical Description**: Admins view inventory levels through various admin JSPs, querying the `product` table. Stock levels and product information can be adjusted as required.
   - **Data Mappings**:
     - **Read**: `product (pid, pname, pquantity, image)`
     - **Write**: `product (pid)` (updating stock levels)

   - **Acceptance Scenarios**:
     1. **Success**: Admin views stock correctly and can update as needed.
     2. **Failure**: Action to reduce stock below zero results in notification.
     3. **Boundary**: Edge cases such as concurrent stock updates that require proper synchronization.

---

## 4. Business Logic & Validation
- Password validation rules (length, character type)
- Email must be unique for user registration; check against the `user` table.
- Product ID existence checks for updates and removals.
- Appropriateness of valid quantity logic when adding/removing items from cart.
- Order placement will validate against current cart status prior to finalizing.

---

## 5. Data Mappings Summary
| **Function**           | **Read Tables**                              | **Write Tables**                 | **Delete Tables**                             |
|------------------------|----------------------------------------------|----------------------------------|-----------------------------------------------|
| User Registration      | user                                         | user                             | None                                          |
| User Authentication    | user                                         | None                             | None                                          |
| Product Management     | product                                      | product                          | product                                       |
| Cart Management        | usercart, user_demand                       | usercart                         | None                                          |
| Order Processing       | usercart, product                            | orders                           | None                                          |
| Viewing Order History   | orders                                       | None                             | None                                          |
| Inventory Management    | product                                      | product                          | None                                          |

---

This structured approach facilitates clarity in the Shopping Cart System's architecture, design decisions, functionality, and testing strategies through defined requirements and expected behaviors.