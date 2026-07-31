<%@page import="com.entity.Appointment"%>
<%@page import="com.db.DBConnect"%>
<%@page import="com.dao.AppointmentDao"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<%@include file="../Component/allcss.jsp"%>
<style type="text/css">
.paint-card {
	box-shadow: 0 0 10px 0 rgba(0, 0, 0, 0.3);
}

.backImg {
	background: Linear-gradient(rgba(0, 0, 0, .4), rgba(0, 0, 0, .4)),
		url("images/h1.jpg");
	height: 30vh;
	width: 220vh;
	background-size: cover;
	background-repeat: no-repeat;
}
</style>

</head>
<body>
	<c:if test="${empty doctObj}">
		<c:redirect url="../doctor_login.jsp"></c:redirect>
	</c:if>

	<%@include file="../Component/navbar.jsp"%>

	<div class="container-fluid backImg p-5">

		<p class="text-center fs-2 text-white"></p>
	</div>

	<div class="container p-3"></div>

	<div class="row">
		<div class="col-md-6 offset-md-3">
			<div class="card paint-card">
				<div class="card-body">

					<p class="text-center fs-3">Patient Comment</p>
					
					
					<%int id = Integer.parseInt(request.getParameter("id"));
					AppointmentDao dao = new AppointmentDao(DBConnect.getConn());
					
				Appointment ap = 	dao.getAllAppointmentById(id);
					
					
					
					%>

					<form class="row" action="../updateStatus" method="post">
						


						<div class="col-md-6">
							<label class="form-label">Patient Name</label> <input type="text"
								class="form-control" readonly value="<%=ap.getFullName() %>" >
						</div>
						
						<div class="col-md-6">
							<label class="form-label">Age</label> <input type="text"
								class="form-control" readonly  value="<%=ap.getAge()  %>" >
						</div>
						
						<div class="col-md-6">
							<label class="form-label">Mobile Number</label> <input type="text"
								class="form-control" readonly value="<%=ap.getPhNo()  %>"  >
						</div>
						
						<div class="col-md-6">
							<label class="form-label">Diseases</label> <input type="text"
								class="form-control" readonly value="<%=ap.getDiseases() %>"  >
						</div>
						
						
						<div class="col-md-12">
							<label class="form-labe">Comment</label>
							<textarea required name="comm" class="form-control" rows="3" cols=""></textarea>
						</div>
						
						<input type="hidden" name="id" value="<%=ap.getId() %>" >
						
						<input type="hidden" name="did" value="<%=ap.getDoctorId() %>" >
						
						<button class="mt-3 btn btn-primary col-md-6 offset-md-3">submit</button>
						
					</form>
				</div>
			</div>
		</div>
	</div>


</body>
</html>