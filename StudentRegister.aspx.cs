using System;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;

namespace Project
{
    public partial class StudentRegister : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e) { }

        private string GenerateRegistrationNumber()
        {
            return "REG" + DateTime.Now.ToString("yyyyMMddHHmmss");
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            // Validate all required fields
            if (string.IsNullOrWhiteSpace(txtFirstName.Text) ||
                string.IsNullOrWhiteSpace(txtLastName.Text) ||
                string.IsNullOrWhiteSpace(txtGmail.Text) ||
                string.IsNullOrWhiteSpace(txtPhone.Text) ||
                string.IsNullOrWhiteSpace(ddlGender.SelectedValue) ||
                string.IsNullOrWhiteSpace(txtDOB.Text) ||
                string.IsNullOrWhiteSpace(txtAddress.Text) ||
                string.IsNullOrWhiteSpace(txtPassword.Text) ||
                string.IsNullOrWhiteSpace(txtConfirmPassword.Text))
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "All fields are required!";
                return;
            }

            if (txtPassword.Text != txtConfirmPassword.Text)
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Passwords do not match!";
                return;
            }

            string photoPath = "";
            if (fuPhoto.HasFile)
            {
                string fileName = Path.GetFileName(fuPhoto.PostedFile.FileName);
                photoPath = "~/StudentPhoto/" + fileName;
                fuPhoto.SaveAs(Server.MapPath(photoPath));
            }

            string registrationNumber = GenerateRegistrationNumber();

            string connStr = @"Data Source=LAPTOP-R5T8RPSP\SQLEXPRESS;Initial Catalog=NewRegister;Integrated Security=True";

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "INSERT INTO Students(RegistrationNumber, FirstName, LastName, Gmail, Phone, Gender, DOB, Address, Password, PhotoPath) " +
                               "VALUES(@RegNo, @FirstName, @LastName, @Gmail, @Phone, @Gender, @DOB, @Address, @Password, @PhotoPath)";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@RegNo", registrationNumber);
                    cmd.Parameters.AddWithValue("@FirstName", txtFirstName.Text);
                    cmd.Parameters.AddWithValue("@LastName", txtLastName.Text);
                    cmd.Parameters.AddWithValue("@Gmail", txtGmail.Text);
                    cmd.Parameters.AddWithValue("@Phone", txtPhone.Text);
                    cmd.Parameters.AddWithValue("@Gender", ddlGender.SelectedValue);
                    cmd.Parameters.AddWithValue("@DOB", txtDOB.Text);
                    cmd.Parameters.AddWithValue("@Address", txtAddress.Text);
                    cmd.Parameters.AddWithValue("@Password", txtPassword.Text);
                    cmd.Parameters.AddWithValue("@PhotoPath", photoPath);

                    con.Open();
                    cmd.ExecuteNonQuery();
                    con.Close();
                }
            }

            lblMessage.ForeColor = System.Drawing.Color.Green;
            lblMessage.Text = $"Student Registered Successfully! Your Registration Number is: {registrationNumber}";

            // Clear form
            txtFirstName.Text = "";
            txtLastName.Text = "";
            txtGmail.Text = "";
            txtPhone.Text = "";
            ddlGender.SelectedIndex = 0;
            txtDOB.Text = "";
            txtAddress.Text = "";
            txtPassword.Text = "";
            txtConfirmPassword.Text = "";
        }
    }
}
