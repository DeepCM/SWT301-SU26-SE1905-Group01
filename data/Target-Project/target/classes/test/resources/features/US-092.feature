# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: user
#      - Column: email
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - User must opt-in for promotional emails during registration.
#    - If a user opts out after registration, they should not receive promotional emails.
#    - If an invalid email address is present in the system, an error should be logged when attempting to send a promotional email.

Feature: Promotional Email Campaigns

  @ignore
  Scenario: User receives promotional email after opting in
    Given a user with email "user@example.com" has opted in for promotional emails
    When a promotional email campaign is sent
    Then the user should receive the promotional email

  @ignore
  Scenario: User does not receive promotional email after opting out
    Given a user with email "user@example.com" has opted out of promotional emails
    When a promotional email campaign is sent
    Then the user should not receive the promotional email

  @ignore
  Scenario: Error logged for invalid email address
    Given a user with an invalid email address "invalid-email"
    When a promotional email is sent
    Then the error should be logged due to delivery failure