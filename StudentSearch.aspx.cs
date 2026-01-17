using System;
using System.Data.SqlClient;

namespace FinalProject
{
    public partial class StudentView : System.Web.UI.Page
    {
        string cs = @"Data Source=.\SQLEXPRESS;Initial Catalog=NewRegister;Integrated Security=True";

        protected void btnView_Click(object sender, EventArgs e)
        {
            string regNo = txtRegNo.Text.Trim();

            if (string.IsNullOrEmpty(regNo))
            {
                lblMsg.Text = "❌ Please enter Registration Number";
                divDetails.Visible = false;
                return;
            }

            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = "SELECT * FROM Students WHERE RegistrationNumber=@RegNo";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@RegNo", regNo);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    lblFirstName.Text = dr["FirstName"].ToString();
                    lblLastName.Text = dr["LastName"].ToString();
                    lblGmail.Text = dr["Gmail"].ToString();
                    lblPhone.Text = dr["Phone"].ToString();
                    lblGender.Text = dr["Gender"].ToString();
                    lblDOB.Text = Convert.ToDateTime(dr["DOB"]).ToString("yyyy-MM-dd");
                    lblAddress.Text = dr["Address"].ToString();

                    string photoPath = dr["PhotoPath"] != DBNull.Value ? dr["PhotoPath"].ToString() : "~/photo/default.png";
                    imgPhoto.ImageUrl = photoPath;

                    divDetails.Visible = true;
                    lblMsg.Text = "";
                }
                else
                {
                    lblMsg.Text = "❌ Student not found";
                    divDetails.Visible = false;
                }
            }
        }
    }
}
