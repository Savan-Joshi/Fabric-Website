<%@ Page Title="" Language="VB" MasterPageFile="MasterPage.master" AutoEventWireup="false" CodeFile="Admin_Master.aspx.vb" Inherits="Admin_Master" %>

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
                            <h3 class="h4">Admin Form</h3>
                        </div>
                        <div class="card-body">
                            <p>Enter Below Details To Add Admin</p>
                             <div class="form-group">
                                            <label class="form-control-label">Admin Name</label>
                                            <asp:TextBox ID="uname" runat="server" class="form-control"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Please Enter Valid Admin Name" ForeColor="Red" ControlToValidate="uname"></asp:RequiredFieldValidator>
                                            <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ErrorMessage="Only Character is allowed" ValidationExpression="^[a-zA-Z]*$" ForeColor="Red" ControlToValidate="uname"></asp:RegularExpressionValidator>
                                        </div>
                                        <div class="form-group">
                                            <label class="form-control-label">Password</label>
                                            <asp:TextBox ID="upass" TextMode="Password" runat="server" class="form-control"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Please Enter Valid Password" ForeColor="Red" ControlToValidate="upass"></asp:RequiredFieldValidator>
                                            <asp:RegularExpressionValidator ID="RegularExpressionValidator5" runat="server" ErrorMessage="Can's Find 1 Digit 1 Special Character And 8 Total Character" ControlToValidate="upass" ValidationExpression="^.*(?=.{8,16})(?=.*[\d])(?=.*[\W]).*$" ForeColor="Red"></asp:RegularExpressionValidator>
                                        </div>
                                        <div class="form-group">
                                            <label class="form-control-label">Confirm Password</label>
                                            <asp:TextBox ID="ucpass" TextMode="Password" runat="server" class="form-control"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Confirm Your Password" ForeColor="Red" ControlToValidate="ucpass"></asp:RequiredFieldValidator>
                                            <asp:CompareValidator ID="CompareValidator1" runat="server" ErrorMessage="Password Doesn't Match" ControlToValidate="ucpass" ControlToCompare="upass" ForeColor="red"></asp:CompareValidator>
                                            <asp:HiddenField ID="uid" runat="server" />
                                            <asp:Label ID="usr_lbl" runat="server" Text=""></asp:Label>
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
                    <h3 class="h4">Admin Table</h3>
                </div>
                <div class="card-body">

                    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="uid" DataSourceID="SqlDataSource1" CssClass="table table-striped table-sm ">
                        <Columns>
                            <asp:BoundField DataField="uid" HeaderText="Admin ID" ReadOnly="True" InsertVisible="False" SortExpression="uid"></asp:BoundField>
                            <asp:BoundField DataField="uname" HeaderText="Admin Name" SortExpression="uname"></asp:BoundField>
                            <asp:BoundField DataField="upass" HeaderText="Password" SortExpression="upass"></asp:BoundField>

                            <asp:TemplateField HeaderText="Action">
                                <ItemTemplate>
                                    <asp:ImageButton ID="edit1" runat="server" ImageUrl="img/edit.png" OnClick="edit1_click" CausesValidation="false" title="Edit" />
                                    <asp:ImageButton runat="server" ID="del" OnClientClick="return confirm('Do You Want To Delete ?')" ImageUrl="img/delete.png" CausesValidation="false" CommandArgument='<%# Eval("uid") %>' CommandName="del" Width="32" />
                                </ItemTemplate>
                            </asp:TemplateField>

                        </Columns>
                    </asp:GridView>

                    <asp:SqlDataSource runat="server" ID="SqlDataSource1" ConnectionString='<%$ ConnectionStrings:data_stu2ConnectionString %>' SelectCommand="SELECT * FROM [Admin_Master]" DeleteCommand="DELETE FROM [Admin_Master] WHERE [uid] = @uid" InsertCommand="INSERT INTO [Admin_Master] ([uname], [upass]) VALUES (@uname, @upass)" UpdateCommand="UPDATE [Admin_Msster] SET [uname] = @uname, [upass] = @upass WHERE [uid] = @uid">
                        <DeleteParameters>
                            <asp:Parameter Name="uid" Type="Int32"></asp:Parameter>
                        </DeleteParameters>
                        <InsertParameters>
                            <asp:Parameter Name="uname" Type="String"></asp:Parameter>
                            <asp:Parameter Name="upass" Type="String"></asp:Parameter>
                        </InsertParameters>
                        <UpdateParameters>
                            <asp:Parameter Name="uname" Type="String"></asp:Parameter>
                            <asp:Parameter Name="upass" Type="String"></asp:Parameter>
                            <asp:Parameter Name="uid" Type="Int32"></asp:Parameter>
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
            document.getElementById("<%= uname.ClientID%>").value = "";
            document.getElementById("<%=upass.ClientID%>").value = "";
            document.getElementById("<%=ucpass.ClientID%>").value = "";

        }
    </script>
</asp:Content>
