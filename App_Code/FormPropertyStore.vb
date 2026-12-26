Imports System
Imports System.Collections
Imports System.Collections.Generic
Imports System.Data
Imports System.Web
Imports System.Web.Script.Serialization

' Form Property, server side, shared by every form.
' The screen part is Usr_Ctrl/FormPropertyFields.ascx, the browser part is js/FormPropertyFields.js.
' It is switched on per form in the database, see App_Code/FormPropertyAuto.vb and DBScripts/FormProperty_HowToUse.txt
Public Class FormPropertyStore

    Private Const Marker As String = "^@FP@"
    Private Const RightsIndex As Integer = 9    ' "Form Property" column of User Rights

    ' "Form Property" right of the logged in user, from the AMDVC hid_Rights string.
    Public Shared Function HasRight(ByVal strRights As String) As Boolean
        Dim arRights() As String = strRights.Split("_"c)
        Return arRights.Length > RightsIndex AndAlso arRights(RightsIndex).ToLower() = "y"
    End Function

    ' zModules.FormProperty = 1 for the form, and it has a group in table mFormProperty. Read on every page load, so a change in the table works at once.
    Public Shared Function IsEnabled(ByVal moduleId As Integer) As Boolean
        Dim cache As System.Web.Caching.Cache = HttpRuntime.Cache
        If Not cache("FormPropertyNoSP") Is Nothing Then Return False
        Dim dbac As New DBAccess.DBAccess
        Dim ds As DataSet = dbac.fn_sp_DataSetTblNm("USP_S_FormPropertyEnabled", _
            dbac.fn_concat("ModuleID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, moduleId.ToString(), 0), "Enabled")
        If ds Is Nothing OrElse ds.Tables.Count = 0 Then
            ' FormPropertyValues.sql not run on this database yet: do not log the same error on every page
            cache.Insert("FormPropertyNoSP", True, Nothing, DateTime.UtcNow.AddMinutes(1), System.Web.Caching.Cache.NoSlidingExpiration)
            Return False
        End If
        Return ds.Tables(0).Rows.Count > 0
    End Function

    ' Fields of the group assigned to the form (Module Form Property), with the saved values of the record.
    Public Shared Function LoadState(ByVal moduleId As Integer, ByVal refId As Long, ByVal enabled As Boolean, Optional ByVal recordUnknown As Boolean = False) As String
        Dim dbac As New DBAccess.DBAccess
        Dim fields As New List(Of Object)
        Dim failed As Boolean = recordUnknown     ' editing, but the page did not say which record

        Dim values As New Dictionary(Of Integer, DataRow)
        If refId > 0 Then
            Dim dsVal As DataSet = LoadValues(dbac, moduleId, refId)
            If dsVal Is Nothing OrElse dsVal.Tables.Count = 0 Then
                failed = True
            Else
                For Each row As DataRow In dsVal.Tables(0).Rows
                    values(CInt(row("PropertyID"))) = row
                Next
            End If
        End If

        Dim group As String = GroupOf(dbac, moduleId)
        If group <> "" Then
            Dim dsDef As DataSet = dbac.fn_sp_DataSetTblNm("USP_50097_S_aFormProperties_Data", _
                dbac.fn_concat("PropertyGroup", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, group, 0), "Def")
            If dsDef Is Nothing OrElse dsDef.Tables.Count = 0 Then
                failed = True
            Else
                For Each row As DataRow In dsDef.Tables(0).Rows
                    fields.Add(BuildField(row, values))
                Next
            End If
        End If

        Dim state As New Dictionary(Of String, Object)
        state("en") = If(enabled, 1, 0)
        state("err") = If(failed, 1, 0)
        state("f") = fields
        Return HttpUtility.UrlEncode(NewSerializer().Serialize(state)).Replace("+", "%20")
    End Function

    ' Removes the property data that FormProperty.getData() added to strparam and returns it.
    ' Call this first in fnAdd / fnUpdate, so the rest of the service sees its usual string.
    Public Shared Function TakeFrom(ByRef strparam As String) As String
        Dim intStart As Integer = strparam.IndexOf(Marker)
        If intStart < 0 Then Return ""
        Dim intData As Integer = intStart + Marker.Length
        Dim intEnd As Integer = strparam.IndexOf("^"c, intData)
        If intEnd < 0 Then intEnd = strparam.Length
        Dim strData As String = strparam.Substring(intData, intEnd - intData)
        strparam = strparam.Remove(intStart, intEnd - intStart)
        Return strData
    End Function

    ' Adds the property saves to the form's own batch, so they are saved (or rolled back) together.
    ' refId: "autonumid" for a new record (call after the header SP is added), else the record's id.
    Public Shared Sub AddSave(ByVal arsql As ArrayList, ByVal ardata As ArrayList, ByVal moduleId As Integer, ByVal refId As String, ByVal strData As String)
        If strData = "" Then Exit Sub
        Dim dbac As New DBAccess.DBAccess
        Dim items As Object() = CType(NewSerializer().DeserializeObject(Uri.UnescapeDataString(strData)), Object())

        For Each item As Object In items
            Dim prop As Dictionary(Of String, Object) = CType(item, Dictionary(Of String, Object))
            Dim propertyId As Integer = CInt(prop("p"))
            ' ~ and $ separate the parameters in the data layer
            Dim value As String = CStr(prop("v")).Replace("~", " ").Replace("$", " ").Trim()
            Dim str As String

            If moduleId = ModuleRights.ModuleEnumtype.QUOTATION Then
                ' Quotation keeps its own table, so quotations saved earlier are not affected
                str = dbac.fn_concat("QuotationPropertyID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, CInt(prop("i")).ToString(), 1)
                str &= dbac.fn_concat("QuotationID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, refId, 1)
                str &= dbac.fn_concat("PropertyID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, propertyId.ToString(), 1)
                str &= dbac.fn_concat("Value", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, value, 0)
                arsql.Add("USP_50116_IU_txQuotations_Properties_2")
            Else
                str = dbac.fn_concat("ModuleID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, moduleId.ToString(), 1)
                str &= dbac.fn_concat("RefID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, refId, 1)
                str &= dbac.fn_concat("PropertyID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, propertyId.ToString(), 1)
                str &= dbac.fn_concat("Value", DBAccess.DBAccess.EnumDbtype.DbTypeVarChar, value, 0)
                arsql.Add("USP_IU_FormPropertyValues")
            End If
            ardata.Add(str)
        Next
    End Sub

    ' For fnDelete of a form. Not for Quotation, whose own delete SP looks after its table.
    Public Shared Sub AddDelete(ByVal arsql As ArrayList, ByVal ardata As ArrayList, ByVal moduleId As Integer, ByVal refId As String)
        Dim dbac As New DBAccess.DBAccess
        arsql.Add("USP_D_FormPropertyValues")
        ardata.Add(dbac.fn_concat("ModuleID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, moduleId.ToString(), 1) & _
                   dbac.fn_concat("RefID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, refId, 0))
    End Sub

    Private Shared Function GroupOf(ByVal dbac As DBAccess.DBAccess, ByVal moduleId As Integer) As String
        Dim ds As DataSet = dbac.fn_sp_DataSetTblNm("USP_50117_S_FormPropertyGroup", _
            dbac.fn_concat("ID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, moduleId.ToString(), 0), "PropertyGroup")
        If ds Is Nothing OrElse ds.Tables.Count = 0 OrElse ds.Tables(0).Rows.Count = 0 Then Return ""
        Return Convert.ToString(ds.Tables(0).Rows(0)("PropertyGroup")).Trim()
    End Function

    ' Both return ValueID, PropertyID, Value
    Private Shared Function LoadValues(ByVal dbac As DBAccess.DBAccess, ByVal moduleId As Integer, ByVal refId As Long) As DataSet
        If moduleId = ModuleRights.ModuleEnumtype.QUOTATION Then
            ' this SP names its quotation id parameter CustomerID
            Dim ds As DataSet = dbac.fn_sp_DataSetTblNm("USP_50116_S_txQuotations_Properties_2", _
                dbac.fn_concat("CustomerID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, refId.ToString(), 0), "Val")
            If Not ds Is Nothing AndAlso ds.Tables.Count > 0 Then ds.Tables(0).Columns("QuotationPropertyID").ColumnName = "ValueID"
            Return ds
        End If
        Return dbac.fn_sp_DataSetTblNm("USP_S_FormPropertyValues", _
            dbac.fn_concat("ModuleID", DBAccess.DBAccess.EnumDbtype.DbTypeInteger, moduleId.ToString(), 1) & _
            dbac.fn_concat("RefID", DBAccess.DBAccess.EnumDbtype.DbTypeBigInt, refId.ToString(), 0), "Val")
    End Function

    ' DATA is  settings`PropertyID[`mode]  where settings is
    ' Text: max length | Dropdown: id?value,id?value | Number: precision,scale
    Private Shared Function BuildField(ByVal row As DataRow, ByVal values As Dictionary(Of Integer, DataRow)) As Dictionary(Of String, Object)
        Dim parts() As String = Convert.ToString(row("DATA")).Split("`"c)
        Dim propertyId As Integer = CInt(parts(1))
        Dim type As Integer = CInt(row("Type"))

        Dim field As New Dictionary(Of String, Object)
        field("p") = propertyId
        field("n") = Convert.ToString(row("Name"))
        field("t") = type

        Select Case type
            Case 1
                field("m") = CInt(parts(0))
            Case 2
                Dim options As New List(Of String)
                For Each opt As String In parts(0).Split(","c)
                    Dim pair() As String = opt.Split("?"c)
                    If pair.Length > 1 Then options.Add(pair(1))
                Next
                field("o") = options
            Case 3
                Dim size() As String = parts(0).Split(","c)
                field("pr") = CInt(size(0))
                field("sc") = CInt(size(1))
        End Select

        Dim value As String = ""
        Dim valueId As Integer = 0
        If values.ContainsKey(propertyId) Then
            value = Convert.ToString(values(propertyId)("Value"))
            valueId = CInt(values(propertyId)("ValueID"))
            ' quotations saved earlier hold the text "Select" for a dropdown that was not chosen
            If type = 2 AndAlso value = "Select" Then value = ""
        End If
        field("i") = valueId
        field("v") = value
        field("ov") = value
        Return field
    End Function

    Private Shared Function NewSerializer() As JavaScriptSerializer
        Dim js As New JavaScriptSerializer()
        js.MaxJsonLength = Integer.MaxValue
        Return js
    End Function

End Class
