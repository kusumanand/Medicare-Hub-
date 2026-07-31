package com.user.servlet;

import java.io.IOException;

import com.dao.AppointmentDao;
import com.dao.UserDao;
import com.db.DBConnect;
import com.entity.Appointment;
import com.entity.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/add_Appointment")
public class AppointmentServlet extends HttpServlet{

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		
		try {
			
			int userId = Integer.parseInt(req.getParameter("userid"));
			String fullname = req.getParameter("fullname");
			String gender= req.getParameter("gender");
			String age = req.getParameter("age");
			String appoint_date = req.getParameter("appoint_date");
			String email = req.getParameter("email");
			String phno = req.getParameter("phno");
			String diseases = req.getParameter("diseases");
			int doctor_id = Integer.parseInt(req.getParameter("doct"));
			String address = req.getParameter("address");
			String status = req.getParameter("status");
		
			
			
			Appointment ap = new Appointment(userId, fullname,gender,age,appoint_date,email,phno,diseases,doctor_id,address, "pending");
			AppointmentDao dao = new AppointmentDao (DBConnect.getConn());
			
			HttpSession session = req.getSession();
			boolean f = dao.addAppointment(ap);
			if(f) {
				session.setAttribute("succMsg", "Appointment Successfully");
				resp.sendRedirect("user_appointment.jsp");
				System.out.println("Data inserted Sucessfully");
			}
			else {
				session.setAttribute("errorMsg", "Try again");
				resp.sendRedirect("user_appointment.jsp");
				System.out.println("something wrong on server");
			}
			
			
			
			
		} catch (Exception e) {
		e.printStackTrace();
		}
	}
	
	

}
