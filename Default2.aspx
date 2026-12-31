<%@ Page Title="" Language="VB" MasterPageFile="~/MasterPageUser.master" AutoEventWireup="false" CodeFile="Default2.aspx.vb" Inherits="Default2" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

   <asp:Label ID="Label1" runat="server" Text="Label" Visible="false"></asp:Label>

   <section class="probootstrap-section probootstrap-bg-white">
       <div class="container">
        <div class="row">
          <div class="col-md-6 col-md-offset-3 text-center section-heading probootstrap-animate" style="padding-top:50px">
            <h2>Available Materials</h2>
          </div>
        </div>
        <!-- END row -->
        <asp:Repeater ID="Repeater1" runat="server" DataSourceID="SqlDataSource1">
            <ItemTemplate>
                <div class="col-md-3">
                    <div class="col-md-12 probootstrap-service-2 probootstrap-animate">
                        <div class="image" style="width:350px">                            
                                <img src="<%# ("images\materials\") + Eval("matimage") %>"alt="" style='width:400px; height:300px;'">                                                 
                        </div>
                            
                        <center><div class="text">
                            <asp:Label style="font-size:40px;" ID="pro" runat="server" Text='<%# Eval("matname") %>' CommandArgument='<%# Eval("proid") %>'></asp:Label>
                        </div></center>
                   </div>
                </div>
                
            </ItemTemplate>
        </asp:Repeater>
       <asp:SqlDataSource runat="server" ID="SqlDataSource1" ConnectionString='<%$ ConnectionStrings:data_stu2ConnectionString %>' SelectCommand="SELECT * FROM [Material] WHERE ([proid] = @proid)">
           <SelectParameters>
               <asp:ControlParameter ControlID="Label1" PropertyName="Text" DefaultValue="0" Name="proid" Type="Int32"></asp:ControlParameter>
           </SelectParameters>
       </asp:SqlDataSource>
    </div>
    </section>

    <section class="probootstrap-section probootstrap-bg-white ">
      <div class="container">
        <div class="row">
          <div class="col-md-8 col-md-offset-2 section-heading text-center probootstrap-animate">
            <h2>You May Like These</h2>
          </div>
        </div>
      </div>
        <!-- END row -->
           <div class="owl-carousel owl-work probootstrap-animate">
        <asp:Repeater ID="Repeater2" runat="server" DataSourceID="SqlDataSource2">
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
        <asp:SqlDataSource runat="server" ID="SqlDataSource2" ConnectionString='<%$ ConnectionStrings:data_stu2ConnectionString %>' SelectCommand="SELECT * FROM [Products_Category] WHERE ([proid] <> @proid)">
               <SelectParameters>
                   <asp:ControlParameter ControlID="Label1" PropertyName="Text" DefaultValue="0" Name="proid" Type="Int32"></asp:ControlParameter>
               </SelectParameters>
           </asp:SqlDataSource>
    </section>

</asp:Content>
