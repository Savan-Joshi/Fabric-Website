<%@ Page Title="" Language="VB" MasterPageFile="MasterPage.master" AutoEventWireup="false" CodeFile="Shop_Master.aspx.vb" Inherits="Shop_Master" %>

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
                            <h3 class="h4">Shop Master Form</h3>
                        </div>
                        <div class="card-body">
                            <p>Enter Below Details To Add Shops</p>
                           
                                    <div class="form-group">
                                        <label class="form-control-label">Shop Name</label>
                                        <asp:TextBox ID="sname" runat="server" class="form-control"></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Please Enter Valid Shop Name" ForeColor="Red" ControlToValidate="sname"></asp:RequiredFieldValidator>
                                        <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ErrorMessage="Only Character is allowed" ValidationExpression="[a-zA-Z ]*$" ForeColor="Red" ControlToValidate="sname"></asp:RegularExpressionValidator>
                                    </div>

                                    <div class="form-group">
                                        <label class="form-control-label">Shop City</label>
                                        <asp:TextBox ID="scity" runat="server" class="form-control"></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Please Enter Valid City Name" ForeColor="Red" ControlToValidate="scity"></asp:RequiredFieldValidator>
                                        <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server" ErrorMessage="Only Character is allowed" ValidationExpression="[a-zA-Z ]*$" ForeColor="Red" ControlToValidate="scity"></asp:RegularExpressionValidator>
                                    </div>

                                    <div class="form-group">
                                        <label class="form-control-label">Shop Products</label>
                                        <asp:CheckBoxList name="check" ID="sproduct" runat="server" CssClass="form-control" DataSourceID="SqlDataSource1" DataTextField="proname" DataValueField="proid">
                              </asp:CheckBoxList>
        <asp:SqlDataSource runat="server" ID="SqlDataSource1" ConnectionString='<%$ ConnectionStrings:data_stu2ConnectionString %>' SelectCommand="SELECT [proid], [proname] FROM [Products_Category] ORDER BY [proname]"></asp:SqlDataSource>
                                        <label>Select All Products -</label><asp:CheckBox onClick="toggle(this)" ID="CheckAll" runat="server" text="All"/>
                                        <%--<asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Products Must Be Selected..!" ForeColor="Red" ControlToValidate="sproduct"></asp:RequiredFieldValidator>--%>
                                    </div>

                                    <div class="form-group">
                                        <label class="form-control-label">Shop Address</label>
                                        <asp:TextBox ID="saddress" runat="server" CssClass="form-control"></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="Enter Valid Shop Address" ForeColor="Red" ControlToValidate="saddress"></asp:RequiredFieldValidator>
                                    </div>

                                    <div class="form-group">
                                        <label class="form-control-label">Shop Contact Number</label>
                                        <asp:TextBox ID="scnumber" runat="server" class="form-control" MaxLength="10"></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ErrorMessage="Enter Valid Contact Number" ForeColor="Red" ControlToValidate="scnumber"></asp:RequiredFieldValidator>
                                        <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ErrorMessage="Only Number is allowed" ValidationExpression="^[0-9]*$" ForeColor="Red" ControlToValidate="scnumber"></asp:RegularExpressionValidator>
                                    </div>
                                    <div class="form-group">
                                        <label class="form-control-label">Outlet Main Image</label>
                                        <asp:FileUpload ID="simg1" runat="server" CssClass="form-control" accept="images/*" />
                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ErrorMessage="Please Choose Image" ForeColor="Red" ControlToValidate="simg1"></asp:RequiredFieldValidator>
                                        <asp:Label ID="img_name1" runat="server" Text=""></asp:Label>
                                    </div>
                                    <label class="form-control-label">First 3 Images is Mendatory</label>
                                    <div class="form-group">
                                        <label class="form-control-label">Outlet Image</label>
                                        <asp:FileUpload ID="simg2" runat="server" CssClass="form-control" accept="images/*" />
                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ErrorMessage="Please Choose Image" ForeColor="Red" ControlToValidate="simg2"></asp:RequiredFieldValidator>
                                        <asp:Label ID="img_name2" runat="server" Text=""></asp:Label>
                                    </div>
                                    <div class="form-group">
                                        <label class="form-control-label">Outlet Image</label>
                                        <asp:FileUpload ID="simg3" runat="server" CssClass="form-control" accept="images/*" />
                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ErrorMessage="Please Choose Image" ForeColor="Red" ControlToValidate="simg3"></asp:RequiredFieldValidator>
                                        <asp:Label ID="img_name3" runat="server" Text=""></asp:Label>
                                    </div>
                                    <div class="form-group">
                                        <label class="form-control-label">Outlet Image</label>
                                        <asp:FileUpload ID="simg4" runat="server" CssClass="form-control" accept="images/*" />
                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" ErrorMessage="Please Choose Image" ForeColor="Red" ControlToValidate="simg4"></asp:RequiredFieldValidator>
                                        <asp:Label ID="img_name4" runat="server" Text=""></asp:Label>
                                    </div>
                                    <div class="form-group">
                                        <label class="form-control-label">Outlet Image</label>
                                        <asp:FileUpload ID="simg5" runat="server" CssClass="form-control" accept="images/*" />
                                        <asp:Label ID="img_name5" runat="server" Text=""></asp:Label>
                                    </div>
                                    <div class="form-group">
                                        <label class="form-control-label">Outlet Image</label>
                                        <asp:FileUpload ID="simg6" runat="server" CssClass="form-control" accept="images/*" />                                        
                                        <asp:Label ID="img_name6" runat="server" Text=""></asp:Label>
                                    </div>
                                    <div class="form-group">
                                        <label class="form-control-label">Outlet Image</label>
                                        <asp:FileUpload ID="simg7" runat="server" CssClass="form-control" accept="images/*" />
                                        <asp:Label ID="img_name7" runat="server" Text=""></asp:Label>
                                    </div>

                                    <asp:HiddenField ID="sid" runat="server" />

                                    <asp:Label ID="sp_lbl" runat="server" Text=""></asp:Label>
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
                    <h3 class="h4">Shop Table</h3>
                </div>
                <div class="card-body">

                    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="spid" DataSourceID="SqlDataSource2" CssClass="table table-striped table-sm table-responsive-lg table table-hover table-fixed <%--table table-striped table-bordered table-sm--%>">
                        <Columns>
                            <asp:BoundField DataField="spid" HeaderText="spid" ReadOnly="True" InsertVisible="False" SortExpression="spid"></asp:BoundField>
                            <asp:BoundField DataField="spname" HeaderText="spname" SortExpression="spname"></asp:BoundField>
                            <asp:BoundField DataField="spcity" HeaderText="spcity" SortExpression="spcity"></asp:BoundField>
                            <asp:BoundField DataField="spproducts" HeaderText="spproducts" SortExpression="spproducts"></asp:BoundField>
                            <asp:BoundField DataField="spaddress" HeaderText="spaddress" SortExpression="spaddress"></asp:BoundField>
                            <asp:BoundField DataField="spnumber" HeaderText="spnumber" SortExpression="spnumber"></asp:BoundField>
                            <%--<asp:BoundField DataField="spimage" HeaderText="spimage" SortExpression="spimage" Visible="false"></asp:BoundField>--%>
                            <asp:TemplateField HeaderText="Image">
                                <ItemTemplate>
                                    <asp:Image ID="Image1" ImageUrl='<%# "~/images/outlet/" + Eval("spimage") %>' AlternateText="..." Width="70px" Height="70px" runat="server" />

                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Image" Visible="false">
                                <ItemTemplate>
                                    <asp:Image ID="Image2" ImageUrl='<%# "~/images/outlet/" + Eval("spimg1") %>' AlternateText="..." Width="70px" Height="70px" runat="server" />

                                </ItemTemplate>
                            </asp:TemplateField>
                            
                            <asp:TemplateField HeaderText="Image" Visible="false">
                                <ItemTemplate>
                                    <asp:Image ID="Image3" ImageUrl='<%# "~/images/outlet/" + Eval("spimg2") %>' AlternateText="..." Width="70px" Height="70px" runat="server" />

                                </ItemTemplate>
                            </asp:TemplateField>
                            
                            <asp:TemplateField HeaderText="Image" Visible="false">
                                <ItemTemplate>
                                    <asp:Image ID="Image4" ImageUrl='<%# "~/images/outlet/" + Eval("spimg3") %>' AlternateText="..." Width="70px" Height="70px" runat="server" />

                                </ItemTemplate>
                            </asp:TemplateField>
                            
                            <asp:TemplateField HeaderText="Image" Visible="false">
                                <ItemTemplate>
                                    <asp:Image ID="Image5" ImageUrl='<%# "~/images/outlet/" + Eval("spimg4") %>' AlternateText="..." Width="70px" Height="70px" runat="server" />

                                </ItemTemplate>
                            </asp:TemplateField>
                            
                            <asp:TemplateField HeaderText="Image" Visible="false">
                                <ItemTemplate>
                                    <asp:Image ID="Image6" ImageUrl='<%# "~/images/outlet/" + Eval("spimg5") %>' AlternateText="..." Width="70px" Height="70px" runat="server" />

                                </ItemTemplate>
                            </asp:TemplateField>
                            
                            <asp:TemplateField HeaderText="Image" Visible="false">
                                <ItemTemplate>
                                    <asp:Image ID="Image7" ImageUrl='<%# "~/images/outlet/" + Eval("spimg6") %>' AlternateText="..." Width="70px" Height="70px" runat="server" />

                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Action">
                                <ItemTemplate>

                                    <asp:ImageButton ID="edit1" runat="server" ImageUrl="img/edit.png" OnClick="edit1_click" CausesValidation="false" title="Edit" />

                                    <asp:ImageButton ID="del" runat="server" ImageUrl="img/delete.png" CausesValidation="false" CommandArgument='<%# Eval("spid") %>' CommandName="del" OnClientClick="return confirm('Do You Want To Delete ?')" title="Delete" Width="32" />

                                </ItemTemplate>
                            </asp:TemplateField>

                        </Columns>
                    </asp:GridView>
                    <%--<asp:GridView ID="GridView2" runat="server" AutoGenerateColumns="False" DataKeyNames="spid" DataSourceID="SqlDataSource2" CssClass="table table-striped table-sm table-responsive-lg table table-hover table-fixed <%--table table-striped table-bordered table-sm">
                        <Columns>   
                            <asp:TemplateField HeaderText="Image">
                                <ItemTemplate>
                                    <asp:Image ID="Image1" ImageUrl='<%# "~/images/outlet/" + Eval("spimg1") %>' AlternateText="..." Width="70px" Height="70px" runat="server" />

                                </ItemTemplate>
                            </asp:TemplateField>
                            
                            <asp:TemplateField HeaderText="Image">
                                <ItemTemplate>
                                    <asp:Image ID="Image1" ImageUrl='<%# "~/images/outlet/" + Eval("spimg2") %>' AlternateText="..." Width="70px" Height="70px" runat="server" />

                                </ItemTemplate>
                            </asp:TemplateField>
                            
                            <asp:TemplateField HeaderText="Image">
                                <ItemTemplate>
                                    <asp:Image ID="Image1" ImageUrl='<%# "~/images/outlet/" + Eval("spimg3") %>' AlternateText="..." Width="70px" Height="70px" runat="server" />

                                </ItemTemplate>
                            </asp:TemplateField>
                            
                            <asp:TemplateField HeaderText="Image">
                                <ItemTemplate>
                                    <asp:Image ID="Image1" ImageUrl='<%# "~/images/outlet/" + Eval("spimg4") %>' AlternateText="..." Width="70px" Height="70px" runat="server" />

                                </ItemTemplate>
                            </asp:TemplateField>
                            
                            <asp:TemplateField HeaderText="Image">
                                <ItemTemplate>
                                    <asp:Image ID="Image1" ImageUrl='<%# "~/images/outlet/" + Eval("spimg5") %>' AlternateText="..." Width="70px" Height="70px" runat="server" />

                                </ItemTemplate>
                            </asp:TemplateField>
                            
                            <asp:TemplateField HeaderText="Image">
                                <ItemTemplate>
                                    <asp:Image ID="Image1" ImageUrl='<%# "~/images/outlet/" + Eval("spimg6") %>' AlternateText="..." Width="70px" Height="70px" runat="server" />

                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>--%>
                    <asp:SqlDataSource runat="server" ID="SqlDataSource2" ConnectionString='<%$ ConnectionStrings:data_stu2ConnectionString %>' SelectCommand="SELECT * FROM [Shop]" DeleteCommand="DELETE FROM [Shop] WHERE [spid] = @spid" InsertCommand="INSERT INTO [Shop] ([spname], [spcity], [spproducts], [spaddress], [spnumber], [spimage], [spimg1], [spimg2], [spimg3], [spimg4], [spimg5], [spimg6]) VALUES (@spname, @spcity, @spproducts, @spaddress, @spnumber, @spimage, @spimg1, @spimg2, @spimg3, @spimg4, @spimg5, @spimg6)" UpdateCommand="UPDATE [Shop] SET [spname] = @spname, [spcity] = @spcity, [spproducts] = @spproducts, [spaddress] = @spaddress, [spnumber] = @spnumber, [spimage] = @spimage, [spimg1] = @spimg1, [spimg2] = @spimg2, [spimg3] = @spimg3, [spimg4] = @spimg4, [spimg5] = @spimg5, [spimg6] = @spimg6 WHERE [spid] = @spid">
                        <DeleteParameters>
                            <asp:Parameter Name="spid" Type="Int32"></asp:Parameter>
                        </DeleteParameters>
                        <InsertParameters>
                            <asp:Parameter Name="spname" Type="String"></asp:Parameter>
                            <asp:Parameter Name="spcity" Type="String"></asp:Parameter>
                            <asp:Parameter Name="spproducts" Type="String"></asp:Parameter>
                            <asp:Parameter Name="spaddress" Type="String"></asp:Parameter>
                            <asp:Parameter Name="spnumber" Type="String"></asp:Parameter>
                            <asp:Parameter Name="spimage" Type="String"></asp:Parameter>
                            <asp:Parameter Name="spimg1" Type="String"></asp:Parameter>
                            <asp:Parameter Name="spimg2" Type="String"></asp:Parameter>
                            <asp:Parameter Name="spimg3" Type="String"></asp:Parameter>
                            <asp:Parameter Name="spimg4" Type="String"></asp:Parameter>
                            <asp:Parameter Name="spimg5" Type="String"></asp:Parameter>
                            <asp:Parameter Name="spimg6" Type="String"></asp:Parameter>
                        </InsertParameters>
                        <UpdateParameters>
                            <asp:Parameter Name="spname" Type="String"></asp:Parameter>
                            <asp:Parameter Name="spcity" Type="String"></asp:Parameter>
                            <asp:Parameter Name="spproducts" Type="String"></asp:Parameter>
                            <asp:Parameter Name="spaddress" Type="String"></asp:Parameter>
                            <asp:Parameter Name="spnumber" Type="String"></asp:Parameter>
                            <asp:Parameter Name="spimage" Type="String"></asp:Parameter>
                            <asp:Parameter Name="spimg1" Type="String"></asp:Parameter>
                            <asp:Parameter Name="spimg2" Type="String"></asp:Parameter>
                            <asp:Parameter Name="spimg3" Type="String"></asp:Parameter>
                            <asp:Parameter Name="spimg4" Type="String"></asp:Parameter>
                            <asp:Parameter Name="spimg5" Type="String"></asp:Parameter>
                            <asp:Parameter Name="spimg6" Type="String"></asp:Parameter>
                            <asp:Parameter Name="spid" Type="Int32"></asp:Parameter>
                        </UpdateParameters>
                    </asp:SqlDataSource>

                </div>
            </div>
        </div>

    <script>

        function toggle(source) {
            checkboxes = document.getElementsByName('check');
            for (var i = 0, n = checkboxes.length; i < n; i++) {
                checkboxes[i].checked = source.checked;
            }
        }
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
            document.getElementById("<%= sname.ClientID%>").value = "";
            document.getElementById("<%=scity.ClientID%>").value = "";
            document.getElementById("<%=sproduct.ClientID%>").value = "";
            document.getElementById("<%=saddress.ClientID%>").value = "";
            document.getElementById("<%=scnumber.ClientID%>").value = "";

        }
    </script>

</asp:Content>

