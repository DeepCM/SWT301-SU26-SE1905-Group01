Feature: Demand for Out-of-Stock Products

  Scenario: Expressing demand for an out-of-stock product
    Given the customer is logged in
    Given a "product" with ID "P20230423084144" does not exist
    When the customer expresses demand for "P20230423084144"
    Then the system should display the message "You will be notified upon restock."

  Scenario: Attempting to express demand for a product already requested
    Given the customer is logged in
    Given a "user_demand" with username "guest@gmail.com" and prodid "P20230423084144" exists
    When the customer expresses demand for "P20230423084144"
    Then the system should display the message "Demand already exists for this product."

  Scenario: Expressing demand with an invalid product ID
    Given the customer is logged in
    Given a "product" with ID "INVALID_ID" does not exist
    When the customer expresses demand for "INVALID_ID"
    Then the system should display the message "Invalid product ID."