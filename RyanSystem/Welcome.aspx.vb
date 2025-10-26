Public Class Welcome
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        ' Optional: You can add a check if user is logged in
        ' For now, just display the page
    End Sub

    Protected Sub btnLogout_Click(sender As Object, e As EventArgs) Handles btnLogout.Click
        ' When user clicks Logout, redirect back to Login page
        Response.Redirect("Login.aspx")
    End Sub
End Class
