<%@page import="com.entity.Doctor"%>
<%@page import="java.util.List"%>
<%@page import="com.db.DBConnect"%>
<%@page import="com.dao.DoctorDao"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
	<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>User Appointment</title>
<%@include file="Component/allcss.jsp"%>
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

			<div class="col-md-6 p-5">
				<img alt="" height="500" width="500" src="images/d3.jpg">
			</div>


			<div class="col-md-6">
				<div class="card paint-card">
					<div class="card-body">

						<p class="text-center fs-3">User Appointment</p>

						<c:if test="${not empty succMsg }">
							<p class="text-center text-danger fs-5">${succMsg}</p>
							<c:remove var="succMsg" scope="session" />
						</c:if>

						<c:if test="${not empty errorMsg }">
							<p class="text-center text-danger fs-5">${errorMsg}</p>
							<c:remove var="errorMsg" scope="session" />
						</c:if>

						<form class="row g-3" action="add_Appointment" method="post">
							<input type="hidden" name="userid" value="${userObj.id}">


							<div class="col-md-6">
								<label class="form-label">Full Name</label> <input type="text"
									class="form-control" name="fullname" required>
							</div>

							<div class="col-md-6">
								<label>Gender</label> <select class="form-control" name="gender" required>
									<option value="male">Male</option>
									<option value="female">Female</option>
								</select>
							</div>


							<div class="col-md-6">
								<label class="form-label">Age</label> <input type="number"
									class="form-control" name="age" required>
							</div>


							<div class="col-md-6">
								<label class="form-label">Appointment Date</label> <input
									type="date" class="form-control" name="appoint_date" required>
							</div>

							<div class="col-md-6">
								<label class="form-label">Email Address</label> <input
									type="email" class="form-control" name="email" required>
							</div>

							<div class="col-md-6">
								<label class="form-label">Phone Number</label> <input
									type="number" maxlength="10" class="form-control" name="phno"
									required>
							</div>


							<div class="col-md-6">
								<label class="form-label">Diseases</label> <input type="text"
									class="form-control" name="diseases" required>
							</div>


							<div class="col-md-6">
								<label class="form-label">Doctor</label> <select
									class="form-control" name="doct" required>
									<option value=" ">--select--</option>
									
									<%
									DoctorDao dao = new DoctorDao(DBConnect.getConn());
									List<Doctor> list = dao.getAllDoctor();
									for (Doctor d : list){
										%>
										<option value="<%=d.getId()%>"><%=d.getFullName() %>(<%=d.getSpecialist() %>)</option>
										<%
									}
							%>
			
								</select>
							</div>


							<div class="col-md-12">
								<label>Address</label>
								<textarea required name="address" class="form-control" rows="3"
									cols=""></textarea>

							</div>


							<c:if test="${empty userObj }">
								<a href="user_login.jsp"
									class="col-md-6 offset-md-3 btn btn-success">Submit</a>
							</c:if>

							<c:if test="${not empty userObj }">
								<button class="btn bg-success  col-md-6 offset-md-3 ">Submit</button>
							</c:if>





						</form>


					</div>
				</div>


			</div>


		</div>


	</div>




</body>
</html>