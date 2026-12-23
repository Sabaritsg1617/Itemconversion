<%@ Page Language="VB" AutoEventWireup="false" CodeFile="GN_CustomerPopup.aspx.vb" Inherits="General_GN_CustomerPopup" %>
<%@ Register TagPrefix="usrctrl" TagName="Header"	Src="~/Usr_ctrl/SearchHeader.ascx" %>
<%@ Register TagPrefix="usrctrl" TagName="AppHeader" Src="~/Usr_Ctrl/Header.ascx" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html>
	<head>
		<title>Customers</title>
		<meta name="GENERATOR" content="Microsoft Visual Studio .NET 7.1">
		<meta name="CODE_LANGUAGE" content="Visual Basic .NET 7.1">
		<meta name="vs_defaultClientScript" content="JavaScript">
		<meta name="vs_targetSchema" content="http://schemas.microsoft.com/intellisense/ie5">
		<LINK href="../css/stylz.css?v=6" type="text/css" rel="stylesheet">
		<LINK href="../css/psi-redesign.css?v=10" type="text/css" rel="stylesheet">
		<script language='javascript' src="../js/PurchaseorderVer8.js"></script>
		<style type="text/css">
			/* ── Customer picker — page-scoped premium layout ───────────
			   Literal values (independent of the global token scheme). */
			.cust-wrap { max-width: 860px; margin: 26px auto; padding: 0 16px;
			             font-family: 'Segoe UI',Verdana,Arial,Helvetica,sans-serif; }
			.cust-msg  { display: block; text-align: center; margin: 0 0 12px;
			             min-height: 12px; font-size: 12px; }

			/* Card */
			.cust-card {
			  border: 1px solid #dbe7f5;
			  border-radius: 16px;
			  background: linear-gradient(180deg,#ffffff 0%,#f3f8fd 100%);
			  box-shadow: 0 14px 40px rgba(37,99,235,.14), 0 3px 10px rgba(15,23,42,.05);
			  overflow: hidden;
			}

			/* Page: same background as the other redesigned forms. */
			body { margin: 0; background: #eef2f9 !important; }

			/* Header bar: same blue header as the transaction forms
			   (icon tile + title + subtitle, left-aligned). */
			.cust-head {
			  display: flex; align-items: center; justify-content: flex-start; gap: 12px;
			  height: auto !important; line-height: 1.2 !important;
			  padding: 16px 22px !important; text-align: left !important;
			  font-size: 16px !important; font-weight: 700; letter-spacing: .2px;
			  color: #fff !important; border-radius: 0 !important;
			  background: linear-gradient(135deg,#2563eb 0%,#3b82f6 60%,#60a5fa 100%) !important;
			  box-shadow: inset 0 -1px 0 rgba(255,255,255,.18);
			}
			.cust-head__ico {
			  display: inline-flex; align-items: center; justify-content: center;
			  width: 36px; height: 36px; border-radius: 10px; flex: 0 0 auto;
			  background: rgba(255,255,255,.18);
			  box-shadow: inset 0 0 0 1px rgba(255,255,255,.25);
			}
			.cust-head__txt { display: flex; flex-direction: column; gap: 2px; }
			.cust-head__title { font-size: 18px; font-weight: 800; }
			.cust-head__sub { font-size: 11.5px; font-weight: 500; opacity: .9; letter-spacing: 0; }
			.cust-head__ico svg { display: block; }

			/* Body */
			.cust-body { padding: 24px 26px 28px; }

			/* Search row */
			.cust-search { display: flex; align-items: center; justify-content: center;
			               gap: 12px; flex-wrap: wrap; }
			.cust-search__lbl { font-size: 12.5px; font-weight: 600; color: #334155;
			                    padding: 0; margin: 0; }
			.cust-search__field { position: relative; display: inline-flex; align-items: center; }
			.cust-search__icon { position: absolute; left: 12px; color: #94a3b8;
			                     pointer-events: none; }
			.cust-input {
			  width: 320px !important; max-width: 62vw; height: 40px !important;
			  padding: 0 14px 0 36px !important;
			  border: 1.5px solid #d7e0ec !important; border-radius: 10px !important;
			  background: #fff !important; color: #1e293b !important;
			  font-size: 13px !important; font-family: inherit !important;
			  box-shadow: inset 0 1px 2px rgba(15,23,42,.05);
			  transition: border-color .18s ease, box-shadow .18s ease;
			}
			.cust-input:focus { border-color: #2563eb !important; outline: none;
			                    box-shadow: 0 0 0 4px rgba(37,99,235,.16); }

			/* Action buttons — sized to match the input */
			.cust-wrap .cust-btn {
			  height: 40px !important; padding: 0 18px !important;
			  border-radius: 10px !important; font-size: 13px !important;
			  font-weight: 600; letter-spacing: .2px; border: none !important;
			  cursor: pointer; transition: all .18s ease;
			  background: linear-gradient(135deg,#2563eb 0%,#3b82f6 100%) !important;
			  color: #fff !important; box-shadow: 0 4px 12px rgba(37,99,235,.28);
			}
			.cust-wrap .cust-btn:hover { transform: translateY(-1px);
			  box-shadow: 0 6px 16px rgba(37,99,235,.38);
			  background: linear-gradient(135deg,#1d4ed8 0%,#2563eb 100%) !important; }
			.cust-wrap .cust-btn--ghost {
			  background: #fff !important; color: #2563eb !important;
			  border: 1.5px solid #c7d9f2 !important;
			  box-shadow: 0 1px 3px rgba(15,23,42,.06); }
			.cust-wrap .cust-btn--ghost:hover {
			  background: #eef4ff !important; color: #1d4ed8 !important;
			  box-shadow: 0 3px 8px rgba(37,99,235,.16); }

			/* Divider */
			.cust-div { height: 1px; margin: 22px 0 4px;
			            background: linear-gradient(90deg,transparent,#dbe7f5 20%,#dbe7f5 80%,transparent); }
			.cust-filter-lbl { text-align: center; font-size: 11px; font-weight: 600;
			                   letter-spacing: .6px; text-transform: uppercase;
			                   color: #94a3b8; margin: 12px 0 14px; }

			/* A–Z filter chips */
			.az-bar { display: flex; flex-wrap: wrap; justify-content: center; gap: 8px; }
			.az-btn {
			  display: inline-flex; align-items: center; justify-content: center;
			  min-width: 36px; height: 36px; padding: 0 8px;
			  font-family: inherit; font-size: 13px; font-weight: 600; line-height: 1;
			  color: #475569 !important; background: #ffffff !important;
			  border: 1px solid #d7e0ec !important; border-radius: 10px !important;
			  cursor: pointer; box-shadow: 0 1px 2px rgba(15,23,42,.05);
			  transition: all .16s cubic-bezier(.4,0,.2,1);
			}
			.az-btn:hover {
			  color: #fff !important; border-color: transparent !important;
			  background: linear-gradient(135deg,#2563eb 0%,#3b82f6 100%) !important;
			  box-shadow: 0 5px 14px rgba(37,99,235,.34); transform: translateY(-2px);
			}
			.az-btn:active { transform: translateY(0); box-shadow: 0 2px 6px rgba(37,99,235,.28); }
			/* "All" — distinct primary action */
			.az-btn--all {
			  min-width: 52px; color: #fff !important; border-color: transparent !important;
			  background: linear-gradient(135deg,#1e3a8a 0%,#2563eb 100%) !important;
			  box-shadow: 0 4px 12px rgba(37,99,235,.30);
			}
			.az-btn--all:hover { background: linear-gradient(135deg,#1e40af 0%,#3b82f6 100%) !important; }
			/* Selected letter (set server-side after a postback) */
			.az-btn--active {
			  color: #fff !important; border-color: transparent !important;
			  background: linear-gradient(135deg,#1d4ed8 0%,#3b82f6 100%) !important;
			  box-shadow: 0 4px 12px rgba(37,99,235,.42), inset 0 0 0 1px rgba(255,255,255,.16) !important;
			  transform: translateY(-1px);
			}

			/* Results grid */
			.cust-results { margin-top: 22px; }
			/* Only frame the area once the grid actually has rows */
			.cust-results:has(table.cust-grid) {
			  border: 1px solid #dbe7f5; border-radius: 12px; overflow: hidden;
			  box-shadow: 0 6px 18px rgba(37,99,235,.10);
			  background: #fff;
			}
			.cust-results table.cust-grid {
			  width: 100% !important; border-collapse: collapse !important;
			  background: #fff !important; border: none !important;
			}
			.cust-results table.cust-grid td { border: none !important; }

			/* Header bar */
			.cust-results .dbgridhead {
			  background: linear-gradient(135deg,#1e3a8a 0%,#2563eb 60%,#3b82f6 100%) !important;
			  color: #fff !important; font-family: inherit !important;
			  font-size: 13px !important; font-weight: 700 !important; letter-spacing: .3px;
			  text-align: left !important; padding: 12px 16px !important;
			  text-transform: uppercase;
			}

			/* Item rows (the 3 outer columns) */
			.cust-results table.cust-grid > tbody > tr > td {
			  border-bottom: 1px solid #eef2f8 !important; vertical-align: middle;
			  transition: background .15s ease;
			}
			.cust-results table.cust-grid > tbody > tr:last-child > td { border-bottom: none !important; }
			.cust-results table.cust-grid > tbody > tr > td:has(a.client):hover { background: #eef4ff; }

			/* Inner item table (number + name) */
			.cust-results table.cust-grid table { width: 100%; border-collapse: collapse; }
			.cust-results table.cust-grid table td { padding: 9px 12px !important; }
			.cust-results table.cust-grid table td:last-child { padding: 0 !important; width: 0 !important; }
			.cust-results td.client {
			  color: #94a3b8 !important; font-family: inherit !important;
			  font-weight: 600 !important; font-size: 12px !important;
			  text-align: right !important; white-space: nowrap;
			  width: 30px; padding-right: 4px !important; text-decoration: none !important;
			}
			.cust-results a.client {
			  color: #2563eb !important; font-family: inherit !important;
			  font-size: 13px !important; font-weight: 500 !important;
			  text-decoration: none !important; padding-left: 0 !important;
			  transition: color .15s ease;
			}
			.cust-results a.client:hover { color: #1d4ed8 !important; text-decoration: underline !important; }
		</style>
	</head>
	<body>
		<form id="Form1" method="post" runat="server">
			<%-- Old banner header: kept (hidden); the app bar below replaces it. --%>
			<div style="display:none"><usrctrl:Header id="usrctrlHeader" runat="server"></usrctrl:Header></div>
			<usrctrl:AppHeader ID="usrctrlAppHeader" runat="server"></usrctrl:AppHeader>

			<asp:ScriptManager ID="ScriptManager1" EnablePartialRendering="true" runat="server">
				<Services></Services>
			</asp:ScriptManager>

			<div class="cust-wrap">
				<asp:Label id="lblerrmsg" runat="server" CssClass="contentheadred cust-msg" ForeColor="Red"
					Font-Bold="True"></asp:Label>

				<div class="cust-card">
					<div class="head cust-head">
						<span class="cust-head__ico">
							<svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#fff" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
								<circle cx="9" cy="7" r="4"></circle>
								<path d="M3 21v-2a4 4 0 0 1 4-4h4a4 4 0 0 1 4 4v2"></path>
								<path d="M16 3.13a4 4 0 0 1 0 7.75"></path>
								<path d="M21 21v-2a4 4 0 0 0-3-3.87"></path>
							</svg>
						</span>
						<span class="cust-head__txt">
							<span class="cust-head__title">Customers</span>
							<span class="cust-head__sub">Search or pick a letter, then click a customer name.</span>
						</span>
					</div>

					<div class="cust-body">
						<div class="cust-search">
							<span class="lbl cust-search__lbl">Customer Name</span>
							<span class="cust-search__field">
								<span class="cust-search__icon">
									<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
										<circle cx="11" cy="11" r="7"></circle>
										<path d="m21 21-4.3-4.3"></path>
									</svg>
								</span>
								<asp:TextBox id="txtsearch" runat="server" CssClass="cust-input"></asp:TextBox>
							</span>
							<asp:Button id="btnSearch" runat="server" Text="Search" CssClass="cust-btn"></asp:Button>
							<asp:Button id="btnClear" runat="server" Text="Clear" CssClass="cust-btn cust-btn--ghost"></asp:Button>
						</div>

						<div class="cust-div"></div>
						<div class="cust-filter-lbl">Filter by first letter</div>

						<div class="az-bar">
							<asp:Button id="btnall" runat="server" Text="All" CssClass="az-btn az-btn--all"></asp:Button>
							<asp:Button id="btnA" runat="server" Text="A" CssClass="az-btn"></asp:Button>
							<asp:Button id="btnB" runat="server" Text="B" CssClass="az-btn"></asp:Button>
							<asp:Button id="btnC" runat="server" Text="C" CssClass="az-btn"></asp:Button>
							<asp:Button id="btnD" runat="server" Text="D" CssClass="az-btn"></asp:Button>
							<asp:Button id="btnE" runat="server" Text="E" CssClass="az-btn"></asp:Button>
							<asp:Button id="btnF" runat="server" Text="F" CssClass="az-btn"></asp:Button>
							<asp:Button id="btnG" runat="server" Text="G" CssClass="az-btn"></asp:Button>
							<asp:Button id="btnH" runat="server" Text="H" CssClass="az-btn"></asp:Button>
							<asp:Button id="btnI" runat="server" Text="I" CssClass="az-btn"></asp:Button>
							<asp:Button id="btnJ" runat="server" Text="J" CssClass="az-btn"></asp:Button>
							<asp:Button id="btnK" runat="server" Text="K" CssClass="az-btn"></asp:Button>
							<asp:Button id="btnL" runat="server" Text="L" CssClass="az-btn"></asp:Button>
							<asp:Button id="btnM" runat="server" Text="M" CssClass="az-btn"></asp:Button>
							<asp:Button id="btnN" runat="server" Text="N" CssClass="az-btn"></asp:Button>
							<asp:Button id="btnO" runat="server" Text="O" CssClass="az-btn"></asp:Button>
							<asp:Button id="btnP" runat="server" Text="P" CssClass="az-btn"></asp:Button>
							<asp:Button id="btnQ" runat="server" Text="Q" CssClass="az-btn"></asp:Button>
							<asp:Button id="btnR" runat="server" Text="R" CssClass="az-btn"></asp:Button>
							<asp:Button id="btnS" runat="server" Text="S" CssClass="az-btn"></asp:Button>
							<asp:Button id="btnT" runat="server" Text="T" CssClass="az-btn"></asp:Button>
							<asp:Button id="btnU" runat="server" Text="U" CssClass="az-btn"></asp:Button>
							<asp:Button id="btnV" runat="server" Text="V" CssClass="az-btn"></asp:Button>
							<asp:Button id="btnW" runat="server" Text="W" CssClass="az-btn"></asp:Button>
							<asp:Button id="btnX" runat="server" Text="X" CssClass="az-btn"></asp:Button>
							<asp:Button id="btnY" runat="server" Text="Y" CssClass="az-btn"></asp:Button>
							<asp:Button id="btnZ" runat="server" Text="Z" CssClass="az-btn"></asp:Button>
						</div>

						<div class="cust-results">
							<asp:DataList id="dlcust" runat="server" Width="100%" ShowHeader="True"
								CssClass="dbgrid cust-grid" RepeatDirection="Vertical"
								RepeatLayout="Table" RepeatColumns="3">
								<HeaderStyle CssClass="dbgridhead"></HeaderStyle>
								<HeaderTemplate>
									Search Results
								</HeaderTemplate>
								<ItemTemplate>
									<table>
										<tr>
											<td class="client"><%# container.itemindex +1 %>.</td>
											<td>
												<asp:LinkButton CssClass="client" ID="lnk_PassArg" Text='<%#Container.DataItem("name")%>' runat="server" CommandName="PassArg" CommandArgument='<%#Container.DataItem("Customerid")%>'><%#Container.DataItem("name")%></asp:LinkButton>
											</td>
											<td>
												<asp:HiddenField ID="hid_Name" Value='<%#Container.DataItem("LinkName") %>' runat="server" />
											</td>
										</tr>
									</table>
								</ItemTemplate>
								<FooterTemplate>
								</FooterTemplate>
							</asp:DataList>
						</div>

						<asp:TextBox id="txturl" runat="server" Visible="False"></asp:TextBox>
					</div>
				</div>
			</div>
		</form>
	</body>
</html>
