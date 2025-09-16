package murach.controller;

import java.io.*;
import java.util.Calendar;
import java.util.GregorianCalendar;

import javax.servlet.*;
import javax.servlet.http.*;

import murach.model.User_Ex6_1;

public class EmailListServlet_Ex6_1 extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {
    	
    	request.setCharacterEncoding("UTF-8");
		response.setContentType("text/html; charset=UTF-8");
		
        String url = "/index.jsp";
        
        // get current action
        String action = request.getParameter("action");
        if (action == null) {
            action = "join";  // default action
        }

        // perform action and set URL to appropriate page
        if (action.equals("join")) {
            url = "/index.jsp";    // the "join" page
        } 
        else if (action.equals("add")) {
            // get parameters from the request
            String firstName = request.getParameter("firstName");
            String lastName = request.getParameter("lastName");
            String email = request.getParameter("email");

            // store data in User object
            User_Ex6_1 user = new User_Ex6_1(firstName, lastName, email);

            // validate the parameters
            String message;
            if (firstName == null || lastName == null || email == null ||
                firstName.isEmpty() || lastName.isEmpty() || email.isEmpty()) {
                message = "Please fill out all three text boxes.";
                url = "/index.jsp";
            } 
            else {
                message = null;
                url = "/thanks.jsp";

                GregorianCalendar currentDate = new GregorianCalendar();
                int currentYear = currentDate.get(Calendar.YEAR);
                request.setAttribute("currentYear", currentYear);
            }
            // store data in User object
            request.setAttribute("user", user);
            request.setAttribute("message", message);
            // Gắn user và message vào request scope để JSP đọc bằng EL (${user.email}, ${message}).
        }
        
        getServletContext().getRequestDispatcher(url).forward(request, response); // Forward sang index.jsp hoặc thanks.jsp.
    }
    
    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }    
}