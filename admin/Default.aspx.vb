
Partial Class _Default

    Inherits System.Web.UI.Page
    Private Sub submit(sender As Object, e As EventArgs)
        SqlDataSource4.UpdateParameters("show").DefaultValue = 1
        SqlDataSource4.Update()
        GridView1.DataBind()
    End Sub
    Private Sub _Default_Load(sender As Object, e As EventArgs) Handles Me.Load
        Dim cnt1 As Integer
        Dim cnt2 As Integer
        Dim cnt3 As Integer
        Dim cnt4 As Integer
        Dim d As New dao

        Dim ds As New Data.DataSet
        Dim ds1 As New Data.DataSet
        Dim ds2 As New Data.DataSet
        Dim ds3 As New Data.DataSet
        ds = d.getData("select proid from Products_Category")
        ds1 = d.getData("select matid from Material")
        ds2 = d.getData("select spid from Shop")
        ds3 = d.getData("select spkid from Shopkeeper")
        cnt1 = ds.Tables(0).Rows.Count
        cnt2 = ds1.Tables(0).Rows.Count
        cnt3 = ds2.Tables(0).Rows.Count
        cnt4 = ds3.Tables(0).Rows.Count
        pro.Text = cnt1
        mat.Text = cnt2
        sp.Text = cnt3
        spk.Text = cnt4
    End Sub

    'Private Sub Repeater1_ItemCommand(source As Object, e As RepeaterCommandEventArgs) Handles Repeater1.ItemCommand
    '    Dim d As New dao
    '    Label1.Text = e.CommandName
    '    Dim ds As New Data.DataSet
    '    ds = d.getData("select * from Review where reid='" & e.CommandArgument & "'")

    '    If ds.Tables(0).Rows(0).Item("show") = "Show" Then
    '        SqlDataSource1.UpdateParameters("reid").DefaultValue = e.CommandArgument
    '        SqlDataSource1.UpdateParameters("show").DefaultValue = "Hide"
    '    Else
    '        SqlDataSource1.UpdateParameters("reid").DefaultValue = e.CommandArgument
    '        SqlDataSource1.UpdateParameters("show").DefaultValue = "Show"
    '    End If

    '    SqlDataSource1.Update()
    'End Sub

    'Private Sub Repeater_ItemCommand(source As Object, e As RepeaterCommandEventArgs) Handles Repeater1.ItemCommand
    '    Dim d As New dao

    '    Dim ds As New Data.DataSet
    '    ds = d.getData("select reid from Review where reid='" & e.CommandArgument & "'")

    '    If ds.Tables(0).Rows(0).Item("show") = "Show" Then
    '        SqlDataSource1.UpdateParameters("reid").DefaultValue = e.CommandArgument
    '        SqlDataSource1.UpdateParameters("show").DefaultValue = "Hide"
    '    Else
    '        SqlDataSource1.UpdateParameters("reid").DefaultValue = e.CommandArgument
    '        SqlDataSource1.UpdateParameters("show").DefaultValue = "Show"
    '    End If

    'End Sub
End Class
