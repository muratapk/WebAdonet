<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Ogrenci.aspx.cs" Inherits="WebAdonet.Ogrenci" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            height: 23px;
            margin-left: 120px;
        }
        .auto-style2 {
            width: 332px;
        }
        .auto-style3 {
            height: 23px;
            width: 332px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table style="width:100%;">
                <tr>
                    <td class="auto-style2">&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style2">&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style3">
                        <asp:Label ID="Label1" runat="server" Text="Öğrencinin Adı"></asp:Label>
                    </td>
                    <td class="auto-style1">
                        <asp:TextBox ID="TextBox1" runat="server" Width="212px"></asp:TextBox>
                    </td>
                    <td class="auto-style1"></td>
                </tr>
                <tr>
                    <td class="auto-style3">
                        <asp:Label ID="Label2" runat="server" Text="Soyadınız"></asp:Label>
                    </td>
                    <td class="auto-style1">
                        <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
                    </td>
                    <td class="auto-style1">&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style3">&nbsp;</td>
                    <td class="auto-style1">
                        <asp:Button ID="Button1" runat="server" Height="45px" OnClick="Button1_Click" Text="Ekle" Width="97px" />
                    </td>
                    <td class="auto-style1">&nbsp;</td>
                </tr>
            </table>
        </div>
        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" Height="193px" Width="295px">
            <Columns>
                <asp:BoundField DataField="ad" HeaderText="Öğrenci Adı" />
                <asp:BoundField DataField="soyad" HeaderText="Öğrenci Soyadı" />
                <asp:HyperLinkField DataNavigateUrlFields="OgrenciId" DataNavigateUrlFormatString="ogrenci_duzelt.aspx?id={0}" DataTextField="OgrenciId" DataTextFormatString="Düzelt" HeaderText="Düzeltme" Text="Düzeltme" />
                <asp:HyperLinkField DataNavigateUrlFields="OgrenciId" DataNavigateUrlFormatString="ogrenci_sil.aspx?id={0}" DataTextField="OgrenciId" DataTextFormatString="Silme" HeaderText="Silme" Text="Silme" />
            </Columns>
        </asp:GridView>
    </form>
</body>
</html>
