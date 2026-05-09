<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Update Product</title>

    <!-- Bootstrap CSS -->
    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet">

</head>

<body class="bg-light">

<div class="container mt-5">

    <div class="row justify-content-center">

        <div class="col-md-6">

            <div class="card shadow-lg border-0 rounded-4">

                <div class="card-body p-4">

                    <h2 class="text-center mb-4 text-primary">
                        Update Product
                    </h2>

                    <form action="${pageContext.request.contextPath}/update_product"
                          method="post">

                        <!-- Hidden ID -->
                        <input type="hidden"
                               name="id"
                               value="${product.id}"/>

                        <!-- Product Name -->
                        <div class="mb-3">
                            <label class="form-label fw-bold">
                                Product Name
                            </label>

                            <input type="text"
                                   name="name"
                                   value="${product.name}"
                                   class="form-control"
                                   placeholder="Enter product name"
                                   required>
                        </div>

                        <!-- Description -->
                        <div class="mb-3">

                            <label class="form-label fw-bold">
                                Description
                            </label>

                            <textarea name="descrip"
                                      class="form-control"
                                      rows="4"
                                      placeholder="Enter description"
                                      required>${product.descrip}</textarea>

                        </div>

                        <!-- Price -->
                        <div class="mb-3">

                            <label class="form-label fw-bold">
                                Price
                            </label>

                            <input type="number"
                                   name="price"
                                   value="${product.price}"
                                   class="form-control"
                                   placeholder="Enter price"
                                   required>

                        </div>

                        <!-- Buttons -->
                        <div class="d-flex justify-content-between">

                            <a href="${pageContext.request.contextPath}/"
                               class="btn btn-secondary">
                                Back
                            </a>

                            <button type="submit"
                                    class="btn btn-primary">
                                Update Product
                            </button>

                        </div>

                    </form>

                </div>

            </div>

        </div>

    </div>

</div>

<!-- Bootstrap JS -->
<script
src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
</script>

</body>
</html>