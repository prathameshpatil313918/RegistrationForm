<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Registration.aspx.cs" Inherits="RegForm.Registration" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Registration Form</title>

    <link href="Content/bootstrap.min.css" rel="stylesheet" />

    <style>
        body {
            background: #f4f6f9;
        }

        .registration-box {
            width: 100%;
            max-width: 700px;
            margin: 40px auto;
            background: #fff;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0,0,0,.2);
        }

        h2 {
            margin-bottom: 25px;
            font-weight: bold;
            color: #337ab7;
        }

        td {
            padding: 8px !important;
            vertical-align: middle !important;
        }

        .lbl {
            font-weight: bold;
            width: 180px;
        }

        .form-control {
            width: 100%;
        }

        .btn {
            width: 120px;
        }

        .required {
            color: red;
            font-weight: bold;
        }

        .error {
            color: red;
            font-size: 13px;
            display: block;
            margin-top: 3px;
        }


        /* Mobile Responsive */
        @media(max-width:768px) {
            .registration-box {
                margin: 15px;
                padding: 15px;
            }

            table, tbody, tr, td {
                display: block;
                width: 100%;
            }

            .lbl {
                width: 100%;
                padding-bottom: 5px !important;
            }

            td {
                padding: 5px !important;
            }

            h2 {
                font-size: 24px;
            }

            .btn {
                width: 100%;
                margin-bottom: 10px;
            }
        }
    </style>

</head>

