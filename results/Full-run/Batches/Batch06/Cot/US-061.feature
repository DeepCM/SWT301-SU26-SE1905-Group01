# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: product
#      - Column: pid (product ID)
#      - Column: pquantity (product quantity)
#    - Table: user_demand
#      - Column: username (user's email)
#      - Column: prodid (product ID)
#      - Column: quantity (quantity requested)
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - DemandServiceImpl.java handles the demand expression.
#    - If the product is out of stock, the user can express demand.
#    - If the user has already expressed demand for the same product, an error is shown.
#    - If the product ID is invalid, an error is shown.

Feature: Demand for Out-of-Stock Products
  As a customer
  I want to express demand for out-of-stock products
  So that I can be notified when they are available

  Background:
    Given the customer is logged in

  Scenario: Expressing demand for an out-of-stock product
    Given a "product" with ID "P20230423084144" does not have "pquantity" of 1
    When the customer expresses demand for product ID "P20230423084144"
    Then the system should display the message "You will be notified upon restock."

  Scenario: Attempting to express demand for a product already requested
    Given a "user_demand" with username "guest@gmail.com" and prodid "P20230423084144" exists
    When the customer expresses demand for product ID "P20230423084144"
    Then the system should display the message "Demand already exists for this product."

  Scenario: Expressing demand with an invalid product ID
    Given a "product" with ID "INVALID_ID" does not exist
    When the customer expresses demand for product ID "INVALID_ID"
    Then the system should display the message "Invalid product ID."