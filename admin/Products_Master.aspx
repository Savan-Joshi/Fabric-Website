<%@ Page Title="" Language="VB" MasterPageFile="MasterPage.master" AutoEventWireup="false" CodeFile="Products_Master.aspx.vb" Inherits="Products_Master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">

    <!-- Include the necessary CSS styles for DataTables and Bootstrap -->
    <link href="https://cdn.datatables.net/1.11.3/css/dataTables.bootstrap4.min.css" rel="stylesheet">

    <!-- Include the necessary JavaScript files for jQuery, DataTables, and Bootstrap -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.datatables.net/1.11.3/js/jquery.dataTables.min.js"></script>
    <script src="https://cdn.datatables.net/1.11.3/js/dataTables.bootstrap4.min.js"></script>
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
            document.getElementById("<%= pname.ClientID%>").value = "";
            document.getElementById("<%=pimg.ClientID%>").value = "";
            document.getElementById("<%= pdes.ClientID%>").value = "";

        }
    </script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    
    <section class="forms">
        <div class="container-fluid">
            <div class="row">
                <!-- Form Section -->
                <div class="col-lg-12">
                    <div class="card">
                        <div class="card-header d-flex align-items-center">
                            <h3 class="h4">Products Form</h3>
                        </div>
                        <div class="card-body">
                            <p>Enter Below Details To Add Products</p>
                            <div class="form-group">
                                <label class="form-control-label">Product Name</label>
                                <asp:TextBox ID="pname" runat="server" class="form-control"></asp:TextBox>
                                <asp:Label ID="pro_lbl" runat="server"></asp:Label>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Please Enter Valid Product Name" ForeColor="Red" ControlToValidate="pname"></asp:RequiredFieldValidator>
                                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ErrorMessage="Only Character is allowed" ValidationExpression="[a-zA-Z ]*$" ForeColor="Red" ControlToValidate="pname"></asp:RegularExpressionValidator>
                            </div>

                            <div class="form-group">
                                <label class="form-control-label">Product Image</label>
                                <asp:FileUpload ID="pimg" runat="server" CssClass="form-control" accept="images/*" />
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Please Choose Image" ForeColor="Red" ControlToValidate="pimg"></asp:RequiredFieldValidator>
                                <asp:Label ID="img_name" runat="server" Text=""></asp:Label>
                            </div>

                            <div class="form-group">
                                <label class="form-control-label">Product Description</label>
                                <asp:TextBox ID="pdes" runat="server" class="form-control"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Please Enter Valid Product Description" ForeColor="Red" ControlToValidate="pdes"></asp:RequiredFieldValidator>
                                <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ErrorMessage="Only Character is allowed" ValidationExpression="[a-zA-Z ]*$" ForeColor="Red" ControlToValidate="pdes"></asp:RegularExpressionValidator>
                            </div>

                            <asp:HiddenField ID="proid" runat="server" />

                            <div class="form-group">
                                <asp:Button ID="close" runat="server" Text="Clear"  class="btn btn-secondary" CausesValidation="false" OnClientClick="clear1()" />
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
                    <h3 class="h4">Product Table</h3>
                </div>
                <div class="card-body">
                    <asp:Label ID="grid_lbl" runat="server"></asp:Label>
                    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSource4" CssClass="table table-striped table-sm table-responsive-lg">
                        <Columns>
                            <asp:BoundField DataField="proid" HeaderText="proid" ReadOnly="True" InsertVisible="False" SortExpression="proid"></asp:BoundField>
                            <asp:BoundField DataField="proname" HeaderText="proname" SortExpression="proname"></asp:BoundField>
                            <asp:TemplateField HeaderText="Image">
                                <ItemTemplate>
                                    <asp:Image ID="Image1" ImageUrl='<%# "~/images/products/" + Eval("proimage") %>' AlternateText="Invalid Image" Width="50px" Height="50px" runat="server" />

                                </ItemTemplate>
                            </asp:TemplateField>
                            <%--<asp:BoundField DataField="proimage" HeaderText="proimage" SortExpression="proimage"></asp:BoundField>--%>
                            <asp:BoundField DataField="prodes" HeaderText="prodes" SortExpression="prodes"></asp:BoundField>
                            <asp:TemplateField HeaderText="Action">
                                <ItemTemplate>
                                    <asp:ImageButton ID="edit1" runat="server" ImageUrl="img/edit.png"  CausesValidation="false" title="Edit" OnClick="edit1_click"/>

                                    <%--data-target="#myModal" data-toggle="modal"--%>


                                    <asp:ImageButton ID="del" runat="server" ImageUrl="img/delete.png" CausesValidation="false" CommandArgument='<%# Eval("proid") %>' CommandName="del" OnClientClick="return confirm('Do You Want To Delete ?')" title="Delete" Width="32" />

                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                    <asp:SqlDataSource runat="server" ID="SqlDataSource4" ConnectionString='<%$ ConnectionStrings:data_stu2ConnectionString %>' SelectCommand="SELECT * FROM [Products_Category]" DeleteCommand="DELETE FROM [Products_Category] WHERE [proid] = @proid" InsertCommand="INSERT INTO [Products_Category] ([proname], [proimage], [prodes]) VALUES (@proname, @proimage, @prodes)" UpdateCommand="UPDATE [Products_Category] SET [proname] = @proname, [proimage] = @proimage, [prodes] = @prodes WHERE [proid] = @proid">
                        <DeleteParameters>
                            <asp:Parameter Name="proid" Type="Int32"></asp:Parameter>
                        </DeleteParameters>
                        <InsertParameters>
                            <asp:Parameter Name="proname" Type="String"></asp:Parameter>
                            <asp:Parameter Name="proimage" Type="String"></asp:Parameter>
                            <asp:Parameter Name="prodes" Type="String"></asp:Parameter>
                        </InsertParameters>
                        <UpdateParameters>
                            <asp:Parameter Name="proname" Type="String"></asp:Parameter>
                            <asp:Parameter Name="proimage" Type="String"></asp:Parameter>
                            <asp:Parameter Name="prodes" Type="String"></asp:Parameter>
                            <asp:Parameter Name="proid" Type="Int32"></asp:Parameter>
                        </UpdateParameters>
                    </asp:SqlDataSource>

                </div>
            </div>
        </div>


    

</asp:Content>

