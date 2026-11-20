<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Best-Practice.aspx.cs" Inherits="Dashboard_Best_Practice" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
     <meta charset="UTF-8">
     <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Create Product</title>
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style type="text/css">
        body {
            background-color: #f5f7f9;
        }
        .card {
            border-radius: 12px;
        }
       .upload-box {
            border: 2px dashed #d3d3d3;
            border-radius: 10px;
            padding: 25px;
            text-align: center;
            cursor: pointer;
        }
        .upload-box:hover {
            background-color: #f8f9fa;
        }
        .section-title {
            font-weight: 600;
            margin-bottom: 15px;
        }
        
        .btn-save {
            background-color: #0d9488;
            color: white;
        }
    </style>
    <style >
        
     body {
        margin: 0;
        background: #f5f7f9;
        font-family: 'Segoe UI', sans-serif;
    }

    /* Sidebar */
    .sidebar {
        width: 250px;
        height: 100vh;
        background: #0f766e;
        color: white;
        position: fixed;
        padding: 20px 0;
    }

    .sidebar h4 {
        text-align: center;
        margin-bottom: 30px;
    }

    .sidebar a {
        display: block;
        color: #cbd5e1;
        padding: 10px 20px;
        text-decoration: none;
        font-size: 14px;
    }

    .sidebar a:hover,
    .sidebar a.active {
        background: #115e59;
        color: white;
        border-left: 4px solid #22c55e;
    }

    .sidebar .section-title {
        font-size: 12px;
        padding: 10px 20px;
        color: #94a3b8;
        text-transform: uppercase;
    }

    /* Main content */
    .main {
        margin-left: 250px;
        padding: 20px;
    }

    /* Topbar */
    .topbar {
        background: white;
        padding: 10px 20px;
        border-radius: 10px;
        margin-bottom: 20px;
    }

    .card {
        border-radius: 12px;
    }

    .upload-box {
        border: 2px dashed #d3d3d3;
        border-radius: 10px;
        padding: 25px;
        text-align: center;
    }

    .btn-save {
        background-color: #0d9488;
        color: white;
    }
    
    .arrow 
    {
        transition: 0.3s;
    }
    a[aria-expanded="true"] .arrow 
    {
        
        transform: rotate(180deg);
    }
</style>
</head>
<body>
<!-- Sidebar -->
<div class="sidebar">
    <h4>Sellzy</h4>

    <!-- Product Management -->
    <div class="section-title">Product Management</div>

    <a class="d-flex justify-content-between align-items-center" data-bs-toggle="collapse"
       data-bs-target="#productMenu" role="button" aria-expanded="true"> Manage Product <span class="arrow"></span>
    </a>

    <div class="collapse show" id="productMenu">
        <a href="#" class="ps-4">All Products</a>
        <a href="#" class="ps-4">Draft Products</a>
        <a href="#" class="ps-4">Stock Products</a>
        <a href="#" class="ps-4">Product Review</a>
    </div>

    <!-- Order -->
    <div class="section-title">Order Management</div>
    <a href="#">Orders</a>
    <a href="#">Transactions</a>

    <!-- User -->
    <div class="section-title">User Management</div>
    <a href="#">All Users</a>
    <a href="#">Sellers</a>

    <!-- Reports -->
    <div class="section-title">Reports</div>
    <a href="#">Sales Reports</a>

    <!-- Settings -->
    <div class="section-title">Settings</div>
    <a href="#">Logout</a>
</div>
<!-- Main Content -->
<div class="main">

    <!-- Topbar -->
    <div class="topbar d-flex justify-content-between align-items-center">
        <input type="text" class="form-control w-50" placeholder="Search...">
        <div>Admin</div>
    </div>

    <!-- Create Product -->
    <div class="card p-4">
        <h5 class="mb-3">Create Product</h5>
        <!-- Basic Info -->
        <div class="row g-3">
            <div class="col-md-6">
                <input class="form-control" placeholder="Product Name">
            </div>
            <div class="col-md-6">
                <input class="form-control" placeholder="Slug">
            </div>
        </div>
        <!-- Media -->
        <h6 class="mt-4">Media</h6>
        <div class="row g-3">
            <div class="col-md-4">
                <div class="upload-box">Upload Cover</div>
            </div>
            <div class="col-md-4">
                <div class="upload-box">Upload Product</div>
            </div>
            <div class="col-md-4">
                <div class="upload-box">Upload Video</div>
            </div>
        </div>
        <!-- Buttons -->
        <div class="text-end mt-4">
            <button class="btn btn-light">Cancel</button>
            <button class="btn btn-save">Save</button>
        </div>
    </div>
</div>
<script type="text/javascript" src="../NewStyles/jquery-3.5.1.min.js"></script>
<script type="text/javascript" src="../Styles/Scripts/bootstrap.bundle.min.js"></script>
</body>
</html>