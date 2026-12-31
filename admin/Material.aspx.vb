
Partial Class Material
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

            Dim ds As New Data.DataSet
            ds = d.getData("select matid from Material where matname='" & mname.Text & "'")

            If ds.Tables(0).Rows.Count > 0 Then
                f = 1
            End If


            If f = 0 Then

                Dim fname As String = Now.Ticks & "_" & matimage.PostedFile.FileName

                'insert

                If matimage.HasFile Then
                    matimage.SaveAs(Server.MapPath("~/images/materials/" & fname))
                    SqlDataSource4.InsertParameters("matname").DefaultValue = mname.Text
                    SqlDataSource4.InsertParameters("matprice").DefaultValue = matprice.Text
                    SqlDataSource4.InsertParameters("matimage").DefaultValue = fname
                    SqlDataSource4.InsertParameters("proid").DefaultValue = pid.SelectedValue

                    SqlDataSource4.Insert()
                    GridView1.DataBind()
                    Clear()
                End If


            Else
                mat_lbl.Text = "The Material is Already Added"
                mat_lbl.ForeColor = Drawing.Color.Red
                mname.Focus()
            End If

        Else
            'upadte'
            Dim fname As String = img_name.Text
            If matimage.HasFile Then
                If System.IO.File.Exists(Server.MapPath("~/images/materials/" & img_name.Text)) Then
                    System.IO.File.Delete(Server.MapPath("~/images/materials/" & img_name.Text))
                End If
                fname = Now.Ticks & "_" & matimage.PostedFile.FileName
                matimage.SaveAs(Server.MapPath("~/images/materials/" & fname))
            End If
            SqlDataSource4.UpdateParameters("matid").DefaultValue = matid.Value
            SqlDataSource4.UpdateParameters("matname").DefaultValue = mname.Text
            SqlDataSource4.UpdateParameters("matimage").DefaultValue = fname
            SqlDataSource4.UpdateParameters("matprice").DefaultValue = matprice.Text
            SqlDataSource4.UpdateParameters("proid").DefaultValue = pid.SelectedValue

            SqlDataSource4.Update()
            GridView1.DataBind()
            Clear()
        End If

    End Sub

    Public Sub edit1_click(Sender As Object, e As EventArgs)
        Dim gvRow As GridViewRow = CType(CType(Sender, Control).Parent.Parent, GridViewRow)
        Dim index As Integer = gvRow.RowIndex
        matid.Value = GridView1.Rows(index).Cells(0).Text
        mname.Text = GridView1.Rows(index).Cells(1).Text
        matprice.Text = GridView1.Rows(index).Cells(2).Text
        img_name.Text = GridView1.Rows(index).Cells(3).Text
        pid.SelectedValue = GridView1.Rows(index).Cells(4).Text
        Session("Flag") = 1
        'modalpopextender1.show
    End Sub
    Public Sub Clear()
        mname.Text = ""
        Session("Flag") = 0

    End Sub
    Private Sub GriView1_RowCommand(Sender As Object, e As GridViewCommandEventArgs) Handles GridView1.RowCommand
        If e.CommandName = "del" Then

            Dim gvr As GridViewRow = CType((CType(e.CommandSource, ImageButton)).NamingContainer, GridViewRow)
            Dim index As Integer = gvr.RowIndex

            If System.IO.File.Exists(Server.MapPath("~/images/materials/" & GridView1.Rows(index).Cells(3).Text)) Then

                System.IO.File.Delete(Server.MapPath("~/images/materials/" & GridView1.Rows(index).Cells(3).Text))
            End If


            SqlDataSource4.DeleteParameters("matid").DefaultValue = e.CommandArgument
            SqlDataSource4.Delete()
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
