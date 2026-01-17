using System;
using System.Data.SqlClient;

namespace Project
{
    public partial class StudentLogin : System.Web.UI.Page
    {
        // Direct connection string
        string cs = @"Data Source=LAPTOP-R5T8RPSP\SQLEXPRESS;Initial Catalog=NewRegister;Integrated Security=True";

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = "SELECT RegistrationNumber FROM Students WHERE RegistrationNumber=@RegNo AND Password=@Password";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@RegNo", txtRegNo.Text.Trim());
                cmd.Parameters.AddWithValue("@Password", txtPassword.Text.Trim());

                con.Open();
                object result = cmd.ExecuteScalar();

                if (result != null)
                {
                    // ✅ Save RegistrationNumber in session
                    Session["RegNo"] = result.ToString();

                    // ✅ Redirect to profile page
                    Response.Redirect("StudentProfile.aspx");
                }
                else
                {
                    lblMessage.Text = "Invalid Registration Number or Password";
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                }
            }
        }
    }
}
