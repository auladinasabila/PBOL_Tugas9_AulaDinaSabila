<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    if(session.getAttribute("username") == null){
        response.sendRedirect("../login/login.jsp");
    }

    String no_identitas =
        request.getParameter("no_identitas");

    String nama =
        request.getParameter("nama");

    String alamat =
        request.getParameter("alamat");

    String jenis_kelamin =
        request.getParameter("jenis_kelamin");

    String no_hp =
        request.getParameter("no_hp");

    String email =
        request.getParameter("email");

    String tanggal_lahir =
        request.getParameter("tanggal_lahir");

    Connection conn = null;
    Statement st = null;

    try{

        Class.forName("com.mysql.cj.jdbc.Driver");

        conn = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/praktikum4",
            "root",
            ""
        );

        st = conn.createStatement();

        String query =
            "INSERT INTO pelanggan(" +
            "no_identitas," +
            "nama," +
            "alamat," +
            "jenis_kelamin," +
            "no_hp," +
            "email," +
            "tanggal_lahir," +
            "tanggal_daftar" +
            ") VALUES(" +
            "'"+no_identitas+"'," +
            "'"+nama+"'," +
            "'"+alamat+"'," +
            "'"+jenis_kelamin+"'," +
            "'"+no_hp+"'," +
            "'"+email+"'," +
            "'"+tanggal_lahir+"'," +
            "NOW()" +
            ")";

        st.executeUpdate(query);

        response.sendRedirect(
            "tampilDataPelanggan.jsp"
        );

    }catch(Exception e){

        out.println(
            "Gagal input data : " +
            e.getMessage()
        );

    }
%>