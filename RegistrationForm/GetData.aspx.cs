using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Net;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;

namespace RegForm
{
    public partial class GetData : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["DBCS"].ConnectionString);
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                BindGrid();

        }
        public void BindGrid()
        {
            string query = "Select * from Registration Order By Id DESC";

            SqlDataAdapter da = new SqlDataAdapter(query, con);

            DataTable dt = new DataTable();

            da.Fill(dt);

            gvRegistration.DataSource = dt;
            gvRegistration.DataBind();

           
        }

        protected void gvRegistration_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvRegistration.EditIndex = -1;
            BindGrid();
        }

        protected void gvRegistration_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int id = Convert.ToInt32(gvRegistration.DataKeys[e.RowIndex].Value);

            string query = "Update Registration Set Title = @Title,FirstName = @FirstName,LastName = @LastName,Gender = @Gender,DOB = @DOB,Guardian = @Guardian,Address = @Address,Phone = @Phone,Email = @Email,UserName = @UserName,Password = @Password Where Id = @Id"; 
            SqlCommand cmd = new SqlCommand(query, con);

            cmd.Parameters.AddWithValue("@Title", e.NewValues["Title"]);
            cmd.Parameters.AddWithValue("@FirstName", e.NewValues["FirstName"]);
            cmd.Parameters.AddWithValue("@LastName", e.NewValues["LastName"]);
            cmd.Parameters.AddWithValue("@Gender", e.NewValues["Gender"]);
            cmd.Parameters.AddWithValue("@DOB", Convert.ToDateTime(e.NewValues["DOB"]));
            cmd.Parameters.AddWithValue("@Guardian", e.NewValues["Guardian"]);
            cmd.Parameters.AddWithValue("@Address", e.NewValues["Address"]);
            cmd.Parameters.AddWithValue("@Phone", e.NewValues["Phone"]);
            cmd.Parameters.AddWithValue("@Email", e.NewValues["Email"]);
            cmd.Parameters.AddWithValue("@UserName", e.NewValues["UserName"]);
            cmd.Parameters.AddWithValue("@Password", e.NewValues["Password"]);
            cmd.Parameters.AddWithValue("@Id", id);

            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();
            gvRegistration.EditIndex = -1;
            BindGrid();
        }

        protected void gvRegistration_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int id= Convert.ToInt32(gvRegistration.DataKeys[e.RowIndex].Value);
            string query = "Delete From Registration Where Id=@Id";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@Id", id);
            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();

            BindGrid();
        }

        protected void gvRegistration_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvRegistration.EditIndex = e.NewEditIndex;
            BindGrid();
        }


        protected void btnBack_Click(object sender, EventArgs e)
        {

            Response.Redirect("Registration.aspx");
        }
    }
}