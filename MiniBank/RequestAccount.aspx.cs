using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace MiniBank
{
    public partial class RequestAccount : Page
    {
        string connectionString = "Data Source=DESKTOP-E9KF496\\SQLEXPRESS;Initial Catalog=Bank;Integrated Security=True";
        public bool HasExistingAccounts { get; set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["ClientId"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                // Load client name and initials
                LoadClientInfo();

                // Set current date and time
                lblDateTime.Text = DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss");
                lblUserLogin.Text = Session["Username"]?.ToString() ?? "User";
            }
        }

        // Methods for status classes
        public string GetStatusClass(string status)
        {
            switch (status)
            {
                case "Active": return "status-active";
                case "Pending": return "status-pending";
                default: return "status-inactive";
            }
        }

        public string GetBadgeClass(string status)
        {
            switch (status)
            {
                case "Active": return "badge-active";
                case "Pending": return "badge-pending";
                default: return "badge-inactive";
            }
        }

        private void LoadClientInfo()
        {
            try
            {
                int clientId = Convert.ToInt32(Session["ClientId"]);
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    string query = "SELECT First_Name, Last_Name, Full_Name FROM Client WHERE User_Id = @ClientId";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@ClientId", clientId);

                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();

                    if (reader.Read())
                    {
                        string firstName = reader["First_Name"].ToString();
                        string lastName = reader["Last_Name"].ToString();
                        string fullName = reader["Full_Name"].ToString();

                        // Use Full_Name if available, otherwise combine First_Name and Last_Name
                        if (string.IsNullOrEmpty(fullName))
                            fullName = $"{firstName} {lastName}";

                        lblClientFullName.Text = fullName;

                        // Set client initials in the avatar
                        if (!string.IsNullOrEmpty(firstName) && !string.IsNullOrEmpty(lastName))
                        {
                            clientInitials.InnerText = $"{firstName[0]}{lastName[0]}".ToUpper();
                        }
                    }
                    reader.Close();

                    // Load existing accounts to display in the summary
                    LoadExistingAccounts();
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error loading client info: {ex.Message}");
            }
        }

        private void LoadExistingAccounts()
        {
            try
            {
                int clientId = Convert.ToInt32(Session["ClientId"]);
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    string query = @"SELECT 
                                    CASE 
                                        WHEN Account_type = 1 THEN 'Saving' 
                                        WHEN Account_type = 2 THEN 'Current'
                                        ELSE 'Other'
                                    END as AccountType,
                                    Currency,
                                    CASE 
                                        WHEN Status = 1 THEN 'Active' 
                                        WHEN Status = 2 THEN 'Inactive'
                                        WHEN Status = 3 THEN 'Pending'
                                        ELSE 'Unknown'
                                    END as StatusText
                                    FROM Account
                                    WHERE User_Id = @ClientId
                                    ORDER BY Status, Account_type";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@ClientId", clientId);

                    conn.Open();
                    SqlDataAdapter adapter = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    adapter.Fill(dt);

                    // Bind the existing accounts to the repeater
                    rptExistingAccounts.DataSource = dt;
                    rptExistingAccounts.DataBind();

                    // Check if there are any accounts
                    HasExistingAccounts = (dt.Rows.Count > 0);

                    // Show or hide the no accounts message based on HasExistingAccounts
                    noAccountsMessage.Visible = !HasExistingAccounts;
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error loading existing accounts: {ex.Message}");
                // Show error message
                noAccountsMessage.Visible = true;
                noAccountsMessage.InnerText = "Error loading accounts. Please try again.";
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            lblMessage.Text = "";
            pnlMessage.Visible = true;

            int clientId = Convert.ToInt32(Session["ClientId"]);
            int accountType = Convert.ToInt32(ddlAccType.SelectedValue);
            string currency = ddlCurrency.SelectedValue;

            // Validation
            if (accountType == 0 || currency == "0" || string.IsNullOrEmpty(currency))
            {
                lblMessage.Text = "Please select both account type and currency.";
                pnlMessage.CssClass = "message message-error";
                return;
            }

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();

                // Check for existing account of same type and currency
                string checkQuery = @"SELECT Account_Id 
                                      FROM Account 
                                      WHERE User_Id=@UserId AND Account_type=@AccType AND Currency=@Currency";
                SqlCommand cmdCheck = new SqlCommand(checkQuery, conn);
                cmdCheck.Parameters.AddWithValue("@UserId", clientId);
                cmdCheck.Parameters.AddWithValue("@AccType", accountType);
                cmdCheck.Parameters.AddWithValue("@Currency", currency);

                SqlDataReader reader = cmdCheck.ExecuteReader();
                if (reader.HasRows)
                {
                    lblMessage.Text = "You already have an account with this type and currency.";
                    pnlMessage.CssClass = "message message-error";
                    reader.Close();
                    return;
                }
                reader.Close();

                // Insert new account request
                string insertQuery = @"INSERT INTO Account 
                                       (Account_type, User_Id, Status, Created_At, Currency, Account_balance, IBAN) 
                                       VALUES (@AccType, @UserId, 3, GETDATE(), @Currency, 1000, NULL)"; // Status 3 = Pending
                SqlCommand cmdInsert = new SqlCommand(insertQuery, conn);
                cmdInsert.Parameters.AddWithValue("@AccType", accountType);
                cmdInsert.Parameters.AddWithValue("@UserId", clientId);
                cmdInsert.Parameters.AddWithValue("@Currency", currency);

                int rows = cmdInsert.ExecuteNonQuery();
                if (rows > 0)
                {
                    lblMessage.Text = "Your account request has been submitted and is pending approval.";
                    pnlMessage.CssClass = "message message-success";
                    ddlAccType.SelectedIndex = 0;
                    ddlCurrency.SelectedIndex = 0;

                    // Refresh the existing accounts list
                    LoadExistingAccounts();
                }
                else
                {
                    lblMessage.Text = "Something went wrong. Please try again.";
                    pnlMessage.CssClass = "message message-error";
                }
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("Client.aspx");
        }
    }
}