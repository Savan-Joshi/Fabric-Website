Partial Class Review
    Inherits System.Web.UI.Page

    Private Sub Review_load(sender As Object, e As EventArgs) Handles Me.Load
        If Not Page.IsPostBack Then
            Session.Add("Flag", 0)
        End If
    End Sub

    Private Sub submit_Click(sender As Object, e As EventArgs) Handles submit.Click
        If Session("Flag") = 0 Then
            'insert'
            sqldatasource1.InsertParameters("uname").DefaultValue = uname.Text
            sqldatasource1.InsertParameters("revtext").DefaultValue = revtext.Text
            sqldatasource1.Insert()
            sqldatasource1.DataBind()
            Clear()
        End If
    End Sub
    Public Sub Clear()
        Session("Flag") = 0
        uname.Text = ""
        revtext.Text = ""
    End Sub
End Class