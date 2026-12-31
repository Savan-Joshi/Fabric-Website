
Partial Class _Default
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
            Response.Redirect("Default2.aspx")
        End If
    End Sub
End Class
