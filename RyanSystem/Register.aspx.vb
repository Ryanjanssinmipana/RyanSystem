Imports MySql.Data.MySqlClient
Imports System.Configuration

Public Class Register
    Inherits System.Web.UI.Page

    Protected Sub btnRegister_Click(sender As Object, e As EventArgs) Handles btnRegister.Click
        Dim connStr As String = ConfigurationManager.ConnectionStrings("MySqlConn").ConnectionString

        ' Password confirmation check
        If txtPassword.Text <> txtConfirmPassword.Text Then
            lblMessage.ForeColor = Drawing.Color.Red
            lblMessage.Text = "Passwords do not match."
            Exit Sub
        End If

        Using conn As New MySqlConnection(connStr)
            Try
                conn.Open()

                ' Check if username already exists
                Dim checkQuery As String = "SELECT COUNT(*) FROM users WHERE Username=@Username"
                Using checkCmd As New MySqlCommand(checkQuery, conn)
                    checkCmd.Parameters.AddWithValue("@Username", txtUsername.Text.Trim())
                    Dim exists As Integer = Convert.ToInt32(checkCmd.ExecuteScalar())
                    If exists > 0 Then
                        lblMessage.ForeColor = Drawing.Color.Red
                        lblMessage.Text = "Username already exists."
                        Exit Sub
                    End If
                End Using

                ' Insert new user
                Dim insertQuery As String = "INSERT INTO users (Username, Password) VALUES (@Username, @Password)"
                Using cmd As New MySqlCommand(insertQuery, conn)
                    cmd.Parameters.AddWithValue("@Username", txtUsername.Text.Trim())
                    cmd.Parameters.AddWithValue("@Password", txtPassword.Text.Trim())
                    cmd.ExecuteNonQuery()
                    lblMessage.ForeColor = Drawing.Color.Green
                    lblMessage.Text = "Registration successful!"
                End Using

            Catch ex As Exception
                lblMessage.ForeColor = Drawing.Color.Red
                lblMessage.Text = "Error: " & ex.Message
            End Try
        End Using
    End Sub
End Class
