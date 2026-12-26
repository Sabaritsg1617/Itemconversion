Imports System
Imports System.Collections
Imports System.Web.Services

' Saves and deletes the property values of any form. Called by js/FormPropertyAuto.js after the form's own save or delete.
' Both return "" when done, else the error.
<WebService(Namespace:="http://tempuri.org/")> _
<WebServiceBinding(ConformsTo:=WsiProfiles.BasicProfile1_1)> _
<System.Web.Script.Services.ScriptService()> _
Public Class FormPropertyValuesService
    Inherits System.Web.Services.WebService

    <WebMethod(EnableSession:=True)> _
    Public Function Save(ByVal moduleId As Integer, ByVal refId As Long, ByVal data As String) As String
        If Session("empid") Is Nothing Then Return "Your session has expired."
        If FormPropertyAuto.AccessTo(moduleId) <> "W" Then Return "You do not have the Form Property right for this form."
        Dim arsql As New ArrayList, ardata As New ArrayList
        FormPropertyStore.AddSave(arsql, ardata, moduleId, refId.ToString(), data)
        Return Run(arsql, ardata)
    End Function

    <WebMethod(EnableSession:=True)> _
    Public Function Remove(ByVal moduleId As Integer, ByVal refId As Long) As String
        If Session("empid") Is Nothing Then Return "Your session has expired."
        If FormPropertyAuto.AccessTo(moduleId) = "" Then Return "This form is not open."
        Dim arsql As New ArrayList, ardata As New ArrayList
        FormPropertyStore.AddDelete(arsql, ardata, moduleId, refId.ToString())
        Return Run(arsql, ardata)
    End Function

    Private Function Run(ByVal arsql As ArrayList, ByVal ardata As ArrayList) As String
        If arsql.Count = 0 Then Return ""
        Dim dbac As New DBAccess.DBAccess
        Dim result As String = dbac.fn_sp_Execute(arsql, ardata)
        Return If(result = "1", "", "Database error: " & result)
    End Function

End Class
