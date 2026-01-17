using System;
using System.Data.SqlClient;
using System.Web.UI;

namespace Project
{
    public partial class ForgotPassword : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e) { }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            // Validate input
            if (string.IsNullOrWhiteSpace(txtRegNo.Text) ||
                string.IsNullOrWhiteSpace(txtNewPassword.Text) ||
                string.IsNullOrWhiteSpace(txtConfirmPassword.Text))
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "All fields are required!";
                return;
            }

            if (txtNewPassword.Text != txtConfirmPassword.Text)
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Passwords do not match!";
                return;
            }

            string connStr = @"Data Source=LAPTOP-R5T8RPSP\SQLEXPRESS;Initial Catalog=NewRegister;Integrated Security=True";

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string checkQuery = "SELECT * FROM Students WHERE RegistrationNumber=@RegNo";
                using (SqlCommand cmdCheck = new SqlCommand(checkQuery, con))
                {
                    cmdCheck.Parameters.AddWithValue("@RegNo", txtRegNo.Text);
                    con.Open();
                    SqlDataReader reader = cmdCheck.ExecuteReader();
                    if (reader.HasRows)
                    {
                        reader.Close(); // Close reader before updating

                        string updateQuery = "UPDATE Students SET Password=@Password WHERE RegistrationNumber=@RegNo";
                        using (SqlCommand cmdUpdate = new SqlCommand(updateQuery, con))
                        {
                            cmdUpdate.Parameters.AddWithValue("@Password", txtNewPassword.Text);
                            cmdUpdate.Parameters.AddWithValue("@RegNo", txtRegNo.Text);

                            cmdUpdate.ExecuteNonQuery();
                            lblMessage.ForeColor = System.Drawing.Color.Green;
                            lblMessage.Text = "Password reset successfully!";
                        }
                    }
                    else
                    {
                        lblMessage.ForeColor = System.Drawing.Color.Red;
                        lblMessage.Text = "Invalid Registration Number!";
                    }
                    con.Close();
                }
            }

            // Clear form
            txtRegNo.Text = "";
            txtNewPassword.Text = "";
            txtConfirmPassword.Text = "";
        }
    }
}
