<%@ Page Title="" Language="VB" MasterPageFile="~/MasterPageUser.master" AutoEventWireup="false" CodeFile="Outlet_Owner.aspx.vb" Inherits="Outlet_Owner" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <asp:Label ID="Label1" runat="server" Text="" Visible="false"></asp:Label>

    <section class="flexslider">
      <ul class="slides">
        <li style="background-image: url(img/slider_1.jpg)" class="overlay">
          <div class="container">
            <div class="row">
              <div class="col-md-8 col-md-offset-2">
                <div class="probootstrap-slider-text text-center">
                  <h1 class="probootstrap-heading">Outlet Information</h1>
                </div>
              </div>
            </div>
          </div>
        </li>
        
      </ul>
    </section>


    <section class="probootstrap-section probootstrap-bg-white" style="padding: 3em 0">
      <div class="container">
    <asp:Repeater ID="Repeater1" runat="server" DataSourceID="SqlDataSource1">
            <ItemTemplate>
                <div class="row mb40">
                    <div class="col-md-6">
            <img src="<%# ("\images\outlet\") + Eval("spimage") %>" alt="Main Image of Outlet" class="img-responsive probootstrap-animate" style="border-radius:50px">
          </div>
                    <div class="col-md-6 <%--col-md-push-6--%> probootstrap-animate">
                        <h2><%# Eval("spname") %></h2>
                        <p>Outlet City : <%# Eval("spcity") %></p>
                        <p>Outlet Address : <%# Eval("spaddress") %></p>
                        <p>Available Products at Outlet : <%# Eval("spproducts") %></p>
                        <p>Outlet Contact Number : <%# Eval("spnumber") %></p>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
        <!-- END row -->

        <asp:SqlDataSource runat="server" ID="SqlDataSource1" ConnectionString='<%$ ConnectionStrings:data_stu2ConnectionString %>' SelectCommand="SELECT * FROM [Shop] WHERE ([spid] = @spid)">
            <SelectParameters>
                <asp:ControlParameter ControlID="Label1" PropertyName="Text" DefaultValue="0" Name="spid" Type="Int32"></asp:ControlParameter>
            </SelectParameters>
        </asp:SqlDataSource>

        <asp:Repeater ID="Repeater2" runat="server" DataSourceID="SqlDataSource2">
            <ItemTemplate>
                <div class="row mb40">
                    <div class="col-md-6">
                        <div class="col-md-6 <%--col-md-push-6--%> probootstrap-animate">
                            <h2>Owner :<%# Eval("spkname") %></h2>
                            <p>Mail : <%# Eval("spkemail") %></p>
                            <p>Mobile Number : <%# Eval("spkmob") %></p>
                            <p>With Us Till : <%# Eval("spkjoin") %></p>
                        </div>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>

        <asp:SqlDataSource runat="server" ID="SqlDataSource2" ConnectionString='<%$ ConnectionStrings:data_stu2ConnectionString %>' SelectCommand="SELECT * FROM [Shopkeeper] WHERE ([spid] = @spid)">
            <SelectParameters>
                <asp:ControlParameter ControlID="Label1" PropertyName="Text" DefaultValue="0" Name="spid" Type="Int32"></asp:ControlParameter>
            </SelectParameters>
        </asp:SqlDataSource>
        <%--<div class="row mb40">
          <div class="col-md-6">
            <img src="img/gal_img_full_4.jpg" alt=".." class="img-responsive">
          </div>
          <div class="col-md-6">
            <img src="img/gal_img_full_2.jpg" alt=".." class="img-responsive">
          </div>
        </div>

        <div class="row">
          <div class="col-md-6 probootstrap-animate">
            <p>Lorem ipsum dolor sit amet, consectetur adipisicing elit. Minus molestias tempora voluptate eveniet omnis nisi eos, eum nulla ea ad! Rem quo esse facere, vel dolorem recusandae, deserunt officia a, quia illo accusamus, excepturi nam cumque et cupiditate ratione tempore? Expedita in possimus odit illo vitae ea fugit sapiente totam! Id labore ipsum molestias sunt ex. Voluptates deleniti delectus nulla esse similique.</p>
          </div>
          <div class="col-md-6 probootstrap-animate">
            <p>Lorem ipsum dolor sit amet, consectetur adipisicing elit. Minus molestias tempora voluptate eveniet omnis nisi eos, eum nulla ea ad! Rem quo esse facere, vel dolorem recusandae, deserunt officia.</p>
          </div>
        </div>--%>

      </div>
    </section>

    <section class="probootstrap-section probootstrap-bg-white" style="padding: 3em 0">
      <div class="container">
        <div class="row">
            <div class="col-md-8 col-md-offset-2 section-heading text-center probootstrap-animate">
            <h2>Outlet Gallery</h2>
          </div>
          <div class="col-md-12">
            <div class="portfolio-feed three-cols">
              <div class="grid-sizer"></div>
              <div class="gutter-sizer"></div>
            <asp:Repeater ID="Repeater3" runat="server" DataSourceID="SqlDataSource3">
                  <ItemTemplate>
                      <figure class="grid-item probootstrap-animate">
                          <div class="probootstrap-gallery-item">
                              <img src="<%# ("\images\outlet\") + Eval("spimg1") %>" alt="" />
                          </div>
                      </figure>
                      <figure class="grid-item probootstrap-animate">
                          <div class="probootstrap-gallery-item">
                              <img src="<%# ("\images\outlet\") + Eval("spimg2") %>" alt="" />
                          </div>
                      </figure>
                      <figure class="grid-item probootstrap-animate">
                          <div class="probootstrap-gallery-item">
                              <img src="<%# ("\images\outlet\") + Eval("spimg3") %>" alt="" />
                          </div>
                      </figure>
                      <figure class="grid-item probootstrap-animate">
                          <div class="probootstrap-gallery-item">
                              <img src="<%# ("\images\outlet\") + Eval("spimg4") %>" alt="" />
                          </div>
                      </figure>
                      <figure class="grid-item probootstrap-animate">
                          <div class="probootstrap-gallery-item">
                              <img src="<%# ("\images\outlet\") + Eval("spimg5") %>" alt="" />
                          </div>
                      </figure>
                      <figure class="grid-item probootstrap-animate">
                          <div class="probootstrap-gallery-item">
                              <img src="<%# ("\images\outlet\") + Eval("spimg6") %>" alt="" />
                          </div>
                      </figure>
                  </ItemTemplate>
              </asp:Repeater>
              <asp:SqlDataSource runat="server" ID="SqlDataSource3" ConnectionString='<%$ ConnectionStrings:data_stu2ConnectionString %>' SelectCommand="SELECT * FROM [Shop] WHERE ([spid] = @spid)">
                  <SelectParameters>
                <asp:ControlParameter ControlID="Label1" PropertyName="Text" DefaultValue="0" Name="spid" Type="Int32"></asp:ControlParameter>
            </SelectParameters>
              </asp:SqlDataSource>
              <%--<figure class="grid-item probootstrap-animate">
                  <img src="img/gal_img_sm_1.jpg" alt=".." class="probootstrap-gallery-item"/>
              </figure>
              <figure class="grid-item probootstrap-animate">
                <img src="img/gal_img_sm_2.jpg" alt=".." class="probootstrap-gallery-item"/>
              </figure>
              <figure class="grid-item probootstrap-animate">
                  <div class="probootstrap-gallery-item">
                    <img src="img/gal_img_sm_3.jpg" alt=".." />
                  </div>
              </figure>
              <figure class="grid-item probootstrap-animate">
                <img src="img/gal_img_sm_4.jpg" alt=".." class="probootstrap-gallery-item"/>
              </figure>

              <figure class="grid-item probootstrap-animate">
                <img src="img/gal_img_sm_1.jpg" alt=".." class="probootstrap-gallery-item"/>
              </figure>
              <figure class="grid-item probootstrap-animate">
                <img src="img/gal_img_sm_2.jpg" alt=".." class="probootstrap-gallery-item"/>
              </figure>
              <figure class="grid-item probootstrap-animate">
                <img src="img/gal_img_sm_3.jpg" alt=".." class="probootstrap-gallery-item"/>
              </figure>
              <figure class="grid-item probootstrap-animate">
                <img src="img/gal_img_sm_4.jpg" alt=".." class="probootstrap-gallery-item"/>
              </figure>--%>

              <%--<figure class="grid-item probootstrap-animate">
                <a href="portfolio-single.html" class="probootstrap-gallery-item">
                  <img src="img/gal_img_sm_1.jpg" alt=".." />
                </a>
              </figure>
              <figure class="grid-item probootstrap-animate">
                <a href="portfolio-single.html" class="probootstrap-gallery-item">
                  <img src="img/gal_img_sm_2.jpg" alt=".." />
                </a>
              </figure>
              <figure class="grid-item probootstrap-animate">
                <a href="portfolio-single.html" class="probootstrap-gallery-item">
                  <img src="img/gal_img_sm_3.jpg" alt=".." />
                </a>
              </figure>
              <figure class="grid-item probootstrap-animate">
                <a href="portfolio-single.html" class="probootstrap-gallery-item">
                  <img src="img/gal_img_sm_4.jpg" alt=".." />
                </a>
              </figure>--%>

          </div>

            </div>
          </div>
        </div>

    </section>

    

    <%--<section class="probootstrap-section">
      <div class="container">
        <div class="row">
          <div class="col-md-6 col-md-offset-3 text-center section-heading probootstrap-animate">
            <h2>Features</h2>
            <p class="lead">Lorem ipsum dolor sit amet consectetur adipisicing elit. Iusto provident qui tempore natus quos quibusdam soluta at.</p>
          </div>
        </div>
        <div class="row">
          <div class="col-md-6">
            <div class="service left-icon probootstrap-animate">
              <div class="icon"><i class="icon-mobile3"></i></div>
              <div class="text">
                <h3>Consectetur Adipisicing</h3>
                <p>Lorem ipsum dolor sit amet consectetur adipisicing elit. Iusto provident qui tempore natus quos quibusdam soluta at.</p>
              </div>  
            </div>
            <div class="service left-icon probootstrap-animate">
              <div class="icon"><i class="icon-presentation"></i></div>
              <div class="text">
                <h3>Aliquid Dolorum Saepe</h3>
                <p>Lorem ipsum dolor sit amet consectetur adipisicing elit. Iusto provident qui tempore natus quos quibusdam soluta at.</p>
              </div>
            </div>
            <div class="service left-icon probootstrap-animate">
              <div class="icon"><i class="icon-circle-compass"></i></div>
              <div class="text">
                <h3>Eveniet Tempora Anisi</h3>
                <p>Lorem ipsum dolor sit amet consectetur adipisicing elit. Iusto provident qui tempore natus quos quibusdam soluta at.</p>
              </div>
            </div>
          </div>
          <div class="col-md-6">
            <div class="service left-icon probootstrap-animate">
              <div class="icon"><i class="icon-lightbulb"></i></div>
              <div class="text">
                <h3>Laboriosam Quod Dignissimos</h3>
                <p>Lorem ipsum dolor sit amet consectetur adipisicing elit. Iusto provident qui tempore natus quos quibusdam soluta at.</p>
              </div>  
            </div>
            
            <div class="service left-icon probootstrap-animate">
              <div class="icon"><i class="icon-magnifying-glass2"></i></div>
              <div class="text">
                <h3>Asperiores Maxime Modi</h3>
                <p>Lorem ipsum dolor sit amet consectetur adipisicing elit. Iusto provident qui tempore natus quos quibusdam soluta at.</p>
              </div>
            </div>
            
            <div class="service left-icon probootstrap-animate">
              <div class="icon"><i class="icon-browser2"></i></div>
              <div class="text">
                <h3>Libero Maxime Molestiae</h3>
                <p>Lorem ipsum dolor sit amet consectetur adipisicing elit. Iusto provident qui tempore natus quos quibusdam soluta at.</p>
              </div>
            </div>

          </div>
        </div>
        <!-- END row -->
      </div>
    </section>--%>

</asp:Content>

