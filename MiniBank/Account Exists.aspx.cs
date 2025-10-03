using System;

namespace MiniBank
{
    public partial class AccountExists : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // You can customize the message if needed
                if (Request.QueryString["message"] != null)
                {
                    lblErrorMessage.Text = Server.UrlDecode(Request.QueryString["message"]);
                }
            }
        }

        protected void btnGoToLogin_Click(object sender, EventArgs e)
        {
            Response.Redirect("Login.aspx");
        }

        protected void btnGoBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("Register.aspx");
        }
    }
}