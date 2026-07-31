
<%@page import = "com.db.DBConnect" %>
<%@page import="java.sql.Connection" %>

<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>index page</title>
<%@include file="Component/allcss.jsp"%>
<style>
.paint-card{
box-shadow : 0 0  10px 0 rgba(0,0,0,0.3)
}
</style>
</head>
<body>
	<h1>Hello World</h1>
	
	<% Connection conn = DBConnect.getConn();
    System.out.print("connection established successfully");
    out.print("connection established successfully" + conn);
	
	%>
	<%@include file="Component/navbar.jsp"%>

	<div id="carouselExampleIndicators" class="carousel slide"
		data-bs-ride="carousel">
		<div class="carousel-indicators">
			<button type="button" data-bs-target="#carouselExampleIndicators"
				data-bs-slide-to="0" class="active" aria-current="true"
				aria-label="Slide 1"></button>
			<button type="button" data-bs-target="#carouselExampleIndicators"
				data-bs-slide-to="1" aria-label="Slide 2"></button>
			<button type="button" data-bs-target="#carouselExampleIndicators"
				data-bs-slide-to="2" aria-label="Slide 3"></button>
		</div>
		<div class="carousel-inner">
			<div class="carousel-item active">
				<img src="images/h3.jpeg" class="d-block w-100" height="400px"
					alt="...">
			</div>
			<div class="carousel-item">
				<img src="images/h2.jpeg" class="d-block w-100" height="400px"
					alt="...">
			</div>
			<div class="carousel-item">
				<img src="images/h1.jpeg" class="d-block w-100" height="400px"
					alt="...">
			</div>
		</div>
		<button class="carousel-control-prev" type="button"
			data-bs-target="#carouselExampleIndicators" data-bs-slide="prev">
			<span class="carousel-control-prev-icon" aria-hidden="true"></span> <span
				class="visually-hidden">Previous</span>
		</button>
		<button class="carousel-control-next" type="button"
			data-bs-target="#carouselExampleIndicators" data-bs-slide="next">
			<span class="carousel-control-next-icon" aria-hidden="true"></span> <span
				class="visually-hidden">Next</span>
		</button>
	</div>


	<!-- card start -->

	<div class="container p-3">
		<p class="text-center fs-2">Key Features Of Our Hospital</p>

		<div class="row">

			<div class="col-md-8 p-5">
		<div class="row">
		
				<div class="col-md-6 mt-2">
					<div class="card paint-card">
						<div class="card-body">
							<p class="fs-5">100% Safety</p>
							<p>Sterilization, protocols, monitoring, compliance,
								training, regulations, and inspection ensure 100% safety in a
								hospital.</p>
						</div>
					</div>
				</div>


				<div class="col-md-6 mt-2">
					<div class="card paint-card">
						<div class="card-body">
							<p class="fs-5">Clean Environment</p>
							<p>Sterile, hygienic, sanitized, clutter-free, orderly,
								disinfected, maintained, organized, safe, and clean.</p>
						</div>
					</div>
				</div>

				<br>
				<div class="col-md-6 mt-2">
					<div class="card paint-card">
						<div class="card-body">
							<p class="fs-5">Friendly Doctors</p>
							<p>Caring, compassionate, approachable, supportive,
								attentive, reassuring, patient, and kind.</p>
						</div>
					</div>
				</div>

				<div class="col-md-6 mt-2">
					<div class="card paint-card">
						<div class="card-body">
							<p class="fs-5">Medical Research</p>
							<p>Clinical - Relating to the direct treatment and care of
								patients.Clinical - Relating to the care of
								patients.</p>
						</div>
					</div>
				</div>
			</div>
</div>
			<div class="col-md-4 p-5">
	<img src="images/d1.jpg" height="400px" width="300px">
	</div>

		</div>
	</div>
	
	<!-- card end -->
<!-- doctor card start
 -->
 
 <div class="container p-2">
 
 <p class="text-center fs-2">Our Team</p>
 <div class="row">

			<div class="col-md-3">

				<div class="card paint-card">

					<div class="card-body">
						<img src="images/d1.jpg" width="250" height="250px">
						<p class="fw-bold fs-5">Dr Ashutosh Gupta</p>
						<p class="fs-7">(Chief Doctor)</p>

					</div>


				</div>
			</div>
			<div class="col-md-3">

				<div class="card paint-card">

					<div class="card-body">
						<img src="images/d2.jpg" width="250" height="250px">
						<p class="fw-bold fs-5">Dr Ashutosh Gupta</p>
						<p class="fs-7">(Chief Doctor)</p>

					</div>


				</div>
			</div>
			<div class="col-md-3">

				<div class="card paint-card">

					<div class="card-body">
						<img src="images/d3.jpg" width="250" height="250px">
						<p class="fw-bold fs-5">Dr Ashutosh Gupta</p>
						<p class="fs-7">(Chief Doctor)</p>

					</div>


				</div>
			</div>
			<div class="col-md-3">

				<div class="card paint-card">

					<div class="card-body">
						<img src="images/d4.jpg" width="250" height="250px">
						<p class="fw-bold fs-5">Dr Ashutosh Gupta</p>
						<p class="fs-7">(Chief Doctor)</p>

					</div>


				</div>
			</div>
		</div>
 
 </div>
 
 
 <!-- doctor card end
 -->
 	<%@include file="Component/footer.jsp"%>
</body>
</html>