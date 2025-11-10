<%@ page import="java.util.*, com.healthCare.DAO.PatientDAO, com.healthCare.DTO.Patient;" %>
<%
    PatientDAO dao = new PatientDAO();
    List<Patient> list = dao.getAllPatients();
%>
<table border="1">
<tr><th>ID</th><th>Name</th><th>Age</th><th>Gender</th><th>Disease</th><th>Actions</th></tr>
<% for (Patient p : list) { %>
<tr>
  <td><%=p.getId()%></td>
  <td><%=p.getName()%></td>
  <td><%=p.getAge()%></td>
  <td><%=p.getGender()%></td>
  <td><%=p.getDisease()%></td>
  <td>
    <a href="EditPatientServlet?id=<%=p.getId()%>">Edit</a> |
    <a href="DeletePatientServlet?id=<%=p.getId()%>">Delete</a>
  </td>
</tr>
<% } %>
</table>
<a href="addPatient.jsp">Add New</a>
