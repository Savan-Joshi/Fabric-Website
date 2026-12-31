<%@ Page Title="" Language="VB" MasterPageFile="~/admin/MasterPage.master" AutoEventWireup="false" CodeFile="Slider.aspx.vb" Inherits="admin_Slider" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <!-- Include the necessary CSS styles for DataTables and Bootstrap -->
    <link href="https://cdn.datatables.net/1.11.3/css/dataTables.bootstrap4.min.css" rel="stylesheet">

    <!-- Include the necessary JavaScript files for jQuery, DataTables, and Bootstrap -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.datatables.net/1.11.3/js/jquery.dataTables.min.js"></script>
    <script src="https://cdn.datatables.net/1.11.3/js/dataTables.bootstrap4.min.js"></script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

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
            document.getElementById("<%= stext.ClientID%>").Text = "";
            document.getElementById("<%=simg.ClientID%>").value = "";
            document.getElementById("<%=sdesc.ClientID%>").Text = "";

        }
    </script>

    <section class="forms">
        <div class="container-fluid">
            <div class="row">
                <!-- Form Section -->
                <div class="col-lg-12">
                    <div class="card">
                        <div class="card-header d-flex align-items-center">
                            <h3 class="h4">Slider Form</h3>
                        </div>
                        <div class="card-body">
                            <p>Enter Below Details To Slider image</p>
                                        <div class="form-group">
                                            <label class="form-control-label">Slider Image</label>
                                            <asp:FileUpload ID="simg" runat="server" CssClass="form-control" accept="images/*" />
                                             <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ErrorMessage="Please Choose Image" ForeColor="Red" ControlToValidate="simg"></asp:RequiredFieldValidator>
                                            <asp:Label ID="img_name" runat="server" Text=""></asp:Label>
                                        </div>


                                        <div class="form-group">
                                            <label class="form-control-label">Slider Text</label>
                                            <asp:TextBox ID="stext" runat="server" class="form-control"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ErrorMessage="Please Enter Valid Text" ForeColor="Red" ControlToValidate="stext"></asp:RequiredFieldValidator>
                                        </div>
                                        
                                        <div class="form-group">
                                            <label class="form-control-label">Slider Description</label>
                                            <asp:TextBox ID="sdesc" runat="server" class="form-control"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Please Enter Valid Description" ForeColor="Red" ControlToValidate="sdesc"></asp:RequiredFieldValidator>
                                        </div>  
                                    <asp:HiddenField ID="slid" runat="server" />
                                     <div class="form-group">
                                        <asp:Button ID="close" runat="server" Text="Clear" data-dismiss="modal" class="btn btn-secondary" CausesValidation="false" OnClientClick="clear1()" />
                                        <asp:Button ID="submit" runat="server" Text="Submit" class="btn btn-primary" />
                                    </div>
                                    </div>
                        </div>
                    </div>
                </div>
            </div>
        <div class="col-lg-12">
                  <div class="card">
                    <div class="card-close">
                      <div class="dropdown">
                        <button type="button" id="closeCard4" data-toggle="dropdown" aria-haspopup="true" aria-expanded="false" class="dropdown-toggle"><i class="fa fa-ellipsis-v"></i></button>
                        <div aria-labelledby="closeCard4" class="dropdown-menu dropdown-menu-right has-shadow"><a href="#" class="dropdown-item remove"> <i class="fa fa-times"></i>Close</a><a href="#" class="dropdown-item edit"> <i class="fa fa-gear"></i>Edit</a></div>
                      </div>
                    </div>
                    <div class="card-header d-flex align-items-center">
                      <h3 class="h4">Slider Table</h3>
                    </div>
                    <div class="container-fluid">
                      
                        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="slid" DataSourceID="SqlDataSource4" CssClass="table table-striped table-sm table-responsive-lg">
            <Columns>
                <asp:BoundField DataField="slid" HeaderText="slid" ReadOnly="True" InsertVisible="False" SortExpression="slid"></asp:BoundField>
                <%--<asp:BoundField DataField="slimage" HeaderText="slimage" SortExpression="slimage"></asp:BoundField>--%>
                <asp:TemplateField headerText="Image">
                    <ItemTemplate>
                        <asp:Image ID="image1" ImageUrl='<%# "/images/slider/" + Eval("slimage") %>' runat="server" Width="50px" Height="50px" alternateText="Invalid Image"></asp:Image>
                    </ItemTemplate>    
                </asp:TemplateField>
                <asp:BoundField DataField="sltext" HeaderText="sltext" SortExpression="sltext"></asp:BoundField>
                <asp:BoundField DataField="sldesc" HeaderText="sldesc" SortExpression="sldesc"></asp:BoundField>
                <asp:TemplateField HeaderText="Action">
                                <ItemTemplate>
                                    <asp:Imagebutton runat="server" id="edit1" OnClick="edit1_click" ImageUrl="img/edit.png" Width="25px" Height="25px">
                                    </asp:Imagebutton>
                                    <asp:ImageButton ID="del" runat="server"  ImageUrl="img/delete.png" CausesValidation="false" CommandArgument='<%# Eval("slid") %>' CommandName="del" OnClientClick="return confirm('Do You Want To Delete ?')" title="Delete" Width="32">
                                    </asp:Imagebutton>
                                </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
                        <asp:SqlDataSource runat="server" ID="SqlDataSource4" ConnectionString='<%$ ConnectionStrings:data_stu2ConnectionString %>' SelectCommand="SELECT * FROM [Slider]" DeleteCommand="DELETE FROM [Slider] WHERE [slid] = @slid" InsertCommand="INSERT INTO [Slider] ([slimage], [sltext], [sldesc]) VALUES (@slimage, @sltext, @sldesc)" UpdateCommand="UPDATE [Slider] SET [slimage] = @slimage, [sltext] = @sltext, [sldesc] = @sldesc WHERE [slid] = @slid">
                            <DeleteParameters>
                                <asp:Parameter Name="slid" Type="Int32"></asp:Parameter>
                            </DeleteParameters>
                            <InsertParameters>
                                <asp:Parameter Name="slimage" Type="String"></asp:Parameter>
                                <asp:Parameter Name="sltext" Type="String"></asp:Parameter>
                                <asp:Parameter Name="sldesc" Type="String"></asp:Parameter>
                            </InsertParameters>
                            <UpdateParameters>
                                <asp:Parameter Name="slimage" Type="String"></asp:Parameter>
                                <asp:Parameter Name="sltext" Type="String"></asp:Parameter>
                                <asp:Parameter Name="sldesc" Type="String"></asp:Parameter>
                                <asp:Parameter Name="slid" Type="Int32"></asp:Parameter>
            </UpdateParameters>
        </asp:SqlDataSource>
        
    </div>
                  </div>
                </div>    

     </section>
</asp:Content>

