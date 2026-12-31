<%@ Page Language="VB" AutoEventWireup="false" CodeFile="login.aspx.vb" Inherits="login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8"/>
    <meta http-equiv="X-UA-Compatible" content="IE=edge"/>
    <title>Login Page</title>
    <meta name="description" content=""/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <meta name="robots" content="all,follow"/>
    <!-- Bootstrap CSS-->
    <link rel="stylesheet" href="vendor/bootstrap/css/bootstrap.min.css"/>
    <!-- Font Awesome CSS-->
    <link rel="stylesheet" href="vendor/font-awesome/css/font-awesome.min.css"/>
    <!-- Fontastic Custom icon font-->
    <link rel="stylesheet" href="css/fontastic.css"/>
    <!-- Google fonts - Poppins -->
    <link rel="stylesheet" href="fonts/txt1.css"/>
    <!-- theme stylesheet-->
    <link rel="stylesheet" href="css/style.default.css"/>
    <!-- Custom stylesheet - for your changes-->
    <link rel="stylesheet" href="css/custom.css"/>
    <!-- Favicon-->
    <link rel="shortcut icon" href="img/logo2.png"/>
</head>
<body>

    <div class="page login-page">
      <div class="container d-flex align-items-center">
        <div class="form-holder has-shadow">
          <div class="row">

            <!-- Logo & Information Panel-->
            <div class="col-lg-6">
              <div class="info d-flex align-items-center">
                <div class="content">
                  <div class="logo">
                    <h1>Dashboard</h1>
                  </div>
                  <p>Fill All The Details To Sign-in As Admin</p>
                </div>
              </div>
            </div>

            <!-- Form Panel-->
            <div class="col-lg-6 bg-white">
              <div class="form d-flex align-items-center">
                <div class="content">
                  <form id="loginform" runat="server" method="post">
                    <div class="form-group">
                      <input id="uname" type="text" name="loginUsername" required="" class="input-material" runat="server"/>
                      <label for="loginusername" class="label-material">Admin User Name</label>
                    </div>
                    <div class="form-group">
                      <input id="upass" type="password" name="loginPassword" required="" class="input-material" runat="server"/>
                      <label for="login-password" class="label-material">Password</label>
                    </div>
                      
                      <asp:Button id="login"  class="btn btn-primary" Text="Login" runat="server"/><br />

                      <asp:Label ID="lblmsg" runat="server" Text=""></asp:Label>

                    <!-- This should be submit button but I replaced it with <a> for demo purposes-->
                  </form>
                    <%--<a href="#" class="forgot-pass">Forgot Password?</a><br><small>Do not have an account? </small><a href="register.html" class="signup">Signup</a>--%>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
      <div class="copyrights text-center">
        <p>Design by <a href="#" class="external">Jaiditya & Savan</a></p>
      </div>
    </div>
    <!-- Javascript files-->
    <script src="js/custom.js"></script>
    <script src="vendor/popper.js/umd/popper.min.js"> </script>
    <script src="vendor/bootstrap/js/bootstrap.min.js"></script>
    <script src="vendor/jquery.cookie/jquery.cookie.js"> </script>
    <script src="vendor/chart.js/Chart.min.js"></script>
    <script src="vendor/jquery-validation/jquery.validate.min.js"></script>
    <!-- Main File-->
    <script src="js/front.js"></script>


</body>
</html>
