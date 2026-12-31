
Partial Class Admin_Master
    Inherits System.Web.UI.Page
    Private Sub Admin_Master_load(sender As Object, e As EventArgs) Handles Me.Load
        If Not Page.IsPostBack Then
            Session.Add("Flag", 0)
        End If
    End Sub

    Private Sub submit_Click(sender As Object, e As EventArgs) Handles submit.Click
        If Session("Flag") = 0 Then

            Dim f As Integer
            Dim d As New dao

            Dim ds As New Data.DataSet
            ds = d.getData("select uid from Admin_Master where uname='" & uname.Text & "'")

            If ds.Tables(0).Rows.Count > 0 Then
                f = 1

            End If

            If f = 0 Then

                'insert'
                SqlDataSource1.InsertParameters("uname").DefaultValue = uname.Text
                SqlDataSource1.InsertParameters("upass").DefaultValue = upass.Text

                SqlDataSource1.Insert()
                GridView1.DataBind()
                Clear()

            Else
                usr_lbl.Text = "The Admin is Already Registerd..!"
                usr_lbl.ForeColor = Drawing.Color.Red
                uname.Focus()
            End If


        Else
            'upadte'
            SqlDataSource1.UpdateParameters("uname").DefaultValue = uname.Text
            SqlDataSource1.UpdateParameters("upass").DefaultValue = upass.Text
            SqlDataSource1.UpdateParameters("uid").DefaultValue = uid.Value
            SqlDataSource1.Update()
            GridView1.DataBind()
            Clear()
        End If

    End Sub

    Public Sub edit1_click(Sender As Object, e As EventArgs)
        Dim gvRow As GridViewRow = CType(CType(Sender, Control).Parent.Parent, GridViewRow)
        Dim index As Integer = gvRow.RowIndex

        uid.Value = GridView1.Rows(index).Cells(0).Text
        uname.Text = GridView1.Rows(index).Cells(1).Text
        upass.Text = GridView1.Rows(index).Cells(2).Text
        ucpass.Text = GridView1.Rows(index).Cells(2).Text

        Session("Flag") = 1
    End Sub
    Public Sub close1(sender As Object, e As EventArgs)
        Clear()
    End Sub
    Public Sub Clear()
        Session("Flag") = 0
        uid.Value = ""
        uname.Text = ""
        upass.Text = ""
        ucpass.Text = ""

    End Sub
    Private Sub GriView1_RowCommand(Sender As Object, e As GridViewCommandEventArgs) Handles GridView1.RowCommand
        If e.CommandName = "del" Then
            SqlDataSource1.DeleteParameters("uid").DefaultValue = e.CommandArgument
            SqlDataSource1.Delete()
            GridView1.DataBind()
        End If
    End Sub

End Class
