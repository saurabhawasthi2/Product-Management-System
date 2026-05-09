<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>

    <title>Add Product</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

</head>

<body class="bg-light">

<div class="container mt-5">

    <div class="row justify-content-center">

        <div class="col-md-6">

            <div class="card shadow-lg">

                <div class="card-header bg-primary text-white text-center">

                    <h3>Add Product</h3>

                </div>

                <div class="card-body">

                    <form action="save-product" method="post">

                        <!-- Product Name -->
                        <div class="mb-3">

                            <label class="form-label">
                                Product Name
                            </label>

                            <input type="text"
                                   name="name"
                                   class="form-control"
                                   placeholder="Enter Product Name"
                                   required>

                        </div>

                        <!-- Description -->
                        <div class="mb-3">

                            <label class="form-label">
                                Product Description
                            </label>

                            <textarea name="descrip"
                                      class="form-control"
                                      rows="4"
                                      placeholder="Enter Product Description"
                                      required></textarea>

                        </div>

                        <!-- Price -->
                        <div class="mb-3">

                            <label class="form-label">
                                Product Price
                            </label>

                            <input type="number"
                                   name="price"
                                   class="form-control"
                                   placeholder="Enter Product Price"
                                   required>

                        </div>

                        <!-- Buttons -->
                        <div class="d-grid">

                            <button type="submit"
                                    class="btn btn-success">

                                Add Product

                            </button>

                        </div>

                    </form>

                </div>

            </div>

        </div>

    </div>

</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
</script>

</body>
</html>