Imports Microsoft.VisualBasic
Imports System.Data.SqlClient
Imports System.Data

Public Class dao
    Dim conn As SqlConnection

    Public Sub New()
        conn = New SqlConnection("Data Source=103.191.208.118;Initial Catalog=data_stu2;User ID=data_stu2;Password=Lovecoding@6750")
        'conn = New SqlConnection("Data Source=103.191.208.118;Initial Catalog=data_stu2;User ID=data_stu2;Password=Lovecoding@6750")
    End Sub

    Public Function getData(ByVal qry As String) As Data.DataSet
        Dim ds As New Data.DataSet
        Dim da As New SqlDataAdapter(qry, conn)
        conn.Open()
        da.SelectCommand.ExecuteReader()
        conn.Close()
        da.Fill(ds)

        Return ds
    End Function
End Class
