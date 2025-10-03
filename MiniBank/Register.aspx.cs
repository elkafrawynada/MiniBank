using System;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Text;
using System.Text.RegularExpressions;
using System.Web.UI;

namespace MiniBank
{
    public partial class Register : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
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

        protected void ddlIdType_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (ddlIdType.SelectedValue == "Passport ID")
            {
                txtIdNumber.Attributes["placeholder"] = "Enter Passport Number";
            }
            else
            {
                txtIdNumber.Attributes["placeholder"] = "Enter 14-digit National ID";
            }
        }

        protected void btnCreateAccount_Click(object sender, EventArgs e)
        {
            if (!ValidateInputs())
                return;

            string connectionString = "Data Source=DESKTOP-E9KF496\\SQLEXPRESS;Initial Catalog=Bank;Integrated Security=True";

            string querymatch = "SELECT National_Id, Status FROM Client WHERE National_Id = @National_Id";

            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                using (SqlCommand cmd = new SqlCommand(querymatch, conn))
                {
                    // ✅ إصلاح: إضافة الـ parameter
                    cmd.Parameters.AddWithValue("@National_Id", txtIdNumber.Text.Trim());
                    conn.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            string National_Id = reader["National_Id"].ToString();
                            string Status = reader["Status"].ToString();

                            if (Status != "1")
                            {
                                Response.Redirect("Account Exists.aspx");
                                return;
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                Response.Write("Error: " + ex.Message);
            }

            // تخزين الباسورد مشفر
            string hashedPassword = ComputeSha256Hash(Password.Text.Trim());
            string query = "INSERT INTO Client (First_Name, Last_Name, Address, PhoneNumber, Mail, National_Id, Gender_Id, Password, Status) " +
                           "VALUES (@First_Name, @Last_Name, @Address, @PhoneNumber, @Mail, @National_Id, @Gender_Id, @Password, 3)";

            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Gender_Id", ddlGender.SelectedValue);
                    cmd.Parameters.AddWithValue("@National_Id", txtIdNumber.Text.Trim());
                    cmd.Parameters.AddWithValue("@First_Name", txtFirstName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Last_Name", txtLastName.Text.Trim());
                    cmd.Parameters.AddWithValue("@PhoneNumber", txtPhone.Text.Trim());
                    cmd.Parameters.AddWithValue("@Mail", txtEmail.Text.Trim());
                    cmd.Parameters.AddWithValue("@Address", txtAddress.Text.Trim());
                    cmd.Parameters.AddWithValue("@Password", hashedPassword);

                    conn.Open();
                    cmd.ExecuteNonQuery();
                }
                Response.Redirect("Success.aspx");
            }
            catch (Exception ex)
            {
                Response.Write("Error: " + ex.Message);
            }
        }

        private bool ValidateInputs()
        {
            if (string.IsNullOrWhiteSpace(txtFirstName.Text) ||
                string.IsNullOrWhiteSpace(txtLastName.Text) ||
                string.IsNullOrWhiteSpace(txtAddress.Text) ||
                string.IsNullOrWhiteSpace(txtPhone.Text) ||
                string.IsNullOrWhiteSpace(txtEmail.Text) ||
                string.IsNullOrWhiteSpace(txtIdNumber.Text) ||
                string.IsNullOrWhiteSpace(Password.Text) ||
                string.IsNullOrWhiteSpace(ddlGender.SelectedValue))
            {
                Response.Write("<script>alert('Please fill in all fields.');</script>");
                return false;
            }

            if (!Regex.IsMatch(txtPhone.Text, @"^\+20\d{10}$"))
            {
                Response.Write("<script>alert('Invalid phone number. Format: +20XXXXXXXXXX');</script>");
                return false;
            }

            if (!Regex.IsMatch(txtEmail.Text, @"^[^@\s]+@[^@\s]+\.[^@\s]+$"))
            {
                Response.Write("<script>alert('Invalid email format.');</script>");
                return false;
            }

            if (ddlIdType.SelectedValue == "National ID" && !Regex.IsMatch(txtIdNumber.Text, @"^\d{14}$"))
            {
                Response.Write("<script>alert('National ID must be exactly 14 digits.');</script>");
                return false;
            }

            return true;
        }
    }
}
