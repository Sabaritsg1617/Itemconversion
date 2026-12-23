-- Welcome page (WelcomMenu.aspx) > Stock > Reports : add the DevExpress stock point registers.
-- SP_GetModules shows ReportName2 / ReportPath2 as a "Report 2" card, the same way as
-- "StockOut Branch Register New" (138) and "StockIn Branch Register New" (139).
-- Only fills an empty Report 2 slot, so it is safe to run more than once.
UPDATE aModuleMaster
   SET ReportName2 = 'StockOut StockPoint Register New',
       ReportPath2 = './Reports/RP_StockoutSP_Reg_DevEx.aspx'
 WHERE ModuleID = 136
   AND ISNULL(ReportPath2, '') = ''

UPDATE aModuleMaster
   SET ReportName2 = 'StockIn StockPoint Register New',
       ReportPath2 = './Reports/RP_StockinSP_Reg_DevEx.aspx'
 WHERE ModuleID = 137
   AND ISNULL(ReportPath2, '') = ''
GO

-- Check: both rows should show the new name and path.
SELECT ModuleID, ModuleName, ReportName, ReportName2, ReportPath2
  FROM aModuleMaster
 WHERE ModuleID IN (136, 137)
GO

-- Undo:
-- UPDATE aModuleMaster SET ReportName2 = NULL, ReportPath2 = NULL WHERE ModuleID IN (136, 137)
