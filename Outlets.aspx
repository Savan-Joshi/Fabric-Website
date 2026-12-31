<%@ Page Title="" Language="VB" MasterPageFile="~/MasterPageUser.master" AutoEventWireup="false" CodeFile="Outlets.aspx.vb" Inherits="Outlets" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <%-- Banner Section --%>
    <section class="flexslider">
      <ul class="slides">
        <li style="background-image: url(img/slider_1.jpg)" class="overlay">
          <div class="container">
            <div class="row">
              <div class="col-md-8 col-md-offset-2">
                <div class="probootstrap-slider-text text-center">
                  <h1 class="probootstrap-heading">Visit Our Exclusive Outlets</h1>
                </div>
              </div>
            </div>
          </div>
        </li>
        
      </ul>
    </section>

    <%-- Outlets Section --%>

        <section class="probootstrap-section probootstrap-bg-white">
      <div class="container">
        <div class="row">
          <div class="col-md-6 col-md-offset-3 text-center section-heading probootstrap-animate" data-animate-effect="fadeIn">
            <h2>Our Exclusive Outlets</h2>
          </div>
        </div>
        <!-- END row -->
         <div class="container">
        <div class="row">
          <div class="col-md-12">
            <asp:Repeater ID="Repeater1" runat="server" DataSourceID="SqlDataSource1">
                <ItemTemplate>
                    <asp:LinkButton ID="outlet" runat="server" CommandArgument='<%# Eval("spid") %>'>
                    <div class="probootstrap-service-2 probootstrap-animate">
                        <div class="image">
                            <div class="image-bg">
                                <img src="img/img_sm_2.jpg" alt="..">
                            </div>
                        </div>
                        <div class="text">
                            <h3><%# Eval("spname") %></h3>
                            <p>Outlet Address : <%# Eval("spaddress") %></p>
                            <p>Outlet City : <%# Eval("spcity") %></p>
                            <p>Available Products : <%# Eval("spproducts") %></p>
                        </div>
                    </div>
                        </asp:LinkButton>
                </ItemTemplate>
            </asp:Repeater>
            <%--<div class="probootstrap-service-2 probootstrap-animate">
              <div class="image">
                <div class="image-bg">
                  <img src="img/img_sm_2.jpg" alt="..">
                </div>
              </div>
              <div class="text">
                <h3>Interior Design</h3>
                <p>Lorem ipsum dolor sit amet consectetur adipisicing elit. Laboriosam pariatur modi praesentium deleniti molestiae officiis atque numquam quos quis nisi voluptatum architecto rerum error.</p>
              </div>
            </div>

            <div class="probootstrap-service-2 probootstrap-animate">
              <div class="image">
                <div class="image-bg">
                  <img src="img/img_sm_4.jpg" alt="..">
                </div>
              </div>
              <div class="text">
                <h3>Commercial Design</h3>
                <p>Lorem ipsum dolor sit amet consectetur adipisicing elit. Laboriosam pariatur modi praesentium deleniti molestiae officiis atque numquam quos quis nisi voluptatum architecto rerum error.</p>
              </div>
            </div>

            <div class="probootstrap-service-2 probootstrap-animate">
              <div class="image">
                <div class="image-bg">
                  <img src="img/img_sm_2.jpg" alt="..">
                </div>
              </div>
              <div class="text">
                <h3>Interior Design</h3>
                <p>Lorem ipsum dolor sit amet consectetur adipisicing elit. Laboriosam pariatur modi praesentium deleniti molestiae officiis atque numquam quos quis nisi voluptatum architecto rerum error.</p>
              </div>
            </div>--%>

            <asp:SqlDataSource runat="server" ID="SqlDataSource1" ConnectionString='<%$ ConnectionStrings:data_stu2ConnectionString %>' SelectCommand="SELECT * FROM [Shop]"></asp:SqlDataSource>
        </div>
        </div>
        </div>
      </div>
    </section>
</asp:Content>

