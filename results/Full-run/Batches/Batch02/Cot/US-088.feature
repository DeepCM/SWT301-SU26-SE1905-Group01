# Thought Process
# 1) The precise database tables and columns impacted from the schema text:
#    - Table: product
#      - Columns: pid, pname, ptype, pinfo, pprice, pquantity
# 2) The conditional business logic and routing paths identified in the UI Architecture Map:
#    - For adding a product, the routing path is through AddProductSrv.java.
#      - Branch Condition: if (userType == null || !userType.equals("admin")) - redirects to login.jsp
#      - Branch Condition: else if (userName == null || password == null) - redirects to login.jsp
#      - The successful addition of a product should not trigger any validation errors if the details are valid.
#      - If required fields are blank or if the price is below zero, appropriate error messages should be displayed.

Feature: Product Management - Validate Product Details Before Addition

  Scenario: Admin adds valid product details
    Given an admin is logged in
    And an admin enters valid product details
    When they submit
    Then the product with ID "P20230423099999" should exist
    And the system should display the message "Product added successfully."

  Scenario: Admin leaves required fields blank
    Given an admin is logged in
    And an admin enters blank required fields
    When they submit
    Then the system should display the message "Error: Required fields cannot be blank."

  Scenario: Admin enters invalid product price
    Given an admin is logged in
    And an admin enters a price below zero during product addition
    When they submit
    Then the system should display the message "Error: Price must be a positive value."