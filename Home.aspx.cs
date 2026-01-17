using System;
using System.Web.UI;

namespace FinalProject
{
    public partial class Home : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void BtnHome_Click(object sender, EventArgs e)
        {
            Response.Redirect("Home.aspx");
        }

        protected void BtnAbout_Click(object sender, EventArgs e)
        {
            Response.Redirect("About.aspx");
        }

        protected void BtnContact_Click(object sender, EventArgs e)
        {
            Response.Redirect("Contact.aspx");
        }

        protected void BtnLogin_Click(object sender, EventArgs e)
        {
            Response.Redirect("StudentLogin.aspx");
        }

        // ✅ THIS METHOD FIXES YOUR ERROR
        protected void BtnSearch_Click(object sender, EventArgs e)
        {
            Response.Redirect("StudentSearch.aspx"); // change page name if needed
        }

        protected void BtnRegister_Click(object sender, EventArgs e)
        {
            Response.Redirect("StudentRegister.aspx");
        }
    }
}
