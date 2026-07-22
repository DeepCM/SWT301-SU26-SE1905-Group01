# Thought Process
# The impacted database tables from the schema are:
# 1) orders: orderid, prodid, quantity, amount, shipped
# 2) transactions: transid, username, time, amount
# 3) usercart: username, prodid, quantity
# 
# The conditional business logic and routing paths identified in the UI Architecture Map are:
# - For the OrderServlet.java, it routes to login.jsp if (userName == null || password == null).
# - For the payment processing, the user must have a valid shopping cart before submitting payment.
# 
# The scenarios derived from this analysis are:
# 1) Happy Path: Valid payment information leads to a successful order confirmation.
# 2) Negative Path: Invalid payment details result in an error message.
# 3) Boundary Case: Payment processing timeout leads to an appropriate error message.

Feature: Transaction Management

  Scenario: Successful payment submission
    Given the customer is logged in
    And the customer has 2 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)" in their cart
    When the customer submits payment of 125999.00 for "order" with ID "TR10001"
    Then the transaction for "order" with ID "TR10001" should be "successful"
    And the customer should be redirected to the "orderDetails.jsp" page
    And the system should display the message "Order placed successfully."

  Scenario: Invalid payment details
    Given the customer is logged in
    And the customer has 2 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)" in their cart
    When the customer submits payment of 0.00 for "order" with ID "TR10001"
    Then the transaction for "order" with ID "TR10001" should be "failed"
    And the system should display the message "Invalid payment details. Please correct your information."

  Scenario: Payment processing timeout
    Given the customer is logged in
    And the customer has 2 unit(s) of "APPLE iPhone 13 Pro (Graphite, 512 GB)" in their cart
    When the customer submits payment of 125999.00 for "order" with ID "TR10001"
    And a timeout occurs during payment processing
    Then the system should display the message "Payment processing timed out. Please try again."