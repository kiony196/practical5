<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Academic Calendar.aspx.cs" Inherits="Practical5.Academic_Calendar" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <h1>Academic Calendar</h1>
        <asp:Label
            ID="lblWelcome"
            runat="server"
            Font-Bold="True"
            Font-Size="Large">
        </asp:Label>

        <br />
        <br />

        <asp:Calendar
            ID="Calendar1"
            runat="server"
            OnSelectionChanged="Calendar1_SelectionChanged">
        </asp:Calendar>
<br />
        <asp:Label
            ID="lblSelectedDate"
            runat="server"
            Font-Bold="True"
            Font-Size="Large">
        </asp:Label>
        <br />
        <br />

        <asp:Button
            ID="btnApplyLeave"
            runat="server"
            Text="Apply Leave"
            OnClick="btnApplyLeave_Click" />
        </asp:Button>
    </form>
</body>
</html>
