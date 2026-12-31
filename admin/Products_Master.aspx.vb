Partial Class Products_Master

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
            ds = d.getData("select proid from Products_Category where proname='" & pname.Text & "'")

            If ds.Tables(0).Rows.Count > 0 Then
                f = 1
            End If


            If f = 0 Then

                Dim fname As String = Now.Ticks & "_" & pimg.PostedFile.FileName

                'insert

                If pimg.HasFile Then
                    pimg.SaveAs(Server.MapPath("~/images/products/" & fname))
                    SqlDataSource4.InsertParameters("proname").DefaultValue = pname.Text
                    SqlDataSource4.InsertParameters("proimage").DefaultValue = fname
                    SqlDataSource4.InsertParameters("prodes").DefaultValue = pdes.Text

                    SqlDataSource4.Insert()
                    GridView1.DataBind()
                    Clear()
                End If


            Else
                pro_lbl.Text = "The Product is Already Added"
                pro_lbl.ForeColor = Drawing.Color.Red
                pname.Focus()
            End If

        Else
            'upadte'
            Dim fname As String = img_name.Text
            If pimg.HasFile Then
                If System.IO.File.Exists(Server.MapPath("~/images/products/" & img_name.Text)) Then
                    System.IO.File.Delete(Server.MapPath("~/images/products/" & img_name.Text))
                End If
                fname = Now.Ticks & "_" & pimg.PostedFile.FileName
                pimg.SaveAs(Server.MapPath("~/images/products/" & fname))
            End If
            SqlDataSource4.UpdateParameters("proid").DefaultValue = proid.Value
            SqlDataSource4.UpdateParameters("proname").DefaultValue = pname.Text
            SqlDataSource4.UpdateParameters("proimage").DefaultValue = fname
            SqlDataSource4.UpdateParameters("prodes").DefaultValue = pdes.Text

            SqlDataSource4.Update()
            GridView1.DataBind()
            Clear()
        End If

    End Sub


    Public Sub edit1_click(Sender As Object, e As EventArgs)
        Dim gvRow As GridViewRow = CType(CType(Sender, Control).Parent.Parent, GridViewRow)
        Dim index As Integer = gvRow.RowIndex

        'ImageButton edit1 = (ImageButton)e.Row.Cells[0].FindControl("edit1")
        'ScriptManager1.RegisterPostBackControl(edit1)

        proid.Value = GridView1.Rows(index).Cells(0).Text
        pname.Text = GridView1.Rows(index).Cells(1).Text
        img_name.Text = GridView1.Rows(index).Cells(2).Text
        pdes.Text = GridView1.Rows(index).Cells(3).Text
        Session("Flag") = 1
    End Sub

    Public Sub Clear()
        pname.Text = ""
        Session("Flag") = 0

    End Sub
    Private Sub GriView1_RowCommand(Sender As Object, e As GridViewCommandEventArgs) Handles GridView1.RowCommand
        If e.CommandName = "del" Then

            Dim gvr As GridViewRow = CType((CType(e.CommandSource, ImageButton)).NamingContainer, GridViewRow)
            Dim index As Integer = gvr.RowIndex

            If System.IO.File.Exists(Server.MapPath("~/images/products/" & GridView1.Rows(index).Cells(3).Text)) Then

                System.IO.File.Delete(Server.MapPath("~/images/products/" & GridView1.Rows(index).Cells(3).Text))
            End If


            SqlDataSource4.DeleteParameters("proid").DefaultValue = e.CommandArgument
            SqlDataSource4.Delete()
            GridView1.DataBind()
        End If
    End Sub

    Private Sub GridView1_PreRender(sender As Object, e As EventArgs) Handles GridView1.PreRender
        Try
            GridView1.UseAccessibleHeader = True
            GridView1.HeaderRow.TableSection = TableRowSection.TableHeader
        Catch ex As Exception

        End Try
    End Sub

    Private Sub GridView1_RowDataBound(sender As Object, e As GridViewRowEventArgs) Handles GridView1.RowDataBound
        If (e.Row.RowType = DataControlRowType.Header) Then
            e.Row.TableSection = TableRowSection.TableHeader
        End If
    End Sub
End Class