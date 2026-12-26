
Partial Class General_Transaction
    Inherits System.Web.UI.MasterPage
    Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
        Me.ID = "IdeatecTransaction"
    End Sub

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

        ' Redesign stylesheet only for the redesigned forms (see App_Code/PSIRedesign.vb)
        If PSIRedesign.IsRedesignPage() Then
            litRedesignCss.Text = "<link href=""" & ResolveUrl("~/css/psi-redesign.css?v=17") & """ rel=""stylesheet"" type=""text/css"" />"
            Exit Sub   ' legacy Night Mode script not used on redesigned forms
        End If

        If Session("TGCheck") = "1" Then
            hidListDark.Value = Session("TGCheck")
            Page.ClientScript.RegisterStartupScript(Me.GetType(), "close", "<script language=javascript>fnLightChange();</script>")
        ElseIf Session("TGCheckF") = "2" Then
            hidListDark.Value = Session("TGCheckF")
            Page.ClientScript.RegisterStartupScript(Me.GetType(), "close", "<script language=javascript>fnLightChange();</script>")
        End If
    End Sub
End Class

