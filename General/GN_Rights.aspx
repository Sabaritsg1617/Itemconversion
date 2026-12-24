<%@ Page Language="VB" MasterPageFile="~/General/MasterPage.master" AutoEventWireup="false" CodeFile="GN_Rights.aspx.vb" Inherits="General_GN_Rights" title="Not Authorised" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <%-- Redesign: same card as pageunderconstruction.aspx --%>
    <style type="text/css">
        .nar-wrap { display: flex; justify-content: center; padding: 48px 16px 56px; }
        .nar-card {
            width: 100%; max-width: 520px; box-sizing: border-box;
            background: #fff; border: 1px solid #e3eaf5; border-radius: 16px;
            box-shadow: 0 10px 30px rgba(37, 99, 235, .10);
            padding: 36px 32px 30px; text-align: center;
            font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
        }
        .nar-icon {
            width: 72px; height: 72px; margin: 0 auto 18px; border-radius: 20px;
            display: flex; align-items: center; justify-content: center; font-size: 36px;
            background: linear-gradient(135deg, #2563eb 0%, #3b82f6 55%, #60a5fa 100%);
            box-shadow: 0 6px 16px rgba(37, 99, 235, .30);
        }
        .nar-title { margin: 0 0 8px; font-size: 22px; font-weight: 700; color: #1d3b5a; }
        .nar-text { margin: 0 0 24px; font-size: 14px; line-height: 1.55; color: #5b6b80; }
        .nar-actions { display: flex; justify-content: center; gap: 10px; flex-wrap: wrap; }
        .nar-btn {
            display: inline-flex; align-items: center; justify-content: center; gap: 6px;
            height: 36px; padding: 0 18px; border-radius: 8px; font-size: 13px; font-weight: 600;
            text-decoration: none; cursor: pointer; box-sizing: border-box;
        }
        .nar-btn--primary { background: linear-gradient(135deg, #2563eb, #3b82f6); color: #fff !important; border: 0; }
        .nar-btn--primary:hover { background: linear-gradient(135deg, #1d4ed8, #2563eb); }
        .nar-btn--ghost { background: #fff; color: #2563eb !important; border: 1px solid #bcd0f5; }
        .nar-btn--ghost:hover { background: #eef4ff; }
        html[data-theme="dark"] .nar-card { background: #1b2433; border-color: #2c3a50; }
        html[data-theme="dark"] .nar-title { color: #e6edf7; }
        html[data-theme="dark"] .nar-text { color: #a9b6c8; }
        html[data-theme="dark"] .nar-btn--ghost { background: transparent; color: #93b4ff !important; border-color: #3a4d6b; }
    </style>
    <script type="text/javascript">
        // Opened in its own tab there is no page to go back to, so close the tab instead
        function fnRightsBack() {
            if (window.history.length > 1) { window.history.back(); } else { window.close(); }
            return false;
        }
    </script>

    <div class="nar-wrap">
        <div class="nar-card">
            <div class="nar-icon">&#128274;</div>
            <h2 class="nar-title">Not Authorised</h2>
            <p class="nar-text">You are not authorised to see this page.<br />Please contact your administrator if you need access.</p>
            <div class="nar-actions">
                <a href="#" onclick="return fnRightsBack();" class="nar-btn nar-btn--ghost">&#8592; Back</a>
                <a href="../WelcomMenu.aspx" onclick="if (typeof psiGoHome === 'function') { return psiGoHome(event); }" class="nar-btn nar-btn--primary">&#8962; Home</a>
            </div>
        </div>
    </div>
</asp:Content>