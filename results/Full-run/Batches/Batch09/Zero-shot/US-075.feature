Feature: Email Notifications for Order Status Updates

  Scenario: User receives email update on order status change
    Given the customer is logged in
    And the customer is opted-in to receive emails
    And the customer's email is valid
    When the order status changes
    Then the customer should receive an email update

  Scenario: User has unsubscribed from email notifications
    Given the customer is logged in
    And the customer has unsubscribed from email notifications
    When a status update occurs
    Then no email is sent

  Scenario: Email service is down
    Given the customer is logged in
    And the customer is opted-in to receive emails
    And the customer's email is valid
    When the email service is down
    Then the user should not receive the notification and an error logged