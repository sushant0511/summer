

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import om.jva.db.DbConnect;

import java.io.IOException;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;

/**
 * Servlet implementation class Admin
 */
@WebServlet("/Admin")
public class Admin extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Admin() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		

String name=request.getParameter("name");
String pass=request.getParameter("pwd");


try
{

Connection connection=DbConnect.getConnection();

Statement statement=connection.createStatement();
ResultSet set=statement.executeQuery("select * from admin");
String x=name;
int flag=99;
while(set.next())
{
	if(name.equals(set.getString(2)) && pass.equals(set.getString(3)))
	{
				
		flag=100;
		break;
	}
	
}


if(flag==100)
{
	response.sendRedirect("record.jsp");
}
else
{
	response.sendRedirect("admin.html");
}


		
	}
catch (Exception e) {
	System.out.println(e);
}

	}
	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
