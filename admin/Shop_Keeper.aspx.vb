
Partial Class Shop_Keeper
    Inherits System.Web.UI.Page
    Private Sub shop_keeper_load(sender As Object, e As EventArgs) Handles Me.Load
        If Not Page.IsPostBack Then
            Session.Add("Flag", 0)
        End If
    End Sub

    Private Sub submit_Click(sender As Object, e As EventArgs) Handles submit.Click
        If Session("Flag") = 0 Then
            'insert'
            SqlDataSource1.InsertParameters("spkname").DefaultValue = spkname.Text
            SqlDataSource1.InsertParameters("spkemail").DefaultValue = spkemail.Text
            SqlDataSource1.InsertParameters("spkmob").DefaultValue = spkmob.Text
            SqlDataSource1.InsertParameters("spkjoin").DefaultValue = spkjoin.Text
            SqlDataSource1.InsertParameters("spid").DefaultValue = spname.SelectedValue
            SqlDataSource1.Insert()
            GridView1.DataBind()
            Clear()

        Else
            'upadte'
            SqlDataSource1.UpdateParameters("spkid").DefaultValue = spkid.Value
            SqlDataSource1.UpdateParameters("spkname").DefaultValue = spkname.Text
            SqlDataSource1.UpdateParameters("spkemail").DefaultValue = spkemail.Text
            SqlDataSource1.UpdateParameters("spkmob").DefaultValue = spkmob.Text
            SqlDataSource1.UpdateParameters("spkjoin").DefaultValue = spkjoin.Text
            SqlDataSource1.UpdateParameters("spid").DefaultValue = spname.SelectedValue

            SqlDataSource1.Update()
            GridView1.DataBind()
            Clear()
        End If

    End Sub

    Public Sub edit1_click(Sender As Object, e As EventArgs)
        Dim gvRow As GridViewRow = CType(CType(Sender, Control).Parent.Parent, GridViewRow)
        Dim index As Integer = gvRow.RowIndex
        spkid.Value = GridView1.Rows(index).Cells(0).Text
        spkname.Text = GridView1.Rows(index).Cells(1).Text
        spkemail.Text = GridView1.Rows(index).Cells(2).Text
        spkmob.Text = GridView1.Rows(index).Cells(3).Text
        spkjoin.Text = GridView1.Rows(index).Cells(4).Text
        spname.SelectedValue = GridView1.Rows(index).Cells(5).Text
        Session("Flag") = 1
    End Sub
    Public Sub Clear()
        Session("Flag") = 0
        spname.SelectedIndex = 0
        spkname.Text = ""
        spkemail.Text = ""
        spkmob.Text = ""
        spkjoin.Text = ""
    End Sub
    Private Sub GriView1_RowCommand(Sender As Object, e As GridViewCommandEventArgs) Handles GridView1.RowCommand
        If e.CommandName = "del" Then
            SqlDataSource1.DeleteParameters("spkid").DefaultValue = e.CommandArgument
            SqlDataSource1.Delete()
            GridView1.DataBind()
        End If
    End Sub

    Private Sub GridView1_PreRender(sender As Object, e As EventArgs) Handles GridView1.PreRender
        Try
            GridView1.UseAccessibleHeader = True
            GridView1.HeaderRow.TableSection = TableRowSection.TableHeader
        Catch ex As Exception

        End Try
    End Sub

    Private Sub GridView1_RowDataBound(sender As Object, e As GridViewRowEventArgs) Handles GridView1.RowDataBound
        If (e.Row.RowType = DataControlRowType.Header) Then
            e.Row.TableSection = TableRowSection.TableHeader
        End If
    End Sub
    'Public Sub SetTodaysDateToCompareValidators()
    '    Dim datef As String = "YYYY-MM-DD"
    '    Dim today As String = DateTime.Today.ToString(datef)
    '    CompareValidator1.ValueToCompare = today
    'End Sub
End Class
