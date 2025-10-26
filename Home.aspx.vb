Imports MySql.Data.MySqlClient
Imports System.Configuration

Public Class Home
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(sender As Object, e As EventArgs) Handles Me.Load
        If Not IsPostBack Then
            If Session("username") Is Nothing Then
                Response.Redirect("Login.aspx")
            Else
                lblFullname.Text = Session("fullname").ToString()
            End If
        End If
    End Sub

    Protected Sub btnSubmit_Click(sender As Object, e As EventArgs)
        Dim conStr As String = ConfigurationManager.ConnectionStrings("MySqlConn").ConnectionString

        Using con As New MySqlConnection(conStr)
            Try
                con.Open()

                ' Insert data into employee_info table
                Dim query As String = "INSERT INTO employee_info (username, address, contact_number, position) VALUES (@username, @address, @contact, @position)"
                Using cmd As New MySqlCommand(query, con)
                    cmd.Parameters.AddWithValue("@username", Session("username").ToString())
                    cmd.Parameters.AddWithValue("@address", txtAddress.Text)
                    cmd.Parameters.AddWithValue("@contact", txtContact.Text)
                    cmd.Parameters.AddWithValue("@position", txtPosition.Text)
                    cmd.ExecuteNonQuery()
                End Using

                lblMessage.Text = "Information saved successfully!"
                txtAddress.Text = ""
                txtContact.Text = ""
                txtPosition.Text = ""

            Catch ex As Exception
                lblMessage.ForeColor = Drawing.Color.Red
                lblMessage.Text = "Error: " & ex.Message
            End Try
        End Using
    End Sub

    Protected Sub btnLogout_Click(sender As Object, e As EventArgs)
        Session.Clear()
        Response.Redirect("Login.aspx")
    End Sub
End Class
