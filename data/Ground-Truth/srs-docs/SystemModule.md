# System Module Mapping



## Batch: .settings

```markdown
| Module                     | File Path                                     | Role (Bean/Service/Servlet/View) |
|---------------------------|-----------------------------------------------|-----------------------------------|
| EXCLUDED - Build/Config    | .settings/org.eclipse.wst.common.project.facet.core.xml | Configuration File                |
```

## Batch: WebContent

Here's the complete list of files from the "WebContent" folder, assigned to their respective business modules, along with their designated roles:

| Module                 | File Path                                | Role (Bean/Service/Servlet/View) |
|-----------------------|------------------------------------------|-----------------------------------|
| Build/Config          | WebContent/WEB-INF/web.xml              | EXCLUDED - Build/Config           |
| Product Management     | WebContent/addProduct.jsp                | View                              |
| Admin                  | WebContent/adminHome.jsp                 | View                              |
| Inventory Management   | WebContent/adminStock.jsp                | View                              |
| Product Management     | WebContent/adminViewProduct.jsp          | View                              |
| Cart                   | WebContent/cartDetails.jsp               | View                              |
| Utility/Infrastructure | WebContent/header.jsp                    | View                              |
| User Authentication    | WebContent/index.jsp                     | View                              |
| User Authentication    | WebContent/login.jsp                     | View                              |
| Order/Checkout         | WebContent/orderDetails.jsp              | View                              |
| Order/Checkout         | WebContent/payment.jsp                   | View                              |
| User Authentication    | WebContent/register.jsp                  | View                              |
| Product Management     | WebContent/removeProduct.jsp             | View                           |
| Order/Checkout         | WebContent/shippedItems.jsp              | View                              |
| Order/Checkout         | WebContent/unshippedItems.jsp            | View                              |
| Product Management     | WebContent/updateProduct.jsp              | View                           |
| Product Management     | WebContent/updateProductById.jsp         | View                              |
| User                   | WebContent/userHome.jsp                  | View                              |
| User                   | WebContent/userProfile.jsp               | View                              |

This table reflects the organization of files by business functionality within the Shopping Cart System, clarifying the purpose of each file in relation to the overall architecture.

## Batch: pom.xml

Here's the assignment of the `pom.xml` file based on the information provided:

```markdown
| Module               | File Path | Role                   |
|---------------------|-----------|------------------------|
| EXCLUDED - Build/Config | pom.xml   | Configuration File     |
```

### Explanation:
- The `pom.xml` file is primarily a configuration file used by Maven for managing project dependencies, plugins, and build configurations. Therefore, it is categorized under "EXCLUDED - Build/Config".

## Batch: src/com/shashi/beans

Here is the table categorizing the provided files based on their associated business modules, along with their respective roles:

| Module               | File Path                                 | Role               |
|----------------------|-------------------------------------------|---------------------|
| Cart                 | src/com/shashi/beans/CartBean.java       | Bean                |
| Demand               | src/com/shashi/beans/DemandBean.java     | Bean                |
| Order/Checkout       | src/com/shashi/beans/OrderBean.java      | Bean                |
| Order/Checkout       | src/com/shashi/beans/OrderDetails.java   | Bean                |
| Product Management    | src/com/shashi/beans/ProductBean.java     | Bean                |
| Order/Checkout       | src/com/shashi/beans/TransactionBean.java | Bean                |
| User Authentication   | src/com/shashi/beans/UserBean.java       | Bean                |

## Batch: src/com/shashi/constants

```markdown
| Module                      | File Path                             | Role               |
|-----------------------------|---------------------------------------|--------------------|
| User Authentication          | src/com/shashi/constants/IUserConstants.java | Constant            |
```

## Batch: src/com/shashi/service

Here is the assignment of each file in the "src/com/shashi/service" folder to its corresponding business module.

