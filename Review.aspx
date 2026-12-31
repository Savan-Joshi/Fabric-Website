<%@ Page Title="" Language="VB" MasterPageFile="~/MasterPageUser.master" AutoEventWireup="false" CodeFile="Review.aspx.vb" Inherits="Review" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <section class="flexslider">
      <ul class="slides">
        <li style="background-image: url(img/slider_1.jpg)" class="overlay">
          <div class="container">
            <div class="row">
              <div class="col-md-8 col-md-offset-2">
                <div class="probootstrap-slider-text text-center">
                  <h1 class="probootstrap-heading">Contact Us</h1>
                </div>
              </div>
            </div>
          </div>
        </li>
        
      </ul>
    </section>
    
    <section class="probootstrap-section probootstrap-bg-white">
      <div class="container">
        <div class="row">
          <div class="col-md-5 probootstrap-animate">
            <div class="card-body">        
                <%--Enter Below Details for Review</p>--%>
                        <div class="form-group">
                          <label class="form-control-label">User name</label>
                            <asp:TextBox ID="uname" runat="server" class="form-control"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Please Enter Valid User name" ForeColor="Red" ControlToValidate="uname"></asp:RequiredFieldValidator>
                        </div>
                        <div class="form-group">
                          <label class="form-control-label">Write your Message/Review</label>
                            <asp:TextBox ID="revtext" runat="server" class="form-control"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Please Enter Valid Message" ForeColor="Red" ControlToValidate="revtext"></asp:RequiredFieldValidator>
                        </div>
                        <div class="form-group">       
                          <asp:Button ID="submit" runat="server" Text="Submit" CausesValidation="false"  CssClass ="btn btn-primary"/>
                        </div>          
                    </div>
          </div>
        </div>
      </div>
    <asp:SqlDataSource runat="server" ID="sqldatasource1" ConnectionString='<%$ ConnectionStrings:data_stu2ConnectionString %>' DeleteCommand="DELETE FROM [Review] WHERE [reid] = @reid" InsertCommand="INSERT INTO [Review] ([uname], [revtext], [show]) VALUES (@uname, @revtext, 0)" SelectCommand="SELECT * FROM [Review]" UpdateCommand="UPDATE [Review] SET [uname] = @uname, [revtext] = @revtext, [show] = @show WHERE [reid] = @reid">

            <DeleteParameters>
                <asp:Parameter Name="reid" Type="Int32"></asp:Parameter>
            </DeleteParameters>
            <InsertParameters>
                <asp:Parameter Name="uname" Type="String"></asp:Parameter>
                <asp:Parameter Name="revtext" Type="String"></asp:Parameter>
                <asp:Parameter Name="show" Type="Int32"></asp:Parameter>
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="uname" Type="String"></asp:Parameter>
                <asp:Parameter Name="revtext" Type="String"></asp:Parameter>
                <asp:Parameter Name="show" Type="Int32"></asp:Parameter>
                <asp:Parameter Name="reid" Type="Int32"></asp:Parameter>
            </UpdateParameters>
        </asp:SqlDataSource>
    </section>   
   
</asp:Content>

