<%@ page import="com.greenslot.bean.UserBean, com.greenslot.dao.UserDAO" %>
<%
    // Get form parameters
    String email = request.getParameter("email");
    String password = request.getParameter("password");

    UserDAO dao = new UserDAO();
    UserBean user = dao.login(email, password);  // check DB

    if (user != null) {
        // ✅ Set session attributes
        session.setAttribute("user_id", user.getUsersId());   // user id (Integer)
        session.setAttribute("uname", user.getName());        // user name
        session.setAttribute("utype", user.getRole());        // user role

        // ✅ Role based navigation
        if ("Admin".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect("admin_dashboard.jsp");

        } else if ("Owner".equalsIgnoreCase(user.getRole())) {
            session.setAttribute("owner_id", user.getUsersId());  // store owner id
            response.sendRedirect("owner_dashboard.jsp");

        } else if ("Customer".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect("customer_dashboard.jsp");

        } else {
            out.println("<p style='color:red'>Unknown role: " + user.getRole() + "</p>");
        }
    } else {
        out.println("<p style='color:red'>Invalid Email or Password</p>");
        out.println("<a href='login.jsp'>Back to Login</a>");
    }
%>
