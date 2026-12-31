<%@ Page Title="" Language="VB" MasterPageFile="MasterPage.master" AutoEventWireup="false" CodeFile="Material.aspx.vb" Inherits="Material" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">

<!-- Include the necessary CSS styles for DataTables and Bootstrap -->
    <link href="https://cdn.datatables.net/1.11.3/css/dataTables.bootstrap4.min.css" rel="stylesheet">
    <%--<link href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" rel="stylesheet">--%>

    <!-- Include the necessary JavaScript files for jQuery, DataTables, and Bootstrap -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.datatables.net/1.11.3/js/jquery.dataTables.min.js"></script>
    <script src="https://cdn.datatables.net/1.11.3/js/dataTables.bootstrap4.min.js"></script>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

    <section class="forms">
        <div class="container-fluid">
            <div class="row">
                <!-- Form Section -->
                <div class="col-lg-12">
                    <div class="card">
                        <div class="card-header d-flex align-items-center">
                            <h3 class="h4">Material Form</h3>
                        </div>
                        <div class="card-body">
                            <p>Enter Below Details To Add Material</p>
                                   <div class="form-group">
                                  <label class="form-control-label">Material Name</label>
                                  <asp:TextBox ID="mname" runat="server" class="form-control"></asp:TextBox>
        <asp:Label ID="mat_lbl" runat="server"></asp:Label>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Please Enter Valid Material Name" ForeColor="Red" ControlToValidate="mname"></asp:RequiredFieldValidator>
                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ErrorMessage="Only Character is allowed" ValidationExpression="^[a-zA-Z]*$" ForeColor="Red" ControlToValidate="mname"></asp:RegularExpressionValidator>
                                </div>

                                <div class="form-group">
                                  <label class="form-control-label">Material Price</label>
                                  <asp:TextBox ID="matprice" runat="server" cssclass="form-control"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="Please Enter Valid Price" ForeColor="Red" ControlToValidate="matprice"></asp:RequiredFieldValidator>
                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ErrorMessage="Negative Price Not Allowed" ValidationExpression="[0-9999 ]*$" ForeColor="Red" ControlToValidate="matprice"></asp:RegularExpressionValidator>
                                </div>
                                
                                <div class="form-group">
                                  <label class="form-control-label">Material Image</label>
                                    <asp:FileUpload ID="matimage" runat="server" CssClass="form-control" accept="images/*" />
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ErrorMessage="Please Choose Image" ForeColor="Red" ControlToValidate="matimage"></asp:RequiredFieldValidator>
                                </div>
                                <asp:Label ID="img_name" runat="server" Text=""></asp:Label>
                                <asp:HiddenField ID="matid" runat="server" />
                            
                                <div class="form-group">       
                                    <label class="form-control-label">Select Products</label>
                                  <asp:DropDownList ID="pid" runat="server" CssClass="form-control" DataTextField="proname" DataValueField="proid" DataSourceID="SqlDataSource2"></asp:DropDownList>
                  <asp:SqlDataSource runat="server" ID="SqlDataSource2" ConnectionString='<%$ ConnectionStrings:data_stu2ConnectionString %>' SelectCommand="SELECT [proname],[proid] FROM [Products_Category] ORDER BY [proname]"></asp:SqlDataSource>
                  <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Please Select Material" ForeColor="Red" ControlToValidate="pid"></asp:RequiredFieldValidator>   
                                  </div>
                                   
                            <div class="form-group">
                                <asp:Button ID="close" runat="server" Text="Clear" class="btn btn-secondary" CausesValidation="false" OnClientClick="clear1()" />
                                <asp:Button ID="submit" runat="server" Text="Submit" class="btn btn-primary" />
                            </div>

                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Table Section -->

    <div class="col-lg-12">
                  <div class="card">
                    <div class="card-close">
                    </div>
                    <div class="card-header d-flex align-items-center">
                      <h3 class="h4">Material Table</h3>
                    </div>
                    <div class="card-body">                  
                        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="matid" DataSourceID="SqlDataSource4" CssClass="table table-striped table-sm table-responsive-lg">
                            <Columns>
                                <asp:BoundField DataField="matid" HeaderText="matid" ReadOnly="True" InsertVisible="False" SortExpression="matid"></asp:BoundField>
                                <asp:BoundField DataField="matname" HeaderText="matname" SortExpression="matname"></asp:BoundField>
                                <asp:BoundField DataField="matprice" HeaderText="matprice" SortExpression="matprice"></asp:BoundField>

                                <%--<asp:BoundField DataField="matimage" HeaderText="matimage" SortExpression="matimage"></asp:BoundField>--%>
                                <asp:BoundField DataField="proid" HeaderText="proid" SortExpression="proid"></asp:BoundField>

                                <asp:TemplateField headertext="Image">
                        <ItemTemplate>
                            <asp:Image ID="Image1" imageurl='<%# "~/images/materials/" + Eval("matimage") %>' alternatetext="Invalid Image" Width="50px" Height="50px" runat="server" />

                        </ItemTemplate>
                    </asp:TemplateField>

                        <asp:TemplateField HeaderText="Action">
                    <ItemTemplate>
                        <asp:ImageButton ID="edit1" runat="server" ImageUrl="img/edit.png" OnClick="edit1_click" CausesValidation="false" title="Edit" />      

                         <%--data-target="#myModal" data-toggle="modal"--%>

                        <asp:ImageButton ID="del" runat="server"  ImageUrl="img/delete.png" CausesValidation="false" CommandArgument='<%# Eval("matid") %>' CommandName="del" OnClientClick="return confirm('Do You Want To Delete ?')" title="Delete" Width="32"/>
                    </ItemTemplate>
                </asp:TemplateField>


            </Columns>
        </asp:GridView>
                        <asp:SqlDataSource runat="server" ID="SqlDataSource4" ConnectionString='<%$ ConnectionStrings:data_stu2ConnectionString %>' SelectCommand="SELECT * FROM [Material]" DeleteCommand="DELETE FROM [Material] WHERE [matid] = @matid" InsertCommand="INSERT INTO [Material] ([matname], [matprice], [matimage], [proid]) VALUES (@matname, @matprice, @matimage, @proid)" UpdateCommand="UPDATE [Material] SET [matname] = @matname, [matprice] = @matprice, [matimage] = @matimage, [proid] = @proid WHERE [matid] = @matid">
                            <DeleteParameters>
                                <asp:Parameter Name="matid" Type="Int32"></asp:Parameter>
                            </DeleteParameters>
                            <InsertParameters>
                                <asp:Parameter Name="matname" Type="String"></asp:Parameter>
                                <asp:Parameter Name="matprice" Type="Double"></asp:Parameter>
                                <asp:Parameter Name="matimage" Type="String"></asp:Parameter>
                                <asp:Parameter Name="proid" Type="Int32"></asp:Parameter>
                            </InsertParameters>
                            <UpdateParameters>
                                <asp:Parameter Name="matname" Type="String"></asp:Parameter>
                                <asp:Parameter Name="matprice" Type="Double"></asp:Parameter>
                                <asp:Parameter Name="matimage" Type="String"></asp:Parameter>
                                <asp:Parameter Name="proid" Type="Int32"></asp:Parameter>
                                <asp:Parameter Name="matid" Type="Int32"></asp:Parameter>
                            </UpdateParameters>
        </asp:SqlDataSource>
        
    </div>
                  </div>
                </div>

    <script>
      var $j = jQuery.noConflict();

      function BindControls() {
          // Initialize the DataTable with options for searching and sorting
          var table = $j("#ContentPlaceHolder1_GridView1").DataTable({
              searching: true,
              ordering: true,
              responsive: true,
              lengthChange: true,
              autoWidth: true,
              bDestroy: true,
              buttons: []
          });

          table.buttons().container().appendTo('#ContentPlaceHolder1_example1_wrapper .col-md-6:eq(0)');
      }

      // Function to rebind the DataTable
      function RebindDataTable() {
          BindControls();
      }

      // Call BindControls on document ready
      $j(document).ready(function () {
          BindControls();
      });

      // Set up endRequest event handler to rebind DataTable after postback
      var req = Sys.WebForms.PageRequestManager.getInstance();
      if (req != null) {
          req.add_endRequest(RebindDataTable);
      }

            function clear1() {
                document.getElementById("<%=mname.ClientID%>").value = "";
                document.getElementById("<%=matprice.ClientID%>").value = "";
                document.getElementById("<%=matimage.ClientID%>").value = "";
            
            
        }
</script>

</asp:Content>

