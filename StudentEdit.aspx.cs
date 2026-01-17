using System;
using System.Data.SqlClient;
using System.IO;

namespace FinalProject
{
    public partial class StudentEdit : System.Web.UI.Page
    {
        string cs = @"Data Source=.\SQLEXPRESS;Initial Catalog=NewRegister;Integrated Security=True";

        protected void btnLoad_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = "SELECT * FROM Students WHERE RegistrationNumber=@RegNo";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@RegNo", txtRegNo.Text.Trim());

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    txtFirstName.Text = dr["FirstName"].ToString();
                    txtLastName.Text = dr["LastName"].ToString();
                    txtGmail.Text = dr["Gmail"].ToString();
                    txtPhone.Text = dr["Phone"].ToString();
                    ddlGender.SelectedValue = dr["Gender"].ToString();
                    txtDOB.Text = Convert.ToDateTime(dr["DOB"]).ToString("yyyy-MM-dd");
                    txtAddress.Text = dr["Address"].ToString();

                    // Show current photo
                    if (dr["PhotoPath"] != DBNull.Value && !string.IsNullOrEmpty(dr["PhotoPath"].ToString()))
                        imgPhoto.ImageUrl = dr["PhotoPath"].ToString();
                    else
                        imgPhoto.ImageUrl = "~/photo/default.png";

                    lblMsg.Text = "";
                }
                else
                {
                    lblMsg.Text = "❌ Student not found";
                }
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                string photoPath = imgPhoto.ImageUrl; // keep current by default

                // If new photo uploaded
                if (fuPhoto.HasFile)
                {
                    string folder = Server.MapPath("~/StudentPhoto/");
                    if (!Directory.Exists(folder))
                        Directory.CreateDirectory(folder);

                    // Delete old photo if exists
                    string oldFile = Server.MapPath(photoPath);
                    if (File.Exists(oldFile) && !photoPath.EndsWith("default.png"))
                        File.Delete(oldFile);

                    string fileName = txtRegNo.Text + "_" + Path.GetFileName(fuPhoto.FileName);
                    photoPath = "~/StudentPhoto/" + fileName;
                    fuPhoto.SaveAs(Path.Combine(folder, fileName));
                }

                string query = @"UPDATE Students SET
                                 FirstName=@FirstName,
                                 LastName=@LastName,
                                 Gmail=@Gmail,
                                 Phone=@Phone,
                                 Gender=@Gender,
                                 DOB=@DOB,
                                 Address=@Address,
                                 PhotoPath=@PhotoPath
                                 WHERE RegistrationNumber=@RegNo";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@FirstName", txtFirstName.Text);
                cmd.Parameters.AddWithValue("@LastName", txtLastName.Text);
                cmd.Parameters.AddWithValue("@Gmail", txtGmail.Text);
                cmd.Parameters.AddWithValue("@Phone", txtPhone.Text);
                cmd.Parameters.AddWithValue("@Gender", ddlGender.SelectedValue);
                cmd.Parameters.AddWithValue("@DOB", txtDOB.Text);
                cmd.Parameters.AddWithValue("@Address", txtAddress.Text);
                cmd.Parameters.AddWithValue("@PhotoPath", photoPath);
                cmd.Parameters.AddWithValue("@RegNo", txtRegNo.Text);

                cmd.ExecuteNonQuery();

                lblMsg.Text = "✅ Student updated successfully";
                lblMsg.ForeColor = System.Drawing.Color.Green;

                imgPhoto.ImageUrl = photoPath; // refresh displayed photo
            }
        }
    }
}
