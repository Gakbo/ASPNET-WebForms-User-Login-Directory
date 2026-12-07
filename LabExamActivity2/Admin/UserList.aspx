<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UserList.aspx.cs" Inherits="LabExamActivity2.Admin.UserList" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>User List</title>
    <style type="text/css">
        .auto-style1 { width: 199px; }
        .auto-style2 { width: 199px; height: 38px; }
        .auto-style3 { height: 38px; }
        .auto-style4 { margin-right: 2px; }
        .auto-style5 { height: 38px; width: 242px; }
        .auto-style6 { width: 242px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table style="width: 100%;">
                <tr>
                    <td class="auto-style2">Select UserName</td>
                    <td class="auto-style5">
                        <%-- AppendDataBoundItems keeps the "Please Select" item above the user names --%>
                        <asp:DropDownList ID="DropDownList1" runat="server" AutoPostBack="True" AppendDataBoundItems="True"
                            DataSourceID="SqlDataSource1" DataTextField="UserName" DataValueField="UserName" 
                            OnSelectedIndexChanged="DropDownList1_SelectedIndexChanged">
                            <asp:ListItem Value="">Please Select a User Name</asp:ListItem>
                        </asp:DropDownList>
                        <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                            ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
                            SelectCommand="SELECT [UserId], [UserName] FROM [Users] ORDER BY [UserName]">
                        </asp:SqlDataSource>
                    </td>
                    <td class="auto-style3">
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" 
                            ControlToValidate="DropDownList1" InitialValue="" ErrorMessage="*">
                        </asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">&nbsp;</td>
                    <td class="auto-style6">
                        <%-- The grid has its own data source, filtered by the user picked in the drop-down list.
                             (It used to share SqlDataSource1, so filtering the grid also emptied the list.) --%>
                        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="auto-style4" 
                            DataKeyNames="UserId" DataSourceID="SqlDataSource2" Width="216px"
                            EmptyDataText="No users found.">
                            <Columns>
                                <asp:BoundField DataField="UserId" HeaderText="UserId" InsertVisible="False" ReadOnly="True" SortExpression="UserId" />
                                <asp:BoundField DataField="UserName" HeaderText="UserName" SortExpression="UserName" />
                                <asp:HyperLinkField DataNavigateUrlFields="UserId" 
                                    DataNavigateUrlFormatString="UserDetails.aspx?UserId={0}" 
                                    HeaderText="Details" Text="View Details" />
                            </Columns>
                        </asp:GridView>
                        <asp:SqlDataSource ID="SqlDataSource2" runat="server" 
                            ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
                            SelectCommand="SELECT [UserId], [UserName] FROM [Users] WHERE (@UserName = '' OR [UserName] = @UserName) ORDER BY [UserName]">
                            <SelectParameters>
                                <asp:ControlParameter Name="UserName" ControlID="DropDownList1" PropertyName="SelectedValue" Type="String" ConvertEmptyStringToNull="False" DefaultValue="" />
                            </SelectParameters>
                        </asp:SqlDataSource>
                    </td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style1">&nbsp;</td>
                    <td class="auto-style6">
                        <asp:LoginName ID="LoginName1" runat="server" FormatString="Signed in as {0}" />
                        &nbsp;|&nbsp;
                        <asp:LoginStatus ID="LoginStatus1" runat="server" LogoutAction="RedirectToLoginPage" />
                    </td>
                    <td>&nbsp;</td>
                </tr>
            </table>
        </div>
    </form>
</body>
</html>