```markdown
| Module                   | File Path                                    | Role                          |
|--------------------------|----------------------------------------------|-------------------------------|
| Cart                     | src/com/shashi/service/CartService.java      | Service                       |
| Cart                     | src/com/shashi/service/impl/CartServiceImpl.java | Service Implementation         |
| Demand                   | src/com/shashi/service/DemandService.java    | Service                       |
| Demand                   | src/com/shashi/service/impl/DemandServiceImpl.java | Service Implementation         |
| Order/Checkout           | src/com/shashi/service/OrderService.java     | Service                       |
| Order/Checkout           | src/com/shashi/service/impl/OrderServiceImpl.java | Service Implementation         |
| Product Management       | src/com/shashi/service/ProductService.java    | Service                       |
| Product Management       | src/com/shashi/service/impl/ProductServiceImpl.java | Service Implementation         |
| Transaction Management   | src/com/shashi/service/TransService.java      | Service                       |
| Transaction Management   | src/com/shashi/service/impl/TransServiceImpl.java | Service Implementation         |
| User Authentication      | src/com/shashi/service/UserService.java       | Service                       |
| User Authentication      | src/com/shashi/service/impl/UserServiceImpl.java | Service Implementation         |
```

This table provides a clear overview of the business modules to which each file corresponds, along with their respective roles in the Shopping Cart System.

## Batch: src/com/shashi/srv

Here is the output table categorizing each file in the "src/com/shashi/srv" folder according to its respective business module, along with its role:

| Module                       | File Path                                   | Role                        |
|------------------------------|---------------------------------------------|-----------------------------|
| Product Management            | src/com/shashi/srv/AddProductSrv.java       | Servlet                     |
| Cart                          | src/com/shashi/srv/AddtoCart.java           | Servlet                     |
| Communication                 | src/com/shashi/srv/FansMessage.java         | Servlet                     |
| User Authentication           | src/com/shashi/srv/LoginSrv.java             | Servlet                     |
| User Authentication           | src/com/shashi/srv/LogoutSrv.java            | Servlet                     |
| Order/Checkout                | src/com/shashi/srv/OrderServlet.java         | Servlet                     |
| User Authentication           | src/com/shashi/srv/RegisterSrv.java          | Servlet                     |
| Product Management            | src/com/shashi/srv/RemoveProductSrv.java     | Servlet                     |
| Order/Checkout                | src/com/shashi/srv/ShipmentServlet.java      | Servlet                     |
| Utility/Infrastructure        | src/com/shashi/srv/ShowImage.java            | Servlet                     |
| Product Management            | src/com/shashi/srv/UpdateProductSrv.java     | Servlet                     |
| Cart                          | src/com/shashi/srv/UpdateToCart.java        | Servlet                     |

This table categorizes each file accurately based on its primary function within the system, ensuring that every file is accounted for in the specified business modules.

## Batch: src/com/shashi/utility

| Module                         | File Path                             | Role (Bean/Service/Servlet/View)      |
|--------------------------------|---------------------------------------|----------------------------------------|
| Utility/Infrastructure         | src/com/shashi/utility/DBUtil.java   | Service                                |
| Utility/Infrastructure         | src/com/shashi/utility/IDUtil.java   | Utility                                |
| Utility/Infrastructure         | src/com/shashi/utility/JavaMailUtil.java | Utility                               |
| Utility/Infrastructure         | src/com/shashi/utility/MailMessage.java | Utility                               |
| EXCLUDED - Test/Cucumber       | src/com/shashi/utility/TestMail.java  | Utility                                |

## Batch: src/test/java/com

Here is the output for the provided file list, assigned to appropriate business modules:

| Module                      | File Path                                | Role (Bean/Service/Servlet/View) |
|-----------------------------|------------------------------------------|-----------------------------------|
| EXCLUDED - Test/Cucumber     | src/test/java/com/shashi/test/CucumberTestRunner.java | Test Runner                       |
| EXCLUDED - Test/Cucumber     | src/test/java/com/shashi/test/RunCucumberTest.java    | Test Runner                       |
| EXCLUDED - Test/Cucumber     | src/test/java/com/shashi/test/StepDefinitions.java      | Step Definitions                  |