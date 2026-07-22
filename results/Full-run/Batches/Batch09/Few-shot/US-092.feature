Feature: Promotional Email Subscription

  Scenario: User receives promotional email after opting in
    Given a "user" with ID "guest@gmail.com" exists
    And the "user" has opted in for promotional emails
    When a campaign is sent
    Then the "user" should receive the promotional email

  Scenario: User does not receive promotional email after opting out
    Given a "user" with ID "guest@gmail.com" exists
    And the "user" has opted out of promotional emails
    When a campaign is sent
    Then the "user" should not receive the promotional email

  Scenario: Error logged due to delivery failure for invalid email
    Given a "user" with ID "invalid_email" does not exist
    When a promotional email is sent
    Then the error is logged due to delivery failure