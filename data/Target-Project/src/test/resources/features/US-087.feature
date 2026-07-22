# Thought Process
# The impacted database tables from the schema are:
# 1) orders: orderid, prodid, quantity, amount, shipped
# 2) transactions: transid, username, time, amount
# 3) user: email, name, mobile, address, pincode, password
# 
# The conditional business logic and routing paths identified in the UI Architecture Map are:
# - For sending order confirmation emails, the system checks if the user's email is valid.
# - If the email is invalid, an error message is logged.
# - If the email server is down, a message indicating notification issues is displayed to the user.
# 
# The scenarios derived from this analysis are:
# 1) Happy Path: A user who has successfully placed an order receives an email notification.
# 2) Negative Path: A user with an invalid email does not receive an email, and an error is logged.
# 3) Boundary Case: A user who has placed an order but cannot receive an email due to server issues sees a notification message.

Feature: Order Confirmation Email Notifications
  As a registered user
  I want to receive email notifications for order confirmations
  So that I am informed about my purchases

  @ignore
  Scenario: User receives email notification after successful order placement
    Given a customer is logged in
    And a "orders" with ID "TR10001" exists
    When the order confirmation email is sent
    Then the customer receives an email notification

  @ignore
  Scenario: User with invalid email does not receive email notification
    Given a customer is logged in
    And a "orders" with ID "TR10001" exists
    And the customer's email is invalid
    When the order confirmation is attempted to be sent
    Then an error message is displayed in logs

  @ignore
  Scenario: User sees notification message when email cannot be sent due to server issues
    Given a customer is logged in
    And a "orders" with ID "TR10001" exists
    And the email server is down
    When the order confirmation is attempted to be sent
    Then the customer sees a message indicating notification issues