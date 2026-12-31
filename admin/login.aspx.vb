
Partial Class login
    Inherits System.Web.UI.Page

    Private Sub login_Click(sender As Object, e As EventArgs) Handles login.Click
        Dim d As New dao
        Dim ds As New Data.DataSet
        ds = d.getData("select * from Admin_Master where uname='" & uname.Value & "' and upass='" & upass.Value & "'")
        If ds.Tables(0).Rows.Count > 0 Then
            Session("uname") = uname.Value
            Session("in") = 1
            Response.Redirect("Default.aspx")
        Else
            uname.Value = ""
            lblmsg.Text = "Entry Denied..!"
            lblmsg.ForeColor = Drawing.Color.Red
            uname.Focus()
        End If
    End Sub

    Private Sub login_Load(sender As Object, e As EventArgs) Handles Me.Load
        uname.Focus()
    End Sub
End Class
