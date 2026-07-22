Feature: Email Notifications for Order Confirmations

  Scenario: User receives email notification for order confirmation
    Given a "user" with ID "guest@gmail.com" exists
    Given the "orders" with ID "TR10001" exists
    When the "user" submits payment of 125999.00 for "orders" with ID "TR10001"
    Then the transaction for "orders" with ID "TR10001" should be "successful"
    Then the user should be redirected to the "orderDetails.jsp" page

  Scenario: User with an invalid email does not receive order confirmation
    Given a "user" with ID "guest@gmail.com" exists
    Given the "orders" with ID "TR10001" exists
    When the "user" submits payment of 125999.00 for "orders" with ID "TR10001"
    Then the transaction for "orders" with ID "TR10001" should be "successful"
    Then the system should display the message "Invalid email address"

  Scenario: User sees notification issues due to email server down
    Given a "user" with ID "guest@gmail.com" exists
    Given the "orders" with ID "TR10001" exists
    When the "user" submits payment of 125999.00 for "orders" with ID "TR10001"
    Then the transaction for "orders" with ID "TR10001" should be "successful"
    Then the system should display the message "Notification issues, please try again later"