
Partial Class admin_Material_Design
    Inherits System.Web.UI.Page
    Private Sub Material_Design_load(sender As Object, e As EventArgs) Handles Me.Load
        If Not Page.IsPostBack Then
            Session.Add("Flag", 0)
        End If
    End Sub

    Private Sub submit_Click(sender As Object, e As EventArgs) Handles submit.Click
        If Session("Flag") = 0 Then

            Dim f As Integer
            Dim d As New dao
            Dim ds As New Data.DataSet
            ds = d.getData("select desid from Material_Design where desname='" & dname.Text & "'")

            If ds.Tables(0).Rows.Count > 0 Then
                f = 1
            End If
            'insert'
            If f = 0 Then

                Dim fname As String = Now.Ticks & "_" & dimg.PostedFile.FileName

                If dimg.HasFile Then
                    dimg.SaveAs(Server.MapPath("image/Material_design/" & fname))
                    SqlDataSource1.InsertParameters("desname").DefaultValue = dname.Text
                    SqlDataSource1.InsertParameters("desimage").DefaultValue = fname
                    SqlDataSource1.Insert()
                    GridView1.DataBind()
                    Clear()
                End If
            Else
                des_lbl.Text = "The Material Design is Already Added"
                des_lbl.ForeColor = Drawing.Color.Red
                dname.Focus()
            End If
        Else
            'upadte'
            Dim fname As String = img_name.Text
            If dimg.HasFile Then
                If System.IO.File.Exists(Server.MapPath("image/Material_design/" & img_name.Text)) Then
                    System.IO.File.Delete(Server.MapPath("image/Material_design/" & img_name.Text))
                End If
                fname = Now.Ticks & "_" & dimg.PostedFile.FileName
                dimg.SaveAs(Server.MapPath("image/Material_design/" & fname))
            End If
            SqlDataSource1.UpdateParameters("desid").DefaultValue = desid.Value
            SqlDataSource1.UpdateParameters("desname").DefaultValue = dname.Text
            SqlDataSource1.UpdateParameters("desimage").DefaultValue = fname
            SqlDataSource1.Update()
            GridView1.DataBind()
            Clear()
        End If

    End Sub

    Public Sub edit1_click(Sender As Object, e As EventArgs)
        Dim gvRow As GridViewRow = CType(CType(Sender, Control).Parent.Parent, GridViewRow)
        Dim index As Integer = gvRow.RowIndex
        desid.Value = GridView1.Rows(index).Cells(0).Text
        dname.Text = GridView1.Rows(index).Cells(1).Text
        img_name.Text = GridView1.Rows(index).Cells(2).Text
        Session("Flag") = 1
    End Sub

    Public Sub Clear()
        Session("Flag") = 0
        dname.Text = ""
    End Sub
    Private Sub GriView1_RowCommand(Sender As Object, e As GridViewCommandEventArgs) Handles GridView1.RowCommand
        If e.CommandName = "del" Then
            SqlDataSource1.DeleteParameters("desid").DefaultValue = e.CommandArgument
            SqlDataSource1.Delete()
            GridView1.DataBind()
        End If
    End Sub

    Private Sub GridView1_PreRender(sender As Object, e As EventArgs) Handles GridView1.PreRender
        Try
            GridView1.UseAccessibleHeader = True
            GridView1.HeaderRow.TableSection = TableRowSection.TableHeader
        Catch ex As Exception
            MsgBox(ex.Message)
        End Try
    End Sub

    Private Sub GridView1_RowDataBound(sender As Object, e As GridViewRowEventArgs) Handles GridView1.RowDataBound
        If (e.Row.RowType = DataControlRowType.Header) Then
            e.Row.TableSection = TableRowSection.TableHeader
        End If
    End Sub
End Class
