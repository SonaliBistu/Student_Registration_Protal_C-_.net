using System;
using System.Data.SqlClient;

namespace Project
{
    public partial class StudentProfile : System.Web.UI.Page
    {
        // Direct connection string
        string cs = @"Data Source=LAPTOP-R5T8RPSP\SQLEXPRESS;Initial Catalog=NewRegister;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            // ✅ Check if user is logged in
            if (Session["RegNo"] == null)
            {
                Response.Redirect("StudentLogin.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadProfile();
            }
        }

        private void LoadProfile()
        {
            string regNo = Session["RegNo"].ToString();

            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = "SELECT * FROM Students WHERE RegistrationNumber=@RegNo";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@RegNo", regNo);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    lblRegNo.Text = dr["RegistrationNumber"].ToString();
                    lblFirstName.Text = dr["FirstName"].ToString();
                    lblLastName.Text = dr["LastName"].ToString();
                    lblEmail.Text = dr["Gmail"].ToString();  // ✅ Gmail column
                    lblPhone.Text = dr["Phone"].ToString();
                    lblGender.Text = dr["Gender"].ToString();
                    lblDOB.Text = Convert.ToDateTime(dr["DOB"]).ToShortDateString();
                    lblAddress.Text = dr["Address"].ToString();

                    imgPhoto.ImageUrl = dr["PhotoPath"] != DBNull.Value
                                         ? dr["PhotoPath"].ToString()
                                         : "photo/default.png"; // default photo if null
                }
            }
        }

        protected void btnEdit_Click(object sender, EventArgs e)
        {
            // Redirect to edit page
            Response.Redirect("StudentEdit.aspx");
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Response.Redirect("Home.aspx");
        }
        
    }
}
