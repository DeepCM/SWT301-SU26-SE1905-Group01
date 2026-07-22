Feature: Update Product Details

  Scenario: Successful product update
    Given the admin is logged in
    Given a "product" with ID "P20230423082243" exists
    When the admin navigates to the update product page
    When the admin enters valid product details with ID "P20230423082243", price "130000.00", and quantity "900"
    When the admin submits the update form
    Then the system should display the message "Product update successful"
    Then the admin should be redirected to the "adminViewProduct" page

  Scenario: Update non-existent product
    Given the admin is logged in
    Given a "product" with ID "P99999999999" does not exist
    When the admin navigates to the update product page
    When the admin enters product details with ID "P99999999999", price "130000.00", and quantity "900"
    When the admin submits the update form
    Then the system should display the message "Product not found"
    Then the admin should be redirected to the "adminViewProduct" page

  Scenario: Update product with zero price
    Given the admin is logged in
    Given a "product" with ID "P20230423082243" exists
    When the admin navigates to the update product page
    When the admin enters product details with ID "P20230423082243", price "0.00", and quantity "900"
    When the admin submits the update form
    Then the system should display the message "Price must be greater than zero"
    Then the admin should be redirected to the "adminViewProduct" page