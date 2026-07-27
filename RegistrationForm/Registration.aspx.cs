using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace RegForm
{
    public partial class Registration : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["DBCS"].ConnectionString);
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                txtFName.Focus();

            UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {

            if (!Page.IsValid)
                return;

           
            if (Convert.ToDateTime(txtDOB.Text).AddYears(18) > DateTime.Today)
            {
                Response.Write("<script>alert('User should be 18 years completed.')</script>");
                return;
            }

            string query = "INSERT INTO Registration (Title,FirstName,LastName,Gender,DOB,Guardian,Address,Phone,Email,UserName,Password) VALUES (@Title,@FirstName,@LastName,@Gender,@DOB,@Guardian,@Address,@Phone,@Email,@UserName,@Password)";

            SqlCommand cmd = new SqlCommand(query, con);

            cmd.Parameters.AddWithValue("@Title", ddlTitle.SelectedValue);
            cmd.Parameters.AddWithValue("@FirstName", txtFName.Text);
            cmd.Parameters.AddWithValue("@LastName", txtLName.Text);
            cmd.Parameters.AddWithValue("@Gender", ddlGender.SelectedValue);
            cmd.Parameters.AddWithValue("@DOB", Convert.ToDateTime(txtDOB.Text));
            cmd.Parameters.AddWithValue("@Guardian", txtGuardian.Text);
            cmd.Parameters.AddWithValue("@Address", txtAddress.Text);
            cmd.Parameters.AddWithValue("@Phone", txtPhone.Text);
            cmd.Parameters.AddWithValue("@Email", txtEmail.Text);
            cmd.Parameters.AddWithValue("@UserName", txtUName.Text);
            cmd.Parameters.AddWithValue("@Password", txtPwd.Text);

            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();

            ControlClear();

            Response.Write("<script>alert('Record Added Successfully')</script>");
        }
        public void ControlClear()
        {
            ddlTitle.SelectedIndex = ddlGender.SelectedIndex = 0;

            txtFName.Text = txtLName.Text = txtDOB.Text = txtGuardian.Text = txtAddress.Text = txtPhone.Text = txtEmail.Text = txtUName.Text = txtPwd.Text = "";
            GenerateUserName();

        }
        public void GenerateUserName()
        {
            Random r = new Random();

            txtUName.Text = txtFName.Text + txtLName.Text + r.Next(100000, 999999);

        }

        protected void ddlTitle_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlTitle.SelectedValue == "Mr.")
                ddlGender.SelectedValue = "Male";
            else if (ddlTitle.SelectedValue == "Mrs." || ddlTitle.SelectedValue == "Miss")
                ddlGender.SelectedValue = "Female";
        }

        protected void txtFName_TextChanged(object sender, EventArgs e)
        {
            GenerateUserName();
        }

        protected void txtLName_TextChanged(object sender, EventArgs e)
        {
            GenerateUserName();
        }

        protected void btnGet_Click(object sender, EventArgs e)
        {
            Response.Redirect("GetData.aspx");
        }
    }
}