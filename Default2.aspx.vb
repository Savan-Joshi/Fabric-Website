
Partial Class Default2
    Inherits System.Web.UI.Page
    Private Sub Repeater1_ItemCommand(source As Object, e As RepeaterCommandEventArgs) Handles Repeater1.ItemCommand
        If e.CommandArgument <> "" Then
            Session("proid") = e.CommandArgument
            Dim d As New dao
            Dim ds As New Data.DataSet
            ds = d.getData("select proid from Products_Category where proid='" & e.CommandArgument & "'")

            If ds.Tables(0).Rows.Count <> 0 Then
                Session("proid") = ds.Tables(0).Rows(0).Item("proid")
            End If
            'Response.Redirect("Default3.aspx")
        End If
    End Sub

    Private Sub default2_Load(sender As Object, e As EventArgs) Handles Label1.Load
        Label1.Text = Session("proid")
    End Sub

    Private Sub Repeater2_ItemCommand(source As Object, e As RepeaterCommandEventArgs) Handles Repeater2.ItemCommand
        If e.CommandArgument <> "" Then
            Session("proid") = e.CommandArgument
            Dim d As New dao
            Dim ds As New Data.DataSet
            ds = d.getData("select proid from Products_Category where proid='" & e.CommandArgument & "'")

            If ds.Tables(0).Rows.Count <> 0 Then
                Session("proid") = ds.Tables(0).Rows(0).Item("proid")
            End If
            Response.Redirect("Default2.aspx")
        End If
    End Sub
End Class
