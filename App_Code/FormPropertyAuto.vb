Imports System
Imports System.Collections
Imports System.Data
Imports System.Reflection
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls

' Gives a form its Property Details when zModules.FormProperty = 1 for its module and the
' module has a group in table mFormProperty. No code in the form is needed.
' Called by the Add / Update / Delete bar (Usr_Ctrl/usrctrl_GENAMDVC_RightsVer2 and Ver1.1), which every form has.
' The browser part is js/FormPropertyAuto.js. How it is switched on: DBScripts/FormProperty_HowToUse.txt
Public Class FormPropertyAuto

    Private Const SessionKey As String = "FormProperty_"
    Private Const PostedState As String = "fpAutoState"
    Private Const ManualKey As String = "FormPropertyManual"

    ' A page that places Usr_Ctrl/FormPropertyFields.ascx itself (Quotation) is left alone.
    Public Shared Sub PageHasOwnFields()
        HttpContext.Current.Items(ManualKey) = True
    End Sub

    Public Shared Sub Attach(ByVal bar As UserControl)
        Dim page As Page = bar.Page
        If HttpContext.Current.Items.Contains(ManualKey) Then Exit Sub
        Dim sm As ScriptManager = ScriptManager.GetCurrent(page)
        If Not sm Is Nothing AndAlso sm.IsInAsyncPostBack Then Exit Sub    ' the browser still has the fields

        Dim moduleId As Integer = ModuleOf(page)
        If moduleId = 0 Then Exit Sub

        Dim editing As Boolean = CType(bar.FindControl("ctrlmode"), HiddenField).Value.Trim() = "1"
        Dim refId As Long = 0
        If editing Then Long.TryParse(page.Request.QueryString("id"), refId)

        Dim state As String
        If page.IsPostBack Then
            state = page.Request.Form(PostedState)      ' what the user typed so far
            If state = "" Then Exit Sub
        Else
            If Not FormPropertyStore.IsEnabled(moduleId) Then Exit Sub
            Dim canEdit As Boolean = FormPropertyStore.HasRight(CType(bar.FindControl("hid_Rights"), HiddenField).Value)
            page.Session(SessionKey & moduleId) = If(canEdit, "W", "R")
            state = FormPropertyStore.LoadState(moduleId, refId, canEdit, editing AndAlso refId = 0)
        End If

        Dim cs As ClientScriptManager = page.ClientScript
        cs.RegisterClientScriptInclude("FormPropertyFields", bar.ResolveUrl("~/js/FormPropertyFields.js?v=2"))
        cs.RegisterClientScriptInclude("FormPropertyAuto", bar.ResolveUrl("~/js/FormPropertyAuto.js?v=2"))
        cs.RegisterStartupScript(GetType(FormPropertyAuto), "start", String.Format( _
            "FormPropertyAuto.start({{ moduleId: {0}, refId: {1}, state: ""{2}"", root: ""{3}"", bar: ""{4}"" }});", _
            moduleId, refId, HttpUtility.JavaScriptStringEncode(state), bar.ResolveUrl("~/"), bar.FindControl("ctrlmode").ClientID), True)
    End Sub

    ' "W": the user opened this form and may change properties, "R": opened it without the right, "": did not open it
    Public Shared Function AccessTo(ByVal moduleId As Integer) As String
        Return Convert.ToString(HttpContext.Current.Session(SessionKey & moduleId))
    End Function

    ' Every form keeps its module id in the ModuleId of its own dbac object.
    Private Shared Function ModuleOf(ByVal page As Page) As Integer
        Dim type As Type = page.GetType()
        While Not type Is Nothing AndAlso Not type Is GetType(Page)
            For Each field As FieldInfo In type.GetFields(BindingFlags.Instance Or BindingFlags.Public Or BindingFlags.NonPublic Or BindingFlags.DeclaredOnly)
                If String.Equals(field.Name, "dbac", StringComparison.OrdinalIgnoreCase) Then
                    Dim dbac As Object = field.GetValue(page)
                    If dbac Is Nothing Then Return 0
                    Dim prop As PropertyInfo = dbac.GetType().GetProperty("ModuleId")
                    Return If(prop Is Nothing, 0, CInt(prop.GetValue(dbac, Nothing)))
                End If
            Next
            type = type.BaseType
        End While
        Return 0
    End Function

End Class
