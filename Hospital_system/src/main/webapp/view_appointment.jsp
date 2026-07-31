<%@page import="com.entity.User"%>
<%@page import="com.dao.DoctorDao"%>
<%@page import="com.entity.Doctor"%>
<%@page import="com.entity.Appointment"%>
<%@page import="java.util.List"%>
<%@page import="com.db.DBConnect"%>
<%@page import="com.dao.AppointmentDao"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<style type="text/css">
.paint-card {
	box-shadow: 0 0 10px 0 rgba(0, 0, 0, 0.3);
}

.backImg {
	background: Linear-gradient(rgba(0, 0, 0, .4), rgba(0, 0, 0, .4)),
		url("images/h1.jpg");
	height: 20vh;
	width: 20vh;
	background-size: cover;
	background-repeat: no-repeat;
}
</style>
<%@include file="Component/allcss.jsp"%>

</head>
<body>
	<%@include file="Component/navbar.jsp"%>
	<div class="container-fluid backImg p-5">

		<p class="text-center fs-2 text-white"></p>
	</div>


	<div class="container p-3">

		<div class="row">

			<div class="col-md-9">
				<div class="card paint-card">
					<div class="card-body">

						<p class="fs-2 bold text-center text-success">AppointmentList</p>

						<table class="table">
							<thead>
								<tr>
									<th scope="col">Full Name</th>
									<th scope="col">Gender</th>
									<th scope="col">Age</th>
									<th scope="col">Appointment Date</th>
									<th scope="col">Diseases</th>
									<th scope="col">Doctor Name</th>
									<th scope="col">Status</th>
								</tr>
							</thead>
							<tbody>
								<%
								User user= (User)session.getAttribute("userObj");
								
								AppointmentDao dao1 = new AppointmentDao(DBConnect.getConn());
								DoctorDao dao2 = new DoctorDao(DBConnect.getConn());
								List<Appointment> list1 = 	dao1.getAllAppointment(user.getId());
							
								
								for (Appointment ap : list1) {
									
									Doctor d =dao2.getDoctorById(ap.getDoctorId());
								%>
								<tr>
									<td><%=ap.getFullName() %></td>
									<td><%=ap.getGender() %></td>
									<td><%=ap.getAge()%></td>
									<td><%=ap.getAppoinDate()%></td>
									<td><%=ap.getDiseases()  %></td>
									<td><%=d.getFullName()  %></td>
									<td>
									
									<%
									if("pending".equals(ap.getStatus())){%>
										<a href="#" class="btn btn-sm btn-warning">Pending</a>
									<%}
									else
									{%>
										<%=ap.getStatus() %>
										
									<%}
									%>
									
									</td>
								
								</tr>
								<%
								}
								%>


							</tbody>


						</table>
					</div>
				</div>
			</div>

		
			 <div class="col-md-3 p-3">
				<img alt="" height="500" width="500" src="images/d3.jpg">
			</div>



		</div>
	</div>
</body>
</html>