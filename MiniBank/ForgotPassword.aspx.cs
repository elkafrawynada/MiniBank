using System;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Text;
using System.Text.RegularExpressions;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MiniBank
{
    public partial class ForgotPassword : System.Web.UI.Page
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

        protected void btnReset_Click(object sender, EventArgs e)
        {
            string nationalId = txtNationalId.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string newPassword = txtNewPassword.Text.Trim();
            string confirmPassword = txtConfirmPassword.Text.Trim();

            // Validate inputs
            if (!ValidateInputs(nationalId, phone, newPassword, confirmPassword))
                return;

            string connectionString = "Data Source=DESKTOP-E9KF496\\SQLEXPRESS;Initial Catalog=Bank;Integrated Security=True";

            // First verify the user exists with matching national ID and phone
            string verifyQuery = "SELECT National_Id, PhoneNumber FROM Client WHERE National_Id = @NationalId AND PhoneNumber = @PhoneNumber";

            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                using (SqlCommand cmd = new SqlCommand(verifyQuery, conn))
                {
                    cmd.Parameters.AddWithValue("@NationalId", nationalId);
                    cmd.Parameters.AddWithValue("@PhoneNumber", phone);

                    conn.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (!reader.Read())
                        {
                            // No matching record found
                            ShowErrorMessage("No account found with the provided National ID and Phone Number combination.");
                            return;
                        }
                    }
                }

                // If we get here, verification passed - update the password
                string hashedPassword = ComputeSha256Hash(newPassword);
                string updateQuery = "UPDATE Client SET Password = @Password WHERE National_Id = @NationalId AND PhoneNumber = @PhoneNumber";

                using (SqlConnection conn = new SqlConnection(connectionString))
                using (SqlCommand cmd = new SqlCommand(updateQuery, conn))
                {
                    cmd.Parameters.AddWithValue("@Password", hashedPassword);
                    cmd.Parameters.AddWithValue("@NationalId", nationalId);
                    cmd.Parameters.AddWithValue("@PhoneNumber", phone);

                    conn.Open();
                    int rowsAffected = cmd.ExecuteNonQuery();

                    if (rowsAffected > 0)
                    {
                        ShowSuccessMessage("Password reset successfully! You can now login with your new password.");
                        // Clear the form
                        txtNationalId.Text = "";
                        txtPhone.Text = "";
                        txtNewPassword.Text = "";
                        txtConfirmPassword.Text = "";
                    }
                    else
                    {
                        ShowErrorMessage("Failed to reset password. Please try again.");
                    }
                }
            }
            catch (Exception ex)
            {
                ShowErrorMessage("An error occurred: " + ex.Message);
            }
        }

        private bool ValidateInputs(string nationalId, string phone, string newPassword, string confirmPassword)
        {
            // Check for empty fields
            if (string.IsNullOrEmpty(nationalId) || string.IsNullOrEmpty(phone) ||
                string.IsNullOrEmpty(newPassword) || string.IsNullOrEmpty(confirmPassword))
            {
                ShowErrorMessage("All fields are required.");
                return false;
            }

            // Validate National ID format (14 digits)
            if (!Regex.IsMatch(nationalId, @"^\d{14}$"))
            {
                ShowErrorMessage("National ID must be exactly 14 digits.");
                return false;
            }

            // Validate phone format (same as register page)
            if (!Regex.IsMatch(phone, @"^\+20\d{10}$"))
            {
                ShowErrorMessage("Invalid phone number. Format: +20XXXXXXXXXX");
                return false;
            }

            // Check password strength (you might want to add more requirements)
            if (newPassword.Length < 6)
            {
                ShowErrorMessage("Password must be at least 6 characters long.");
                return false;
            }

            // Check if passwords match
            if (newPassword != confirmPassword)
            {
                ShowErrorMessage("New password and confirmation password do not match.");
                return false;
            }

            return true;
        }

        private void ShowErrorMessage(string message)
        {
            lblMessage.Text = message;
            lblMessage.ForeColor = System.Drawing.Color.Red;
            lblMessage.CssClass = "message";
        }

        private void ShowSuccessMessage(string message)
        {
            lblMessage.Text = message;
            lblMessage.ForeColor = System.Drawing.ColorTranslator.FromHtml("#006d4d");
            lblMessage.CssClass = "success-message";
        }
    }
}