Partial Class Usr_Ctrl_FormPropertyFields
    Inherits System.Web.UI.UserControl

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        FormPropertyAuto.PageHasOwnFields()
        Page.ClientScript.RegisterClientScriptInclude("FormPropertyFields", ResolveUrl("~/js/FormPropertyFields.js?v=2"))
    End Sub

    ' Call once from the form's Page_Load, when it is not a postback.
    ' refId: the record being edited, 0 for a new one.
    Public Sub LoadFor(ByVal moduleId As Integer, ByVal refId As Long, ByVal enabled As Boolean)
        hidState.Value = FormPropertyStore.LoadState(moduleId, refId, enabled)
    End Sub
End Class
