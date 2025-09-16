<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- <c:import url="/includes/header.html" /> --%>
<%@ include file="/includes/header.html" %>

<div class="form-card">
	<h1>Thanks for joining our email list!!!</h1>
	
	<p class="lead">Here is the information that you entered:</p>
		
	<div class="form-grid">
		<label>Email:</label>
		<span>${user.email}</span>
		<label>First Name:</label>
		<span>${user.firstName}</span>
		<label>Last Name:</label>
		<span>${user.lastName}</span>
	</div>
	
	<p>To enter another email address, click on the Back 
		button in your browser or the Return button shown 
		below.</p>
			
	<div class="actions">
		<form action="emailList" method="get"> 
		<!-- 	Vì chỉ chuyển về Form ban đầu nên dùng get thì vì post -->
		    <input type="hidden" name="action" value="join">
		    <input type="submit" value="Return Initial Form">
		</form>
		<!-- Lý do khi ấn Return nhưng dữ liệu nhập trước đó không còn giữ là do reset request (muốn giữ phải dùng thêm session -->
	</div>
	
</div>

<%-- <c:import url="/includes/footer.jsp" /> --%>
<%@ include file="/includes/footer.jsp" %>
