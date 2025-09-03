package databaseClothingStore;

import java.io.FileInputStream;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.Properties;


public class Repository {

    private Properties p = new Properties();

    // opens file with user, password and URL
    public Repository() {
        try {
            p.load(new FileInputStream("src/Java/SQLConn.properties"));
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // creates connection with MySQL
    private Connection createConnection() throws SQLException {
        return DriverManager.getConnection(
                p.getProperty("connectionString"),
                p.getProperty("name"),
                p.getProperty("password")
        );
    }

    // Hwo has bought black pants, size 38, brand 'sweetpants'? List their name
    public String getSweetpantsCostumer() {
        String query = "select customer.firstname as CustomerName, item.name as itemName from customer " +
                "inner join shoppingCart on customer.id = shoppingCart.customerid\n" +
                "inner join orderItems on shoppingCart.id = orderItems.shoppingCartId\n" +
                "inner join item on orderItems.itemId = item.id\n" +
                "where item.name = 'trousers' and item.size = '38' and color = 'black' and brand = 'sweetpants'";
        String name = "";
        String itemName = "";
        try (Connection con = createConnection();
             Statement stmt = con.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {

            while (rs.next()) {
                name = rs.getString("CustomerName");
                itemName = rs.getString("itemName");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return "name: " + name + ", itemName: " + itemName;
    }

    // Create a list with total money spent for each customer. List first name, last name and total amount spent.
    public List<String> getTotalShoppingSum() {
        String query = "select customer.firstName as FirstName, customer.lastName as Surname, sum(orderItems.quantity * item.price) as totalSpent \n" +
                "from customer inner join shoppingCart on customer.id = shoppingCart.customerId\n" +
                "inner join orderItems on shoppingCart.id = orderItems.shoppingCartId\n" +
                "inner join item on orderItems.itemId = item.id\n" +
                "group by customer.id;";
        List<String> customerList = new ArrayList<>();
        String firstName = "";
        String lastName = "";
        int sum;
        try (Connection con = createConnection();
             Statement stmt = con.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {
            while (rs.next()) {
                firstName = rs.getString("FirstName");
                lastName = rs.getString("Surname");
                sum = rs.getInt("totalSpent");
                customerList.add("First name: " + firstName + ", Surname: " + lastName + ", total spent: " + sum + "\n");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return customerList;
    }


    // Create top 5 list based on top sold products.
    public List<String> top5List() {
        String query = "select item.name as itemName, sum(orderItems.quantity) as QTYsold \n" +
                "from item inner join orderItems on item.id = orderItems.itemId\n" +
                "group by item.id order by QTYsold desc limit 5;";
        List<String> customerList = new ArrayList<>();
        String itemName = "";
        int QTYSold;
        try (Connection con = createConnection();
             Statement stmt = con.createStatement();
             ResultSet rs = stmt.executeQuery(query)) {
            while (rs.next()) {
                itemName = rs.getString("itemName");
                QTYSold = rs.getInt("QTYsold");
                customerList.add("Item Name: " + itemName + ", QTY sold: " + QTYSold + "\n");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return customerList;
    }
}
