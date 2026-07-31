<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
  <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
	     <%@page isELIgnored="false" %>     
  
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<style>
.paint-card {
	box-shadow: 0 0 10px 0 rgba(0, 0, 0, 0.3);
}
</style>
<%@include file="Component/allcss.jsp"%>
</head>
<body>
hello
<%@include file="Component/navbar.jsp"%>

	<div class="container p-5">

		<div class="row">

			<div class="col-md-4 offset-md-4">
				<div class="card paint-card">
					<div class="card-body">

						<p class="fs-4 text-center">User Registration</p>
						
						<c:if test="${not empty succMsg }">
						<p class="text-center text-success fs-3">${succMsg}</p>
						<c:remove var="succMsg" scope="session" />
						</c:if>
						
						<c:if test="${not empty errorMsg }">
						<p class="text-center text-danger fs-3">${errorMsg}</p>
						<c:remove var="errorMsg" scope="session"  />
						</c:if>
					
						<form action="user_register" method="post">
								<div class="mb-3">
								<label class="form-label">Full Name</label> <input
									type="text" class="form-control" name="fullname" required>
							</div>
							<div class="mb-3">
								<label class="form-label">Email Address</label> <input
									type="text" name="email" class="form-control" required>
							</div>
							<div class="mb-3">
								<label class="form-label">Password</label> <input
									type="password" name="password" class="form-control" required>
							</div>

							<div>
								<button type="submit"
									class="btn bg-success text-white col-md-12 mb-5 ">Register</button>
							</div>
						</form>
					</div>



				</div>


			</div>



		</div>




	</div>



	<%@include file="Component/footer.jsp"%>
</body>
</html>