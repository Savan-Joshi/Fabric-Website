
Partial Class admin_Slider
    Inherits System.Web.UI.Page
    Private Sub login_master_load(sender As Object, e As EventArgs) Handles Me.Load
        If Not Page.IsPostBack Then
            Session.Add("Flag", 0)
        End If
    End Sub

    Private Sub submit_Click(sender As Object, e As EventArgs) Handles submit.Click
        If Session("Flag") = 0 Then

            Dim f As Integer
            Dim d As New dao
            If f = 0 Then

                Dim fname As String = Now.Ticks & "_" & simg.PostedFile.FileName

                If simg.HasFile Then
                    simg.SaveAs(Server.MapPath("/images/slider/" & fname))
                    SqlDataSource4.InsertParameters("slimage").DefaultValue = fname
                    SqlDataSource4.InsertParameters("sltext").DefaultValue = stext.Text
                    SqlDataSource4.InsertParameters("sldesc").DefaultValue = sdesc.Text
                    SqlDataSource4.Insert()
                    GridView1.DataBind()
                    Clear()
                End If
            End If

        Else
            Dim fname As String = img_name.Text
            If simg.HasFile Then
                If System.IO.File.Exists(Server.MapPath("/images/slider/" & img_name.Text)) Then
                    System.IO.File.Delete(Server.MapPath("/images/slider/" & img_name.Text))
                End If
                fname = Now.Ticks & "_" & simg.PostedFile.FileName
                simg.SaveAs(Server.MapPath("/images/slider/" & fname))
            End If
            SqlDataSource4.UpdateParameters("slid").DefaultValue = slid.Value
            SqlDataSource4.UpdateParameters("slimage").DefaultValue = fname
            SqlDataSource4.UpdateParameters("sltext").DefaultValue = stext.Text
            SqlDataSource4.UpdateParameters("sldesc").DefaultValue = sdesc.Text
            SqlDataSource4.Update()
            GridView1.DataBind()
            Clear()
        End If

    End Sub

    Public Sub edit1_click(Sender As Object, e As EventArgs)
        Dim gvRow As GridViewRow = CType(CType(Sender, Control).Parent.Parent, GridViewRow)
        Dim index As Integer = gvRow.RowIndex
        slid.Value = GridView1.Rows(index).Cells(0).Text
        stext.Text = GridView1.Rows(index).Cells(2).Text
        img_name.Text = GridView1.Rows(index).Cells(1).Text
        Session("Flag") = 1
    End Sub

    Public Sub Clear()
        sdesc.Text = ""
        stext.Text = ""
    End Sub
    Private Sub GriView1_RowCommand(Sender As Object, e As GridViewCommandEventArgs) Handles GridView1.RowCommand
        If e.CommandName = "del" Then

            Dim gvr As GridViewRow = CType((CType(e.CommandSource, ImageButton)).NamingContainer, GridViewRow)
            Dim index As Integer = gvr.RowIndex

            If System.IO.File.Exists(Server.MapPath("/images/slider/" & GridView1.Rows(index).Cells(1).Text)) Then
                System.IO.File.Delete(Server.MapPath("/images/slider/" & GridView1.Rows(index).Cells(1).Text))
            End If

            SqlDataSource4.DeleteParameters("slid").DefaultValue = e.CommandArgument
            SqlDataSource4.Delete()
            GridView1.DataBind()
        End If
    End Sub
End Class
