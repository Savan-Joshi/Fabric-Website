
Partial Class User_Master
    Inherits System.Web.UI.Page

    Private Sub User_Master_load(sender As Object, e As EventArgs) Handles Me.Load
        If Not Page.IsPostBack Then
            Session.Add("Flag", 0)
        End If
    End Sub

    Private Sub submit_Click(sender As Object, e As EventArgs) Handles submit.Click
        If Session("Flag") = 0 Then

            Dim f As Integer
            Dim d As New dao

            Dim ds As New Data.DataSet
            ds = d.getData("select upid from User_Master where uname='" & uname.Text & "'")

            If ds.Tables(0).Rows.Count > 0 Then
                f = 1

            End If

            If f = 0 Then

                'insert'

                SqlDataSource1.InsertParameters("fname").DefaultValue = fname.Text
                SqlDataSource1.InsertParameters("lname").DefaultValue = lname.Text
                SqlDataSource1.InsertParameters("email").DefaultValue = email.Text
                SqlDataSource1.InsertParameters("mob").DefaultValue = mob.Text
                SqlDataSource1.InsertParameters("uname").DefaultValue = uname.Text
                SqlDataSource1.InsertParameters("upass").DefaultValue = upass.Text

                SqlDataSource1.Insert()
                GridView1.DataBind()
                Clear()

            Else
                usr_lbl.Text = "The Username is Already Registerd..!"
                usr_lbl.ForeColor = Drawing.Color.Red
                uname.Focus()
            End If


        Else
            'upadte'
            SqlDataSource1.UpdateParameters("fname").DefaultValue = uname.Text
            SqlDataSource1.UpdateParameters("lname").DefaultValue = uname.Text
            SqlDataSource1.UpdateParameters("email").DefaultValue = email.Text
            SqlDataSource1.UpdateParameters("mob").DefaultValue = mob.Text
            SqlDataSource1.UpdateParameters("uname").DefaultValue = uname.Text
            SqlDataSource1.UpdateParameters("upass").DefaultValue = upass.Text
            SqlDataSource1.UpdateParameters("upid").DefaultValue = upid.Value
            SqlDataSource1.Update()
            GridView1.DataBind()
            Clear()
        End If

    End Sub

    Public Sub edit1_click(Sender As Object, e As EventArgs)
        Dim gvRow As GridViewRow = CType(CType(Sender, Control).Parent.Parent, GridViewRow)
        Dim index As Integer = gvRow.RowIndex

        upid.Value = GridView1.Rows(index).Cells(0).Text
        fname.Text = GridView1.Rows(index).Cells(1).Text
        lname.Text = GridView1.Rows(index).Cells(2).Text
        email.Text = GridView1.Rows(index).Cells(3).Text
        mob.Text = GridView1.Rows(index).Cells(4).Text
        upass.Text = GridView1.Rows(index).Cells(5).Text
        ucpass.Text = GridView1.Rows(index).Cells(5).Text

        Session("Flag") = 1
    End Sub
    Public Sub Clear()
        Session("Flag") = 0
        upid.Value = ""
        uname.Text = ""
        upass.Text = ""
        ucpass.Text = ""

    End Sub
    Private Sub GriView1_RowCommand(Sender As Object, e As GridViewCommandEventArgs) Handles GridView1.RowCommand
        If e.CommandName = "del" Then
            SqlDataSource1.DeleteParameters("upid").DefaultValue = e.CommandArgument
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
End Class
