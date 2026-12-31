
Partial Class Shop_Master
    Inherits System.Web.UI.Page

    Private Sub login_master_load(sender As Object, e As EventArgs) Handles Me.Load
        If Not Page.IsPostBack Then
            Session.Add("Flag", 0)
        End If
    End Sub

    Private Sub submit_Click(sender As Object, e As EventArgs) Handles submit.Click

        Dim selectedOptions As New List(Of String)()
        For Each item As ListItem In sproduct.Items
            If item.Selected Then
                selectedOptions.Add(item.Text)
            End If
        Next
        Dim combinedOptions As String = ""
        For Each item As String In selectedOptions
            combinedOptions += item + ","
        Next

        If Session("Flag") = 0 Then

            Dim f As Integer
            Dim d As New dao

            Dim ds As New Data.DataSet
            ds = d.getData("select spid from Shop where spname='" & sname.Text & "'")

            If ds.Tables(0).Rows.Count > 0 Then
                f = 1
            End If


            If f = 0 Then
                Dim fname1 As String = Now.Ticks & "_" & simg1.PostedFile.FileName
                Dim fname2 As String = Now.Ticks & "_" & simg2.PostedFile.FileName
                Dim fname3 As String = Now.Ticks & "_" & simg3.PostedFile.FileName
                Dim fname4 As String = Now.Ticks & "_" & simg4.PostedFile.FileName
                Dim fname5 As String = Now.Ticks & "_" & simg5.PostedFile.FileName
                Dim fname6 As String = Now.Ticks & "_" & simg6.PostedFile.FileName
                Dim fname7 As String = Now.Ticks & "_" & simg7.PostedFile.FileName
                If simg1.HasFile Then
                    'insert'

                    simg1.SaveAs(Server.MapPath("~/images/outlet/" & fname1))
                    simg2.SaveAs(Server.MapPath("~/images/outlet/" & fname2))
                    simg3.SaveAs(Server.MapPath("~/images/outlet/" & fname3))
                    simg4.SaveAs(Server.MapPath("~/images/outlet/" & fname4))
                    simg5.SaveAs(Server.MapPath("~/images/outlet/" & fname5))
                    simg6.SaveAs(Server.MapPath("~/images/outlet/" & fname6))
                    simg7.SaveAs(Server.MapPath("~/images/outlet/" & fname7))


                    SqlDataSource2.InsertParameters("spname").DefaultValue = sname.Text
                    SqlDataSource2.InsertParameters("spcity").DefaultValue = scity.Text
                    SqlDataSource2.InsertParameters("spproducts").DefaultValue = combinedOptions
                    SqlDataSource2.InsertParameters("spaddress").DefaultValue = saddress.Text
                    SqlDataSource2.InsertParameters("spnumber").DefaultValue = scnumber.Text
                    SqlDataSource2.InsertParameters("spimage").DefaultValue = fname1
                    SqlDataSource2.InsertParameters("spimg1").DefaultValue = fname2
                    SqlDataSource2.InsertParameters("spimg2").DefaultValue = fname3
                    SqlDataSource2.InsertParameters("spimg3").DefaultValue = fname4
                    SqlDataSource2.InsertParameters("spimg4").DefaultValue = fname5
                    SqlDataSource2.InsertParameters("spimg5").DefaultValue = fname6
                    SqlDataSource2.InsertParameters("spimg6").DefaultValue = fname7

                    SqlDataSource2.Insert()
                    GridView1.DataBind()
                    Clear()
                End If

            Else
                sp_lbl.Text = "The Shop is Already Added"
                sp_lbl.ForeColor = Drawing.Color.Red
                sname.Focus()
            End If
        Else
            'upadte'
            Dim fname1 As String = img_name1.Text
            Dim fname2 As String = img_name2.Text
            Dim fname3 As String = img_name3.Text
            Dim fname4 As String = img_name4.Text
            Dim fname5 As String = img_name5.Text
            Dim fname6 As String = img_name6.Text
            Dim fname7 As String = img_name7.Text
            If simg1.HasFile Then
                If System.IO.File.Exists(Server.MapPath("~/images/outlet/" & img_name1.Text)) And System.IO.File.Exists(Server.MapPath("~/images/outlet/" & img_name2.Text)) And System.IO.File.Exists(Server.MapPath("~/images/outlet/" & img_name3.Text)) And System.IO.File.Exists(Server.MapPath("~/images/outlet/" & img_name4.Text)) And System.IO.File.Exists(Server.MapPath("~/images/outlet/" & img_name5.Text)) And System.IO.File.Exists(Server.MapPath("~/images/outlet/" & img_name6.Text)) And System.IO.File.Exists(Server.MapPath("~/images/outlet/" & img_name7.Text)) Then
                    System.IO.File.Delete(Server.MapPath("~/images/outlet/" & img_name1.Text))
                    System.IO.File.Delete(Server.MapPath("~/images/outlet/" & img_name2.Text))
                    System.IO.File.Delete(Server.MapPath("~/images/outlet/" & img_name3.Text))
                    System.IO.File.Delete(Server.MapPath("~/images/outlet/" & img_name4.Text))
                    System.IO.File.Delete(Server.MapPath("~/images/outlet/" & img_name5.Text))
                    System.IO.File.Delete(Server.MapPath("~/images/outlet/" & img_name6.Text))
                    System.IO.File.Delete(Server.MapPath("~/images/outlet/" & img_name7.Text))
                End If
                fname1 = Now.Ticks & "_" & simg1.PostedFile.FileName
                simg1.SaveAs(Server.MapPath("~/images/outlet/" & fname1))

                fname2 = Now.Ticks & "_" & simg2.PostedFile.FileName
                simg2.SaveAs(Server.MapPath("~/images/outlet/" & fname2))

                fname3 = Now.Ticks & "_" & simg3.PostedFile.FileName
                simg3.SaveAs(Server.MapPath("~/images/outlet/" & fname3))

                fname4 = Now.Ticks & "_" & simg4.PostedFile.FileName
                simg4.SaveAs(Server.MapPath("~/images/outlet/" & fname4))

                fname5 = Now.Ticks & "_" & simg5.PostedFile.FileName
                simg5.SaveAs(Server.MapPath("~/images/outlet/" & fname5))

                fname6 = Now.Ticks & "_" & simg6.PostedFile.FileName
                simg6.SaveAs(Server.MapPath("~/images/outlet/" & fname6))

                fname7 = Now.Ticks & "_" & simg7.PostedFile.FileName
                simg7.SaveAs(Server.MapPath("~/images/outlet/" & fname7))
            End If
            SqlDataSource2.UpdateParameters("spname").DefaultValue = sname.Text
            SqlDataSource2.UpdateParameters("spcity").DefaultValue = scity.Text
            SqlDataSource2.UpdateParameters("spproducts").DefaultValue = sproduct.Text
            SqlDataSource2.UpdateParameters("spaddress").DefaultValue = saddress.Text
            SqlDataSource2.UpdateParameters("spnumber").DefaultValue = scnumber.Text
            SqlDataSource2.UpdateParameters("spimage").DefaultValue = fname1
            SqlDataSource2.UpdateParameters("spimg1").DefaultValue = fname2
            SqlDataSource2.UpdateParameters("spimg2").DefaultValue = fname3
            SqlDataSource2.UpdateParameters("spimg3").DefaultValue = fname4
            SqlDataSource2.UpdateParameters("spimg4").DefaultValue = fname5
            SqlDataSource2.UpdateParameters("spimg5").DefaultValue = fname6
            SqlDataSource2.UpdateParameters("spimg6").DefaultValue = fname7

            SqlDataSource2.Update()
            GridView1.DataBind()
            Clear()

        End If

    End Sub

    Public Sub edit1_click(Sender As Object, e As EventArgs)
        Dim gvRow As GridViewRow = CType(CType(Sender, Control).Parent.Parent, GridViewRow)
        Dim index As Integer = gvRow.RowIndex

        sid.Value = GridView1.Rows(index).Cells(0).Text
        sname.Text = GridView1.Rows(index).Cells(1).Text
        scity.Text = GridView1.Rows(index).Cells(2).Text
        'sproduct. = GridView1.Rows(index).Cells(3).combinedOptions
        saddress.Text = GridView1.Rows(index).Cells(4).Text
        scnumber.Text = GridView1.Rows(index).Cells(5).Text
        img_name1.Text = GridView1.Rows(index).Cells(6).Text
        img_name2.Text = GridView1.Rows(index).Cells(7).Text
        img_name3.Text = GridView1.Rows(index).Cells(8).Text
        img_name4.Text = GridView1.Rows(index).Cells(9).Text
        img_name5.Text = GridView1.Rows(index).Cells(10).Text
        img_name6.Text = GridView1.Rows(index).Cells(11).Text
        img_name7.Text = GridView1.Rows(index).Cells(12).Text

        Session("Flag") = 1
    End Sub

    Public Sub Clear()
        Session("Flag") = 0
        sid.Value = ""
        sname.Text = ""
        scity.Text = ""
        'sproduct.SelectedValue = 0
        saddress.Text = ""
        scnumber.Text = ""

    End Sub
    Private Sub GriView1_RowCommand(Sender As Object, e As GridViewCommandEventArgs) Handles GridView1.RowCommand
        If e.CommandName = "del" Then
            Dim gvr As GridViewRow = CType((CType(e.CommandSource, ImageButton)).NamingContainer, GridViewRow)
            Dim index As Integer = gvr.RowIndex

            If System.IO.File.Exists(Server.MapPath("~/images/outlet/" & GridView1.Rows(index).Cells(6).Text)) And System.IO.File.Exists(Server.MapPath("~/images/outlet/" & GridView1.Rows(index).Cells(7).Text)) And System.IO.File.Exists(Server.MapPath("~/images/outlet/" & GridView1.Rows(index).Cells(8).Text)) And System.IO.File.Exists(Server.MapPath("~/images/outlet/" & GridView1.Rows(index).Cells(8).Text)) And System.IO.File.Exists(Server.MapPath("~/images/outlet/" & GridView1.Rows(index).Cells(9).Text)) And System.IO.File.Exists(Server.MapPath("~/images/outlet/" & GridView1.Rows(index).Cells(10).Text)) And System.IO.File.Exists(Server.MapPath("~/images/outlet/" & GridView1.Rows(index).Cells(11).Text)) And System.IO.File.Exists(Server.MapPath("~/images/outlet/" & GridView1.Rows(index).Cells(12).Text)) Then

                System.IO.File.Delete(Server.MapPath("~/images/outlet/" & GridView1.Rows(index).Cells(6).Text))
                System.IO.File.Delete(Server.MapPath("~/images/outlet/" & GridView1.Rows(index).Cells(7).Text))
                System.IO.File.Delete(Server.MapPath("~/images/outlet/" & GridView1.Rows(index).Cells(8).Text))
                System.IO.File.Delete(Server.MapPath("~/images/outlet/" & GridView1.Rows(index).Cells(9).Text))
                System.IO.File.Delete(Server.MapPath("~/images/outlet/" & GridView1.Rows(index).Cells(10).Text))
                System.IO.File.Delete(Server.MapPath("~/images/outlet/" & GridView1.Rows(index).Cells(11).Text))
                System.IO.File.Delete(Server.MapPath("~/images/outlet/" & GridView1.Rows(index).Cells(12).Text))
            End If
            SqlDataSource2.DeleteParameters("spid").DefaultValue = e.CommandArgument
            SqlDataSource2.Delete()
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
