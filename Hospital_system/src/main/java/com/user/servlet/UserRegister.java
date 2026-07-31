package com.user.servlet;

import java.io.IOException;

import com.dao.UserDao;
import com.db.DBConnect;
import com.entity.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/user_register")
public class UserRegister extends HttpServlet{

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	
		try {
			String fullname = req.getParameter("fullname");
			String email = req.getParameter("email");
			String password = req.getParameter("password");
			
			User u = new User(fullname,email,password);
			UserDao dao = new UserDao(DBConnect.getConn());
			
			HttpSession session = req.getSession();
			boolean f = dao.userRegister(u);
			if(f) {
				session.setAttribute("succMsg", "Registration Successfully");
				resp.sendRedirect("user_login.jsp");
				System.out.println("Data inserted Sucessfully");
			}
			else {
				session.setAttribute("errorMsg", "Try again");
				resp.sendRedirect("signup.jsp");
				System.out.println("something wrong on server");
			}
		
			
			
		} catch (Exception e) {
		e.printStackTrace();
		}
		
	}
	
	

}