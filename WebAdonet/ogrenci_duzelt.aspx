<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ogrenci_duzelt.aspx.cs" Inherits="WebAdonet.ogrenci_duzelt" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            height: 23px;
        }
        .auto-style2 {
            height: 23px;
            width: 513px;
        }
        .auto-style3 {
            width: 513px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table style="width:100%;">
                <tr>
                    <td class="auto-style2">
                        <asp:Label ID="Label1" runat="server" Text="Öğrencinin Adı:"></asp:Label>
                    </td>
                    <td class="auto-style1">
                        <asp:TextBox ID="TextBox1" runat="server" Width="227px"></asp:TextBox>
                    </td>
                    <td class="auto-style1"></td>
                </tr>
                <tr>
                    <td class="auto-style3">
                        <asp:Label ID="Label2" runat="server" Text="Öğrencinin Soyadı:"></asp:Label>
                    </td>
                    <td>
                        <asp:TextBox ID="TextBox2" runat="server" style="margin-left: 0px" Width="240px"></asp:TextBox>
                        <asp:HiddenField ID="HidOgrecni" runat="server" />
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style3">
                        <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="ogrenci.aspx">Geri Git</asp:HyperLink>
                    </td>
                    <td>
                        <asp:Button ID="Button1" runat="server" Height="60px" OnClick="Button1_Click" Text="Düzelt" Width="102px" />
                    </td>
                    <td>&nbsp;</td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
