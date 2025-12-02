<%@ page import="com.nacimiento.seguridad.Bitacora" %>

<%
int idUser = (session.getAttribute("id_usuario") != null)
              ? (Integer)session.getAttribute("id_usuario")
              : 0;

Bitacora.registrar(idUser, "Cerró sesión");

session.invalidate();
response.sendRedirect("index.jsp");
%>