<body>

    <form id="form1" runat="server">

        <div class="container">

            <div class="registration-box">

                <h2 class="text-center">Registration Form</h2>

                <table class="table table-borderless">

                    <tr>

                        <td class="lbl">Title <span class="required">*</span>
                        </td>

                        <td>

                            <asp:DropDownList ID="ddlTitle" runat="server" CssClass="form-control" AutoPostBack="True" OnSelectedIndexChanged="ddlTitle_SelectedIndexChanged">
                                <asp:ListItem Value="">-Select Title-</asp:ListItem>
                                <asp:ListItem>Mr.</asp:ListItem>
                                <asp:ListItem>Mrs.</asp:ListItem>
                                <asp:ListItem>Miss.</asp:ListItem>

                            </asp:DropDownList>

                            <asp:RequiredFieldValidator ID="rfvTitle" runat="server" ControlToValidate="ddlTitle" InitialValue="" ErrorMessage="Please select title." CssClass="error" Display="Dynamic" />
                        </td>

                    </tr>
                    <tr>

                        <td class="lbl">First Name <span class="required">*</span>
                        </td>

                        <td>

                            <asp:TextBox ID="txtFName" runat="server" CssClass="form-control" AutoPostBack="True" OnTextChanged="txtFName_TextChanged"></asp:TextBox>

                            <asp:RequiredFieldValidator ID="rfvFName" runat="server" ControlToValidate="txtFName" ErrorMessage="First Name is required." CssClass="error" Display="Dynamic" />

                            <asp:RegularExpressionValidator ID="revFName" runat="server" ControlToValidate="txtFName" ValidationExpression="^[A-Za-z ]+$" ErrorMessage="Only alphabets are allowed." CssClass="error" Display="Dynamic" />
                        </td>

                    </tr>

                    <tr>

                        <td class="lbl">Last Name <span class="required">*</span>
                        </td>

                        <td>

                            <asp:TextBox ID="txtLName" runat="server" CssClass="form-control" AutoPostBack="True" OnTextChanged="txtLName_TextChanged"></asp:TextBox>

                            <asp:RequiredFieldValidator ID="rfvLName" runat="server" ControlToValidate="txtLName" ErrorMessage="Last Name is required." CssClass="error" Display="Dynamic" />

                            <asp:RegularExpressionValidator ID="revLName" runat="server" ControlToValidate="txtLName" ValidationExpression="^[A-Za-z ]+$" ErrorMessage="Only alphabets are allowed." CssClass="error" Display="Dynamic" />
                        </td>

                    </tr>
                    <tr>

                        <td class="lbl">Gender <span class="required">*</span>
                        </td>

                        <td>

                            <asp:DropDownList ID="ddlGender" runat="server" CssClass="form-control" Enabled="False">

                                <asp:ListItem Value="">-Select Gender-</asp:ListItem>
                                <asp:ListItem>Male</asp:ListItem>
                                <asp:ListItem>Female</asp:ListItem>

                            </asp:DropDownList>

                        </td>

                    </tr>

                    <tr>

                        <td class="lbl">Date Of Birth <span class="required">*</span> </td>

                        <td>

                            <asp:TextBox ID="txtDOB" runat="server" CssClass="form-control" TextMode="Date"> </asp:TextBox>

                            <asp:RequiredFieldValidator ID="rfvDOB" runat="server" ControlToValidate="txtDOB" ErrorMessage="Date Of Birth is required." CssClass="error" Display="Dynamic" />


                        </td>

                    </tr>
                    <tr>

                        <td class="lbl">Guardian </td>

                        <td>

                            <asp:TextBox ID="txtGuardian" runat="server" CssClass="form-control"></asp:TextBox>

                        </td>

                    </tr>

                    <tr>

                        <td class="lbl">Address <span class="required">*</span>
                        </td>

                        <td>

                            <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3"></asp:TextBox>

                            <asp:RequiredFieldValidator ID="rfvAddress" runat="server" ControlToValidate="txtAddress" ErrorMessage="Address is required." CssClass="error" Display="Dynamic" />

                            <asp:RegularExpressionValidator ID="revAddress" runat="server" ControlToValidate="txtAddress" ValidationExpression="^.{10,200}$" ErrorMessage="Address must be at least 10 characters." CssClass="error" Display="Dynamic" />

                        </td>

                    </tr>
                    <tr>

                        <td class="lbl">Phone <span class="required">*</span>
                        </td>

                        <td>

                            <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" MaxLength="10"></asp:TextBox>

                            <asp:RequiredFieldValidator ID="rfvPhone" runat="server" ControlToValidate="txtPhone" ErrorMessage="Phone Number is required." CssClass="error" Display="Dynamic" />

                            <asp:RegularExpressionValidator ID="revPhone" runat="server" ControlToValidate="txtPhone" ValidationExpression="^[6-9][0-9]{9}$" ErrorMessage="Enter valid 10 digit mobile number." CssClass="error" Display="Dynamic" />

                        </td>

                    </tr>

                    <tr>

                        <td class="lbl">Email <span class="required">*</span>
                        </td>

                        <td>

                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email"></asp:TextBox>

                            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required." CssClass="error" Display="Dynamic" />

                            <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail" ValidationExpression="^\w+([-.+']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*$" ErrorMessage="Enter valid Email Address." CssClass="error" Display="Dynamic" />

                        </td>

                    </tr>
                    <tr>

                        <td class="lbl">Username
                        </td>

                        <td>
                            <asp:TextBox ID="txtUName" runat="server" CssClass="form-control" ReadOnly="True" Enabled="False"></asp:TextBox>

                        </td>

                    </tr>

                    <tr>

                        <td class="lbl">Password <span class="required">*</span>
                        </td>

                        <td>

                            <asp:TextBox ID="txtPwd" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>

                            <asp:RequiredFieldValidator ID="rfvPwd" runat="server" ControlToValidate="txtPwd" ErrorMessage="Password is required." CssClass="error" Display="Dynamic" />

                            <asp:RegularExpressionValidator ID="revPwd" runat="server" ControlToValidate="txtPwd" ValidationExpression="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@#$%^&+=!]).{8,}$" ErrorMessage="Password must contain Uppercase, Lowercase, Number and Special Character." CssClass="error" Display="Dynamic" />
                        </td>

                    </tr>

                    <tr>

                        <td class="lbl">Confirm Password <span class="required">*</span>
                        </td>

                        <td>

                            <asp:TextBox ID="txtConfirmPwd" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>

                            <asp:RequiredFieldValidator ID="rfvConfirmPwd" runat="server" ControlToValidate="txtConfirmPwd" ErrorMessage="Confirm Password is required." CssClass="error" Display="Dynamic" />

                            <asp:CompareValidator ID="cvPwd" runat="server" ControlToValidate="txtConfirmPwd" ControlToCompare="txtPwd" ErrorMessage="Passwords do not match." CssClass="error" Display="Dynamic" />

                        </td>

                    </tr>
                    <tr>

                        <td></td>

                        <td>

                            <asp:ValidationSummary ID="ValidationSummary1" runat="server" CssClass="alert alert-danger" HeaderText="Please correct the following errors:" DisplayMode="BulletList" />

                            <br />

                            <div class="mt-3">
                                <asp:Button ID="btnSave" runat="server" Text="Save" CssClass="btn btn-success me-2" OnClick="btnSave_Click" />

                                <asp:Button ID="btnGet" runat="server" Text="Get" CssClass="btn btn-primary" OnClick="btnGet_Click" CausesValidation="False" />
                            </div>

                        </td>

                    </tr>

                </table>

            </div>

        </div>

    </form>

    <script src="Scripts/bootstrap.min.js"></script>

</body>
</html>
