<%@ page language="java"
         contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"
         isELIgnored="false"%>

<%@ taglib prefix="c"
           uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>

<head>

    <meta charset="UTF-8">

    <title>Product Management System</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <style>

        body{
            background:
                    linear-gradient(rgba(0,0,0,0.8),
                    rgba(0,0,0,0.9)),
                    url('https://images.unsplash.com/photo-1518770660439-4636190af475');

            background-size: cover;
            background-attachment: fixed;
            font-family: Arial, sans-serif;
            color: white;
        }

        .main-container{
            margin-top: 50px;
        }

        .glass-card{
            background: rgba(255,255,255,0.1);
            backdrop-filter: blur(10px);
            border-radius: 15px;
            padding: 20px;
            box-shadow: 0px 0px 20px rgba(0,0,0,0.4);
        }

        .table{
            color: white;
        }

        .table thead{
            background-color: rgba(255,255,255,0.2);
        }

        .table tbody tr:hover{
            background-color: rgba(255,255,255,0.1);
        }

        .heading{
            font-weight: bold;
            letter-spacing: 1px;
        }

        .btn-custom{
            border-radius: 25px;
        }

    </style>

</head>

<body>

<div class="container main-container">

    <div class="glass-card">

        <!-- Heading -->
        <div class="d-flex justify-content-between align-items-center mb-4">

            <div>

                <h1 class="heading">
                    <i class="bi bi-cpu-fill"></i>
                    Product Management System
                </h1>

                <p class="text-light">
                    Manage all technology products easily
                </p>

            </div>

            <!-- Add Product Button -->
            <a href="add-product"
               class="btn btn-success btn-lg btn-custom">

                <i class="bi bi-plus-circle"></i>
                Add Product

            </a>

        </div>

        <!-- Product Table -->
        <table class="table table-bordered table-hover text-center align-middle">

            <thead>

            <tr>

                <th>ID</th>
                <th>Product Name</th>
                <th>Description</th>
                <th>Price</th>
                <th>Action</th>

            </tr>

            </thead>

            <tbody>

            <!-- Dynamic Data -->
            <c:forEach items="${products}" var="p">

                <tr>

                    <td>TECHID${p.id}</td>

                    <td>
                        <strong>${p.name}</strong>
                    </td>

                    <td>${p.descrip}</td>

                    <td>
                        ₹ ${p.price}
                    </td>

                    <td>

                        <!-- Update Button -->
                        <a href="update/${p.id}"
                           class="btn btn-warning btn-sm">

                            <i class="bi bi-pencil-square"></i>
                            Update

                        </a>

                        <!-- Delete Button -->
                        <a href="delete/${p.id}"
                           class="btn btn-danger btn-sm">

                            <i class="bi bi-trash-fill"></i>
                            Delete

                        </a>

                    </td>

                </tr>

            </c:forEach>

            </tbody>

        </table>

    </div>

</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
</script>

</body>

</html>