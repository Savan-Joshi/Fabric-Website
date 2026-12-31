
Partial Class Outlet_Owner
    Inherits System.Web.UI.Page

    Private Sub Repeater1_ItemCommand(source As Object, e As RepeaterCommandEventArgs) Handles Repeater1.ItemCommand
        If e.CommandArgument <> "" Then
            Session("spid") = e.CommandArgument
            Dim d As New dao
            Dim ds As New Data.DataSet
            ds = d.getData("select spid from Shop where spid='" & e.CommandArgument & "'")

            If ds.Tables(0).Rows.Count <> 0 Then
                Session("spid") = ds.Tables(0).Rows(0).Item("spid")
            End If
            'Response.Redirect("Outlet_Owner.aspx")
        End If
    End Sub

    Private Sub Outlet_Owner_Load(sender As Object, e As EventArgs) Handles Me.Load
        Label1.Text = Session("spid")
    End Sub
End Class
