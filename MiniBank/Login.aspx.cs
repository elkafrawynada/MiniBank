using System;
using System.Data.SqlClient;
using System.Text;
using System.Web.UI;
using System.Security.Cryptography;

namespace MiniBank
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblMessage.Text = "";
            }
        }

        public static string ComputeSha256Hash(string rawData)
        {
            using (SHA256 sha256Hash = SHA256.Create())
            {
                byte[] bytes = sha256Hash.ComputeHash(Encoding.UTF8.GetBytes(rawData));
                StringBuilder builder = new StringBuilder();
                foreach (var b in bytes)
                    builder.Append(b.ToString("x2"));
                return builder.ToString();
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string nationalIdInput = txtUsername.Text.Trim();
            string passwordInput = txtPassword.Text.Trim();

           
            if (nationalIdInput == "admin" && passwordInput == "1234")
            {
                Session["UserRole"] = "Admin";
                Response.Redirect("Admin.aspx");
                return;
            }

            if (string.IsNullOrEmpty(nationalIdInput) || string.IsNullOrEmpty(passwordInput))
            {
                ShowErrorMessage("Please enter both Username and Password.");
                return;
            }

            string connectionString = "Data Source=DESKTOP-E9KF496\\SQLEXPRESS;Initial Catalog=Bank;Integrated Security=True";
            string query = "SELECT Password, Status ,User_Id FROM Client WHERE National_Id = @nationalIdInput";

            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@nationalIdInput", nationalIdInput);
                    conn.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            string storedPassword = reader["Password"].ToString();
                            int Status = Convert.ToInt32(reader["Status"]);
                            int User_Id= Convert.ToInt32(reader["User_Id"]);
                            
                            string hashedInputPassword = ComputeSha256Hash(passwordInput);
                            bool passwordOk = (storedPassword == hashedInputPassword);

                            if (passwordOk)
                            {
                                if (Status == 1) // active
                                {
                                    Session["User_Id"] = nationalIdInput;
                                    Session["ClientId"] = User_Id;
                                    Response.Redirect("Client.aspx");
                                }
                                else
                                {
                                    ShowErrorMessage(GetStatusMessage(Status));
                                }
                            }
                            else
                            {
                                ShowErrorMessage("Incorrect password.");
                            }
                        }
                        else
                        {
                            ShowErrorMessage("National ID not found.");
                        }
                    }
                }
            }
            catch (Exception)
            {
                ShowErrorMessage("An error occurred. Please try again later.");
            }
        }

        private string GetStatusMessage(int status)
        {
            switch (status)
            {
                case 3: return "Your account is pending approval.";
                case 4: return "Your account has been rejected.";
                case 2: return "Your account is closed.";
                default: return "Your account status is unknown. Please contact support.";
            }
        }

        private void ShowErrorMessage(string message)
        {
            lblMessage.Text = message;
            lblMessage.ForeColor = System.Drawing.Color.Red;
        }
    }
}
