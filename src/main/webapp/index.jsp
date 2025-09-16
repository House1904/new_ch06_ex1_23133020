<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%-- <c:import url="/includes/header.html" /> --%>
<%@ include file="/includes/header.html" %>
<!-- Dùng cả 2 cách để hiểu rõ hơn về compile-time include vs runtime include. -->

<div class="form-card">
	<h1>📬 Join our email list</h1>
	<p class="lead">To join our email list, enter your name and
	   email address below.</p>
	
	<c:if test="${message != null}">
	    <p><i>${message}</i></p>
	</c:if>
	
	<form action="emailList" method="post">
	<input type="hidden" name="action" value="add">  
	
	<div class="form-grid">   
	    <label for="email">Email:</label>
	    <input id="email" type="email" name="email" value="${user.email}">
	    <label for="firstName">First Name:</label>
	    <input id="firstName" type="text" name="firstName" value="${user.firstName}">
	    <label for="lastName">Last Name:</label>
	    <input id="lastName" type="text" name="lastName" value="${user.lastName}">  
	    
	    <div class="actions">
		    <input type="submit" value="Join Now">
		</div>
	</div>
	</form>
</div>

<%-- <c:import url="/includes/footer.jsp" /> --%>
<%@ include file="/includes/footer.jsp" %>
