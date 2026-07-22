Feature: Promotional Email Subscription

  Scenario: User receives promotional email after opting in
    Given a "user" with ID "registered_user" exists
    And the "user" with ID "registered_user" has opted in for promotional emails
    When a campaign is sent
    Then the "user" with ID "registered_user" should receive the promotional email

  Scenario: User does not receive promotional email after opting out
    Given a "user" with ID "registered_user" exists
    And the "user" with ID "registered_user" has opted out of promotional emails
    When a campaign is sent
    Then the "user" with ID "registered_user" should not receive the promotional email

  Scenario: Error logged due to delivery failure for invalid email
    Given a "user" with ID "invalid_user" exists
    And the "user" with ID "invalid_user" has an invalid email address
    When a promotional email is sent
    Then the system should log the error due to delivery failure