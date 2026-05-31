<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    if(session.getAttribute("username") == null){
        response.sendRedirect("../login/login.jsp");
    }
%>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">

    <title>Form Data Pelanggan</title>

    <link rel="stylesheet"
          type="text/css"
          href="../asset/css/style.css">

</head>

<body>

<div class="container">

    <h2>Form Input Data Pelanggan</h2>

    <form action="prosesInputData.jsp" method="post">

        <label>No Identitas</label>
        <input
            type="text"
            name="no_identitas"
            required>

        <label>Nama</label>
        <input
            type="text"
            name="nama"
            required>

        <label>Alamat</label>
        <textarea
            name="alamat"
            required>
        </textarea>

        <label>Jenis Kelamin</label>

        <div class="radio-group">

            <input
                type="radio"
                name="jenis_kelamin"
                value="Laki-laki"
                required>

            Laki-laki

            <input
                type="radio"
                name="jenis_kelamin"
                value="Perempuan">

            Perempuan

        </div>

        <label>No HP</label>
        <input
            type="text"
            name="no_hp"
            required>

        <label>Email</label>
        <input
            type="email"
            name="email"
            required>

        <label>Tanggal Lahir</label>
        <input
            type="date"
            name="tanggal_lahir"
            required>

        <input type="submit" value="Simpan">

    </form>

    <br>

    <a href="tampilDataPelanggan.jsp"
       class="btn-kembali">

       Kembali

    </a>

</div>

</body>
</html>