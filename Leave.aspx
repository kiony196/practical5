<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Leave.aspx.cs" Inherits="Practical5.Leave" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <h1>Leave Application</h1>

        <table>
            <tr>
                <td>Name:</td>
                <td>
                    <asp:TextBox ID="txtName" runat="server"></asp:TextBox> 
                </td>
            </tr>

            <tr>
                <td>Leave Date</td>
                <td>
                    <asp:Label ID="lblLeaveDate" runat="server" Font-Bold="True"></asp:Label>
                </td>
            </tr>

            <tr>
                <td>Leave Type</td>
                <td>
                    <asp:DropDownList ID="ddlLeaveType" runat="server">
                        <asp:ListItem Value="Sick">Sick</asp:ListItem>
                        <asp:ListItem Value="Casual">Casual</asp:ListItem>
                        <asp:ListItem Value="Other">Other</asp:ListItem>
                    </asp:DropDownList>
                </td>
            </tr>

            <tr>
                <td>Reason</td>
                <td>
                    <asp:TextBox ID="txtReason" runat="server" TextMode="MultiLine" Rows="4" Columns="30"></asp:TextBox>
                </td>
            </tr>

            <tr>
                <td>Load Adjusted With:</td>
                <td>
                    <asp:TextBox ID="txtLoadAdjustedWith" runat="server"></asp:TextBox>
                </td>
            </tr>

            <tr>
                <td colspan="2">
                    <asp:Button ID="btnSubmit" runat="server" Text="Submit Leave" OnClick="btnSubmit_Click"/>
                </td>
            </tr>

            <tr>
                <td colspan="2">
                    <asp:Label ID="lblMessage" runat="server" Font-Bold="True"></asp:Label>
                </td>
            </tr>

            <tr>
            <td colspan="2">

                <asp:Button
                    ID="btnLogout"
                    runat="server"
                    Text="Logout"
                    OnClick="btnLogout_Click" />

            </td>
        </tr>
        </table>
    </form>
</body>
</html>
