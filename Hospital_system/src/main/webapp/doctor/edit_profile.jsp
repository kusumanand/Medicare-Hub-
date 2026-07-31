<%@page import="com.entity.Specialist"%>
<%@page import="java.util.List"%>
<%@page import="com.db.DBConnect"%>
<%@page import="com.dao.SpecialistDao"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Edit Doctor Profile</title>
<style>
.paint-card {
	box-shadow: 0 0 10px 0 rgba(0, 0, 0, 0.3)
}
</style>
<%@include file="../Component/allcss.jsp"%>
</head>
<body>

	<c:if test="${empty doctObj}">
		<c:redirect url="../doctor_login.jsp"></c:redirect>
	</c:if>
	<%@include file="navbar.jsp"%>


	<div class="container p-5">

		<div class="row">

			<div class="col-md-4">
				<div class="card paint-card">
				<p class="fs-4 text-center">Change Password</p>
						<c:if test="${not empty succMsg }">
							<p class="text-center text-danger fs-5">${succMsg}</p>
							<c:remove var="succMsg" scope="session" />
						</c:if>

						<c:if test="${not empty errorMsg }">
							<p class="text-center text-danger fs-5">${errorMsg}</p>
							<c:remove var="errorMsg" scope="session" />
						</c:if>
				
					<div class="card-body">

						
						<form action="../doctChangePassword" method="post">
							<div class="mb-3">
								<label class="form-label">Enter New Password</label> <input
									type="text" class="form-control" name="newPassword" required>
							</div>
							<div class="mb-3">
								<label class="form-label">Enter Old Password</label> <input
									type="text" class="form-control" name="oldPassword" required>
							</div>


							<input type="hidden" value="${doctObj.id}" name="uid"}>
							<div>
								<button class="btn bg-success text-white col-md-12 mb-5 ">Change
									Password</button>
							</div>
						</form>
					</div>
				</div>
			</div>

			<div class="col-md-5 offset-md-2">
				<div class="card paint-card">
				<h3 class="text-center mt-2">Edit Doctor Profile</h3>
				<c:if test="${not empty succMsgd }">
							<p class="text-center text-danger fs-5">${succMsgd}</p>
							<c:remove var="succMsgd" scope="session" />
						</c:if>

						<c:if test="${not empty errorMsgd }">
							<p class="text-center text-danger fs-5">${errorMsgd}</p>
							<c:remove var="errorMsgd" scope="session" />
						</c:if>
				
					<div class="card-body">
						
						<form action="../doctorUpdateProfile" method="post">

							<div class="mb-3">
								<label class="form-label">Full Name</label> <input type="text"
									required name="fullname" class="form-control" value="${doctObj.fullName }">
							</div>


							<div class="mb-3">
								<label class="form-label">DOB</label> <input type="date"
									required name="dob" class="form-control" value="${doctObj.dob}" >
							</div>

							<div class="mb-3">
								<label class="form-label">Qualification</label> <input
									type="text" required name="qualification" class="form-control" value="${doctObj.qualification}">
							</div>

							<div class="mb-3">
								<label class="form-label">Specialist</label> <select required
									name="spec" class="form-control" value="${doctObj.specialist}">
									<option>${doctObj.specialist}</option>

									<%
									SpecialistDao dao = new SpecialistDao(DBConnect.getConn());
									List<Specialist> list = dao.getAllSpecialist();
									for (Specialist s : list) {
									%>
									<option><%=s.getSpecialistName()%></option>

									<%
									}
									%>

								</select>
							</div>

							<div class="mb-3">
								<label class="form-label">Email</label> <input type="text"
									required name="email" class="form-control" value="${doctObj.email}">
							</div>

							<div class="mb-3">
								<label class="form-label">Mobile No</label> <input type="text"
									required name="mobno" class="form-control"value="${doctObj.mobNo}">
							</div>


                      <input type="hidden" name="id" value="${doctObj.id}">

							<button type="submit" class="btn btn-primary">Update</button>
						</form>
					
					</div>
				</div>
			</div>

		</div>

	</div>


</body>
</html>