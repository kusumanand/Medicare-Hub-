<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
	<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<%@include file="Component/allcss.jsp"%>
<style>
.paint-card{
box-shadow : 0 0  10px 0 rgba(0,0,0,0.3)
}
</style>
</head>
<body>
	<%@include file="Component/navbar.jsp"%>
	<div class="container p-5">

		<div class="row">

			<div class="col-md-4 offset-md-4">
				<div class="card paint-card">
					<div class="card-body">

						<p class="fs-4 text-center">Change Password</p>
						<c:if test="${not empty succMsg }">
							<p class="text-center text-danger fs-5">${succMsg}</p>
							<c:remove var="succMsg" scope="session" />
						</c:if>

						<c:if test="${not empty errorMsg }">
							<p class="text-center text-danger fs-5">${errorMsg}</p>
							<c:remove var="errorMsg" scope="session" />
						</c:if>

						<form action="userChangePassword" method="post">
							<div class="mb-3">
								<label class="form-label">Enter New Password</label> <input
									type="text" class="form-control" name="newPassword" required>
							</div>
							<div class="mb-3">
								<label class="form-label">Enter Old Password</label> <input
									type="text" class="form-control" name="oldPassword" required>
							</div>


						<input type="hidden" value="${userObj.id}" name="uid" }>
							<div>
								<button class="btn bg-success text-white col-md-12 mb-5 ">Change Password</button>
							</div>
						</form>
					</div>
				</div>
			</div>
		</div>

	</div>


</body>
</html>