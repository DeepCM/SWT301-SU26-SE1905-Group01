Feature: Guest User Product Browsing

  Scenario: Guest user browses products
    Given the guest is not logged in
    When the guest browses products
    Then the guest should be redirected to the "product" page
    And the system should display the message "Available items are displayed"

  Scenario: Guest user tries to add item to cart
    Given the guest is not logged in
    When the guest adds 1 unit of "APPLE iPhone 13 Pro (Graphite, 512 GB)" to their cart
    Then the guest should be redirected to the "login" page
    And the system should display the message "Please log in or register to add items to your cart"

  Scenario: Guest user tries to view account-related features
    Given the guest is not logged in
    When the guest navigates to the "userProfile" page
    Then the guest should be redirected to the "login" page
    And the system should display the message "Login is required to access this feature"