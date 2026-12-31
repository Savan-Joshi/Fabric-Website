<%@ Page Title="" Language="VB" MasterPageFile="~/admin/MasterPage.master" AutoEventWireup="false" CodeFile="Material_Design.aspx.vb" Inherits="admin_Material_Design" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
    <!-- Include the necessary CSS styles for DataTables and Bootstrap -->
    <link href="https://cdn.datatables.net/1.11.3/css/dataTables.bootstrap4.min.css" rel="stylesheet">

    <!-- Include the necessary JavaScript files for jQuery, DataTables, and Bootstrap -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.datatables.net/1.11.3/js/jquery.dataTables.min.js"></script>
    <script src="https://cdn.datatables.net/1.11.3/js/dataTables.bootstrap4.min.js"></script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <section class="forms">
        <div class="container-fluid">
            <div class="row">
                <!-- Form Section -->
                <div class="col-lg-12">
                    <div class="card">
                       <div class="card-header d-flex align-items-center">
                            <h3 class="h4">Material Design Form</h3>
                        </div>
                        <div class="card-body">
                            <p>Enter Below Details To Add Material Design</p>
                            <div class="form-group">
                                            <label class="form-control-label">Material Design name</label>
                                            <asp:TextBox ID="dname" runat="server" class="form-control"></asp:TextBox>
                                            <asp:Label ID="des_lbl" runat="server"></asp:Label>
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Please Enter Valid Design name" ForeColor="Red" ControlToValidate="dname"></asp:RequiredFieldValidator>
                                            <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ErrorMessage="Only Character is allowed" ValidationExpression="^[a-zA-Z]*$" ForeColor="Red" ControlToValidate="dname"></asp:RegularExpressionValidator>
                                        <div class="form-group">       
                                            <label class="form-control-label">Material Design Image</label>
                                            <asp:FileUpload ID="dimg" runat="server" accept="image/*" cssclass="form-control"/>
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server"         ErrorMessage="Please Choose Image" ForeColor="Red" ControlToValidate="dimg"></asp:RequiredFieldValidator>
                                            <asp:Label ID="img_name" runat="server" Text=""></asp:Label>
                                            <asp:HiddenField ID="desid" runat="server" />
                                        </div>
                                       </div>

                            <div class="form-group">
                                <asp:Button ID="close" runat="server" Text="Clear" data-dismiss="modal" class="btn btn-secondary" CausesValidation="false" OnClientClick="clear1()" />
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
                    <div class="dropdown">
                        <button type="button" id="closeCard4" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false" class="dropdown-toggle"><i class="fa fa-ellipsis-v"></i></button>
                        <div aria-labelledby="closeCard4" class="dropdown-menu dropdown-menu-right has-shadow"><a href="#" class="dropdown-item remove"><i class="fa fa-times"></i>Close</a><a href="#" class="dropdown-item edit"> <i class="fa fa-gear"></i>Edit</a></div>
                    </div>
                </div>
                <div class="card-header d-flex align-items-center">
                    <h3 class="h4">Material Design Table</h3>
                </div>
                <div class="card-body">

                    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="desid" DataSourceID="SqlDataSource1" CssClass="table table-striped table-sm ">
                        <Columns>
                            <asp:BoundField DataField="desid" HeaderText="desid" ReadOnly="True" InsertVisible="False" SortExpression="desid"></asp:BoundField>
                            <asp:BoundField DataField="desname" HeaderText="desname" SortExpression="desname"></asp:BoundField>
                            <asp:BoundField DataField="desimage" HeaderText="desimage" SortExpression="desimage"></asp:BoundField>
                            <asp:TemplateField headerText="Image">
                                <ItemTemplate>
                                    <asp:Image ID="image1" ImageUrl='<%# "image/Material_design/" + Eval("desimage") %>' runat="server" Width="50px" Height="50px" alternateText="Invalid Image"></asp:Image>
                                </ItemTemplate>    
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Action">
                                <ItemTemplate>
                                    <asp:Imagebutton runat="server" id="edit1" OnClick="edit1_click" ImageUrl="img/edit.png" Width="25px" Height="25px">
                                    </asp:Imagebutton>
                                    <asp:Imagebutton runat="server" id="del" OnClientClick="return confirm('Do You Want To Delete ?')" ImageUrl="img/delete.png" CommandArgument='<%# Eval("desid") %>' CommandName="del" Width="32">
                                    </asp:Imagebutton>
                                </ItemTemplate>
                </asp:TemplateField>

                        </Columns>
                    </asp:GridView>

                    <asp:SqlDataSource runat="server" ID="SqlDataSource1" ConnectionString='<%$ ConnectionStrings:data_stu2ConnectionString %>' SelectCommand="SELECT * FROM [Material_Design]" DeleteCommand="DELETE FROM [Material_Design] WHERE [desid] = @desid" InsertCommand="INSERT INTO [Material_Design] ([desname], [desimage]) VALUES (@desname, @desimage)" UpdateCommand="UPDATE [Material_Design] SET [desname] = @desname, [desimage] = @desimage WHERE [desid] = @desid">
                        <DeleteParameters>
                            <asp:Parameter Name="desid" Type="Int32"></asp:Parameter>
                        </DeleteParameters>
                        <InsertParameters>
                            <asp:Parameter Name="desname" Type="String"></asp:Parameter>
                            <asp:Parameter Name="desimage" Type="String"></asp:Parameter>
                        </InsertParameters>
                        <UpdateParameters>
                            <asp:Parameter Name="desname" Type="String"></asp:Parameter>
                            <asp:Parameter Name="desimage" Type="String"></asp:Parameter>
                            <asp:Parameter Name="desid" Type="Int32"></asp:Parameter>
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
            document.getElementById("<%= dname.ClientID%>").value = "";
            document.getElementById("<%=dimg.ClientID%>").value = "";
        }
    </script>
</asp:Content>

