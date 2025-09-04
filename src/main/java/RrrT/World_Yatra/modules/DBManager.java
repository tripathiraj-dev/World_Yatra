	package RrrT.World_Yatra.modules;
	import java.sql.*;
	
	public class DBManager {
		   private Connection con;
		   private Statement st;
		   private String db_url;
		   private String userid;
		   private String pass;
	
		   public DBManager() {
		      try {
		         this.db_url = "jdbc:mysql://localhost:3306/college_db";
		         this.userid = "root";
		         this.pass = "";
		         Class.forName("com.mysql.cj.jdbc.Driver");
		         this.con = DriverManager.getConnection(this.db_url, this.userid, this.pass);
		         this.st = null;
		         if (this.con != null) {
		            System.out.println("Database connection established Successfully.");
		         } else {
		            System.out.println("Unable to established DB Connection.");
		         }
		      } catch (Exception var2) {
		         System.out.println("Database connection Failed. Error: " + var2.getMessage());
		      }
	
		   }
	
	  public  boolean executeMyInsertUpdateOrDelete(String var1) {
		      boolean var2;
		      try {
		         this.st = this.con.createStatement();
		         int var3 = this.st.executeUpdate(var1);
		         var2 = var3 > 0;
		      } catch (Exception var4) {
		         var2 = false;
		         System.out.println("Command NotExecuted. Error: " + var4.getMessage());
		      }
	
		      return var2;
		   }
	
		   public  ResultSet executeMySelect(String var1) {
		      ResultSet var2 = null;
	
		      try {
		         this.st = this.con.createStatement();
		         var2 = this.st.executeQuery(var1);
		      } catch (Exception var4) {
		         System.out.println("Error in Executing Select Command: " + var4.getMessage());
		      }
	
		      return var2;
		   }
		}
