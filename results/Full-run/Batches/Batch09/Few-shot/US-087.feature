Feature: Email Notifications for Order Confirmations

  Scenario: User receives an email notification after placing an order successfully
    Given a customer is logged in
    And a "transaction" with ID "TR10001" exists
    When the order confirmation email is sent
    Then the customer should be redirected to the "userHome" page
    And the system should display the message "Order confirmation email sent successfully."

  Scenario: Error when attempting to send an order confirmation email to an invalid email address
    Given a customer is logged in
    And a "transaction" with ID "TR10001" exists
    And the customer's email address is invalid
    When the order confirmation is attempted to be sent
    Then the system should display the message "Error: Invalid email address."
    And the HTTP response code should be 400

  Scenario: Notification issues due to email server being down
    Given a customer is logged in
    And a "transaction" with ID "TR10001" exists
    When the email server is down
    Then the customer should be redirected to the "userHome" page
    And the system should display the message "Notification issues: Unable to send confirmation email."