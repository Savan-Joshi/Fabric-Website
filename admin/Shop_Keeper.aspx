<%@ Page Title="" Language="VB" MasterPageFile="MasterPage.master" AutoEventWireup="false" CodeFile="Shop_Keeper.aspx.vb" Inherits="Shop_Keeper" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">

     <!-- Include the necessary CSS styles for DataTables and Bootstrap -->
    <link href="https://cdn.datatables.net/1.11.3/css/dataTables.bootstrap4.min.css" rel="stylesheet">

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
                            <h3 class="h4">ShopKeeper Form</h3>
                        </div>
                        <div class="card-body">
                            <p>Enter Below Details To Add ShopKeeper</p>
                            <div class="form-group">
                                    <label class="form-control-label">ShopKeeper Name</label>
                                    <asp:TextBox ID="spkname" runat="server" class="form-control"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Please Enter Valid ShopKeeper Name" ForeColor="Red" ControlToValidate="spkname"></asp:RequiredFieldValidator>
                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ErrorMessage="Only Character is allowed" ValidationExpression="^[a-zA-Z]*$" ForeColor="Red" ControlToValidate="spkname"></asp:RegularExpressionValidator>
                                </div>
                                <div class="form-group">       
                                    <label class="form-control-label">ShopKeeper Email</label>
                                    <asp:TextBox ID="spkemail"  runat="server" class="form-control"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Please Enter Valid Email" ForeColor="Red" ControlToValidate="spkemail"></asp:RequiredFieldValidator>
                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ControlToValidate="spkemail"
ErrorMessage="Please enter valid email" ForeColor="Red" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator> 
                                </div>
                                <div class="form-group">       
                                    <label class="form-control-label">ShopKeeper Mobile</label>
                                    <asp:TextBox ID="spkmob"  runat="server" class="form-control" MaxLength="10" MinLength="10"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Please Enter 10-digit Mobile number" ForeColor="Red" ControlToValidate="spkmob"></asp:RequiredFieldValidator>
                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ErrorMessage="Only Number is allowed" ValidationExpression="^[0-9]*$" ForeColor="Red" ControlToValidate="spkmob"></asp:RegularExpressionValidator>
                                </div>
                                <div class="form-group">       
                                    <label class="form-control-label">ShopKeeper Join Date</label>

                                    <asp:TextBox ID="spkjoin" textmode="Date" runat="server" CssClass="form-control"></asp:TextBox>
                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="Please Enter ShopKeeper Join Date" ForeColor="Red" ControlToValidate="spkjoin"></asp:RequiredFieldValidator>
                                </div>
                                <div class="form-group">       
                                    <label class="form-control-label">Shop Name</label>

                                    <asp:DropDownList ID="spname" runat="server" CssClass="form-control" DataTextField="spname" DataValueField="spid" DataSourceID="SqlDataSource2"></asp:DropDownList>

                                    <asp:SqlDataSource runat="server" ID="SqlDataSource2" ConnectionString='<%$ ConnectionStrings:data_stu2ConnectionString %>' SelectCommand="SELECT [spid], [spname] FROM [Shop] ORDER BY [spname]"></asp:SqlDataSource>

                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ErrorMessage="Please Enter Valid Shop Name" ForeColor="Red" ControlToValidate="spname"></asp:RequiredFieldValidator>
                                    <label class="form-control-label">If You Can't Find Your Shop Here Try With Add Shop :</label><a href="Shop_Master.aspx">Add Shop Now</a>
                                </div>
                                <asp:HiddenField ID="spkid" runat="server" />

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
                    <div class="card-header d-flex align-items-center">
                      <h3 class="h4">ShopKeeper Table</h3>
                    </div>
                    <div class="card-body">
                      
                        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="spkid" DataSourceID="SqlDataSource1" CssClass="table table-striped table-sm">
            <Columns>
                <asp:BoundField DataField="spkid" HeaderText="ShopKeepr ID" ReadOnly="True" InsertVisible="False" SortExpression="spkid"></asp:BoundField>
                <asp:BoundField DataField="spkname" HeaderText="ShopKeeper Name" SortExpression="spkname"></asp:BoundField>
                <asp:BoundField DataField="spkemail" HeaderText="ShopKeeper Email" SortExpression="spkemail"></asp:BoundField>          
                <asp:BoundField DataField="spkmob" HeaderText="ShopKeeper Mobile" SortExpression="spkmob"></asp:BoundField>
                <asp:BoundField DataField="spkjoin" HeaderText="ShopKeeper Join Year" SortExpression="spkjoin"></asp:BoundField>
                <asp:BoundField DataField="spid" HeaderText="Shop ID" SortExpression="spid"></asp:BoundField>

                <asp:TemplateField HeaderText="Action">
                    <ItemTemplate>
                        <asp:ImageButton ID="edit1" runat="server" ImageUrl="img/edit.png" OnClick="edit1_click" CausesValidation="false" title="Edit"/>      
                       <asp:Imagebutton runat="server" id="del" OnClientClick="return confirm('Do You Want To Delete ?')" ImageUrl="img/delete.png" CommandArgument='<%# Eval("spkid") %>' CommandName="del" Width="32">
                        </asp:Imagebutton>

                    </ItemTemplate>
                </asp:TemplateField>

            </Columns>
        </asp:GridView>
        <asp:SqlDataSource runat="server" ID="SqlDataSource1" ConnectionString='<%$ ConnectionStrings:data_stu2ConnectionString %>' SelectCommand="SELECT [spkid], [spkname], [spkemail], [spkmob], [spkjoin], [spid] FROM [Shopkeeper]" DeleteCommand="DELETE FROM [Shopkeeper] WHERE [spkid] = @spkid" InsertCommand="INSERT INTO [Shopkeeper] ([spkname], [spkemail], [spkmob], [spkjoin], [spid]) VALUES (@spkname, @spkemail, @spkmob, @spkjoin, @spid)" UpdateCommand="UPDATE [Shopkeeper] SET [spkname] = @spkname, [spkemail] = @spkemail, [spkmob] = @spkmob, [spkjoin] = @spkjoin, [spid] = @spid WHERE [spkid] = @spkid">
            <DeleteParameters>
                <asp:Parameter Name="spkid" Type="Int32"></asp:Parameter>
            </DeleteParameters>
            <InsertParameters>
                <asp:Parameter Name="spkname" Type="String"></asp:Parameter>
                <asp:Parameter Name="spkemail" Type="String"></asp:Parameter>
                <asp:Parameter Name="spkmob" Type="String"></asp:Parameter>
                <asp:Parameter Name="spkjoin" Type="String"></asp:Parameter>
                <asp:Parameter Name="spid" Type="Int32"></asp:Parameter>
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="spkname" Type="String"></asp:Parameter>
                <asp:Parameter Name="spkemail" Type="String"></asp:Parameter>
                <asp:Parameter Name="spkmob" Type="String"></asp:Parameter>
                <asp:Parameter Name="spkjoin" Type="String"></asp:Parameter>
                <asp:Parameter Name="spid" Type="Int32"></asp:Parameter>
                <asp:Parameter Name="spkid" Type="Int32"></asp:Parameter>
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
            document.getElementById("<%=spkname.ClientID%>").value = "";
            document.getElementById("<%=spkemail.ClientID%>").value = "";
            document.getElementById("<%=spkmob.ClientID%>").value = "";
            document.getElementById("<%=spkjoin.ClientID%>").value = "";
            document.getElementById("<%=spname.ClientID%>").selectedIndex = "0";
        }
    </script>
</asp:Content>

