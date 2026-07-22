# Thought Process
# The impacted database tables from the schema are:
# 1) user - Columns: email
# 2) transactions - Columns: username, amount
# 3) orders - Columns: orderid, shipped
# 
# The conditional business logic and routing paths identified in the UI Architecture Map are:
# 1) For sending email notifications, the user must be opted-in to receive emails.
# 2) If the user's email address is invalid, no email should be sent.
# 3) If the user has unsubscribed from email notifications, no email should be sent.
# 4) If the email service is down, the system should log an error and not send the email.
# 
# Based on this analysis, the following scenarios will be derived:
# 1) Happy Path: User is opted-in, email is valid, and order status changes.
# 2) Negative Path: User has unsubscribed from email notifications.
# 3) Boundary Case: Email service is down when an email should be sent.

Feature: Email Notifications for Order Status Updates
  As a Registered User
  I want to receive email notifications about order status updates
  So that I am informed about my order status

  @ignore
  Scenario: User receives email update when order status changes
    Given the user is opted-in and their email is valid
    When the order status changes
    Then they receive an email update

  @ignore
  Scenario: User has unsubscribed from email notifications
    Given the user has unsubscribed
    When a status update occurs
    Then no email is sent

  @ignore
  Scenario: Email service is down when an email should be sent
    Given the email service is down
    When an email should be sent
    Then the user should not receive the notification and an error logged