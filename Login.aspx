<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Practical5.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login Page</title>
</head>
<body>
    <form id="form1" runat="server">
        <h1>Login</h1>
        <table>
            <tr>
                <td>User ID:</td>
            <td>
                <asp:TextBox
                    ID="txtUserID"
                    runat="server">
                </asp:TextBox>
            </td> 
            </tr>

            <tr>
                <td>Password:</td>
            <td>
                <asp:TextBox
                    ID="txtPassword"
                    runat="server"
                    TextMode="Password">
                </asp:TextBox>
            </td>
            </tr>

            <tr>
                <td></td>
            <td>
                <asp:CheckBox
                    ID="chkRememberMe"
                    runat="server"
                    Text="Remember me" />
            </td>
            </tr>

            <tr>
            <td colspan="2">
                <asp:Button
                    ID="btnLogin"
                    runat="server"
                    Text="Login"
                    OnClick="btnLogin_Click" />
            </td>
        </tr>

        <tr>
            <td colspan="2">
                <asp:Label
                    ID="Label1"
                    runat="server"
                    ForeColor="Red"
                    Font-Bold="True">
                </asp:Label>
            </td>
        </tr>
        </table>
        <asp:Label ID="lblMessage" runat="server" Font-Bold="true"></asp:Label>
    </form>
</body>
</html>
