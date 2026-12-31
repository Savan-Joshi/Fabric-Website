<%@ Page Title="" Language="VB" MasterPageFile="~/MasterPageUser.master" AutoEventWireup="false" CodeFile="Default.aspx.vb" Inherits="_Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <section class="flexslider">
                    <ul class="slides">
            <asp:Repeater ID="slider_repeater" runat="server" DataSourceID="SqlDataSource3">
                <ItemTemplate>
                        <li class="overlay flex-active-slide">
                            <img src="<%# ("\images\slider\") + Eval("slimage") %>" alt="" style='position: absolute; top: 0; left: 0; width: 100%; height: 100%; object-fit: cover; opacity: 1.20;' >
                            <div class="container">
                                 <div class="row">
                                     <div class="col-md-8 col-md-offset-2">
                                        <div class="probootstrap-slider-text text-center"></div>
                                            <center><h1 class="probootstrap-heading probootstrap-animate fadeInUp probootstrap-animated"><%# Eval("sldesc") %></h1>   
                                     </div>
                                    </div>
                                 </div>
                               </div>
                         </li>
                 </ItemTemplate>
               </asp:Repeater>
                    </ul>
            </section>

    <asp:SqlDataSource runat="server" ID="SqlDataSource3" ConnectionString='<%$ ConnectionStrings:data_stu2ConnectionString %>' SelectCommand="SELECT * FROM [Slider]">

        </asp:SqlDataSource>

    <%--Welcome To Our Website--%>

    <section class="probootstrap-section probootstrap-bg-white">
      <div class="container">
        <div class="row">
          <div class="col-md-6 probootstrap-animate">
            <h2 class="mb0">Welcome To Our Website</h2>
            <img src="img/welcome1.png" alt="welcome image" class="mb0"><!-- https://www.flaticon.com/free-icon/usher_6413973?term=welcome&page=1&position=17&origin=search&related_id=6413973 -->
          </div>
          <div class="col-md-6 probootstrap-animate">
            <p>9 Square is A Fabrication Company, And Provides You Best Quality And Best Design Fabrics For Your Products With This Website You Can Browse Our Products Fabrics And See How It Is...</p>
            <p>Here You Can Also View The Outlets For Shopping On This Website At Your Nearest Location..</p>
          </div>
        </div>
      </div>
    </section>

        <!-- END row -->
          
    <section id="prod" class="probootstrap-section probootstrap-bg-white ">
      <div class="container">
        <div class="row">
          <div class="col-md-8 col-md-offset-2 section-heading text-center probootstrap-animate">
            <h2>Our Products</h2>
          </div>
        </div>
      </div>
                <div class="owl-carousel owl-work probootstrap-animate">
        <asp:Repeater ID="Repeater1" runat="server" DataSourceID="SqlDataSource1">
            <ItemTemplate>
                    <div class="item">
                        <%--<a href="portfolio-single.html">--%>
                            <asp:LinkButton style="font-size:20px;" ID="pro" runat="server" Text='' CommandArgument='<%# Eval("proid") %>'>
                            <img src="<%# ("images\products\") + Eval("proimage") %>" alt=".." style="width:500px; height:500px;">
                            <center><h2 runat="server"><%# Eval("proname") %></h2></center>
                            </asp:LinkButton>
                    </div>
                
            </ItemTemplate>
        </asp:Repeater>
                    </div>

      <asp:SqlDataSource runat="server" ID="SqlDataSource1" ConnectionString='<%$ ConnectionStrings:data_stu2ConnectionString %>' SelectCommand="SELECT * FROM [Products_Category]"></asp:SqlDataSource>
        </section>


    <section class="probootstrap-section">
      <div class="container">
        <div class="row">
          <div class="col-md-6 col-md-offset-3 text-center section-heading probootstrap-animate">
            <h2>Why Choose Us</h2>
            <p class="lead">9 Square is One of The Fabrics Companies Which Provides You Best Fabrics According To Your Products.</p>
          </div>
        </div>
        <div class="row">
          <div class="col-md-6">
            <div class="service left-icon probootstrap-animate">
              <div class="icon"><i class="icon-mobile3"></i></div>
              <div class="text">
                <h3>Availability</h3>
                <p>Our Outlets Owners Is Available For Your Queries.</p>
              </div>  
            </div>
            <div class="service left-icon probootstrap-animate">
              <div class="icon"><i class="icon-presentation"></i></div>
              <div class="text">
                <h3>Quality</h3>
                <p>We Provide You High Quality Fabrics For Your Products.</p>
              </div>
            </div>
            <div class="service left-icon probootstrap-animate">
              <div class="icon"><i class="icon-circle-compass"></i></div>
              <div class="text">
                <h3>Nearest Outlets</h3>
                <p>We Are Available At Your Nearest Fabrics Outlets.</p>
              </div>
            </div>
          </div>
          <div class="col-md-6">
            <div class="service left-icon probootstrap-animate">
              <div class="icon"><i class="icon-lightbulb"></i></div>
              <div class="text">
                <h3>New And Unique Designs</h3>
                <p>We Provides You New And Unique Fabrics Designs.</p>
              </div>  
            </div>
            
            <div class="service left-icon probootstrap-animate">
              <div class="icon"><i class="icon-magnifying-glass2"></i></div>
              <div class="text">
                <h3>Vast Variety Of Fabrics and Designs.</h3>
                <p>We Have Vast Numbers of Fabrics And Designs For Your Products.</p>
              </div>
            </div>
            
            <div class="service left-icon probootstrap-animate">
              <div class="icon"><i class="icon-browser2"></i></div>
              <div class="text">
                <h3>Live Fabrics Examples</h3>
                <p>At Your Nearest Outlets You Can Live See The Fabrics Examples And Choose It.</p>
              </div>
            </div>

          </div>
        </div>
        <!-- END row -->
      </div>
    </section>

    <section class="probootstrap-section probootstrap-border-top probootstrap-bg-white">
        <div class="container">
            <div class="row">
          <div class="col-md-6 col-md-offset-3 text-center section-heading probootstrap-animate">
            <h2>Reviews</h2>
          </div>
        </div>
            <div class="row">
             <div class="col-md-12 probootstrap-animate">
              <div class="owl-carousel owl-carousel-testimony owl-carousel-fullwidth">
                <asp:Repeater ID="review_repeater" runat="server" DataSourceID="SqlDataSource2">
                    <ItemTemplate>

                                <div class="item">
                                    <div class="probootstrap-testimony-wrap text-center">
                                        <figure>
                                            <img src="img/person_1.jpg" alt="">
                                        </figure>
                                        <blockquote class="quote">&ldquo;<%# Eval("revtext") %>&rdquo; <cite class="author">&mdash;<%# Eval("uname") %><br>
                                            <span></span></cite></blockquote>
                                    </div>
                                </div>
                    </ItemTemplate>
                </asp:Repeater>
               </div>
              </div> 
                <asp:SqlDataSource runat="server" ID="SqlDataSource2" ConnectionString='<%$ ConnectionStrings:data_stu2ConnectionString %>' SelectCommand="SELECT * FROM [Review]"></asp:SqlDataSource>
            </div>
            <div class="row">

                <div class="col-md-6 col-md-offset-3 text-center section-heading probootstrap-animate">
                    <big><a href="review.aspx">Write Your Review</a></big>
                </div>
            </div>
        </div>
    </section>

    
</asp:Content>

