package j59f66;

import java.sql.*;

public class DbMethods {
    final static String url = "jdbc:sqlite:c:/j59f66_sqlite3/autodb";

    public static void Register() {
        try {
            Class.forName("org.sqlite.JDBC");
        } catch (ClassNotFoundException e) {
            System.out.println("Class not found exception: " + e.getMessage());
        }
    }


    public static Connection Connect(){
        Connection conn = null;
        try{
            conn = DriverManager.getConnection(DbMethods.url);
        } catch (SQLException e){
            System.out.println(e.getMessage());
        }
        return conn;
    }

    public static void DisConnect(Connection conn) {
        if (conn != null){
            try{
                conn.close();
            }
            catch (SQLException e) {
                System.out.println(e.getMessage());
            }
        }
    }

    public static void CommandExec(String command) {
        Connection conn = Connect();
        try{
            Statement s = conn.createStatement();
            s.execute(command);
        }
        catch (SQLException e){
            System.out.println("Command: " + command);
            System.out.println(e.getMessage());
        }
        DisConnect((conn));
    }

    public static void ReadAllData() {
        String rendszam = "";
        String tipus = "";
        String szin = "";
        String tulaj = "";
        int kor = 0;
        int ar = 0;
        String sqlp = "Select Rendszam, Tipus, Szin, Tulaj, Kor, Ar FROM Auto";
        Connection conn = Connect();

        System.out.println("Auto Tábla \n");

        try {
            Statement statement = conn.createStatement();
            ResultSet resultSet = statement.executeQuery(sqlp);

            while(resultSet.next()) {
                rendszam = resultSet.getString("Rendszam");
                tipus = resultSet.getString("Tipus");
                szin = resultSet.getString("Szin");
                tulaj = resultSet.getString("Tulaj");
                kor = resultSet.getInt("Kor");
                ar = resultSet.getInt("Ar");

                System.out.println(
                        rendszam + "\t" +
                                tipus + "\t" +
                                szin  + "\t" +
                                kor  + "\t" +
                                ar  + "\t" +
                                tulaj
                );

            }
            resultSet.close();


        } catch (SQLException e) {
            System.out.println(e.getMessage());
        }
        DisConnect(conn);
    }
}