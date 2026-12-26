
Partial Class Usr_Ctrl_usrctrl_GENAMDVC_RightsVer1
    Inherits System.Web.UI.UserControl

    Protected Overrides Sub OnPreRender(ByVal e As System.EventArgs)
        MyBase.OnPreRender(e)
        FormPropertyAuto.Attach(Me)    ' Property Details, when switched on for this form
    End Sub

End Class
