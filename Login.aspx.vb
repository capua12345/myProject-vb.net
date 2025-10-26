Imports MySql.Data.MySqlClient
Imports System.Configuration

Public Class Login
    Inherits System.Web.UI.Page

    Protected Sub btnLogin_Click(sender As Object, e As EventArgs)
        Dim conStr As String = ConfigurationManager.ConnectionStrings("MySqlConn").ConnectionString
        Using con As New MySqlConnection(conStr)
            Try
                con.Open()
                Dim query As String = "SELECT fullname, username FROM users WHERE username=@username AND password=@password"
                Using cmd As New MySqlCommand(query, con)
                    cmd.Parameters.AddWithValue("@username", txtUsername.Text)
                    cmd.Parameters.AddWithValue("@password", txtPassword.Text)
                    Using reader As MySqlDataReader = cmd.ExecuteReader()
                        If reader.Read() Then
                            ' ✅ Store user info in Session
                            Session("fullname") = reader("fullname").ToString()
                            Session("username") = reader("username").ToString()

                            Response.Redirect("Home.aspx")
                        Else
                            lblMessage.Text = "Invalid username or password."
                        End If
                    End Using
                End Using
            Catch ex As Exception
                lblMessage.Text = "Error: " & ex.Message
            End Try
        End Using
    End Sub

    Protected Sub btnGoRegister_Click(sender As Object, e As EventArgs)
        Response.Redirect("Register.aspx")
    End Sub
End Class
