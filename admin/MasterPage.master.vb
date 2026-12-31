
Partial Class MasterPage
    Inherits System.Web.UI.MasterPage

    Private Sub MasterPage_Load(sender As Object, e As EventArgs) Handles Me.Load
        If Session("in") <> 0 Then
        Else
            Response.Redirect("login.aspx")
        End If
    End Sub


    Private Sub logout_Click(sender As Object, e As EventArgs) Handles logout.Click
        Session.Abandon()
        Response.Redirect("login.aspx")
    End Sub
End Class

