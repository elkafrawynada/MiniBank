using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MiniBank
{
    public partial class AccountManagement : System.Web.UI.Page
    {
        private readonly string connectionString = "Data Source=DESKTOP-E9KF496\\SQLEXPRESS;Initial Catalog=Bank;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadAccounts();
                UpdateSummaryCards();
            }
        }

        private void LoadAccounts()
        {
            string searchTerm = txtSearch.Text.Trim();
            string query = @"SELECT 
                            a.Account_Id AS Id,
                            c.First_Name + ' ' + c.Last_Name AS FullName,
                            c.National_Id AS NationalId,
                            at.Account_Type_Name AS AccountType,
                            a.Account_Balance AS Balance,
                            CASE a.Status 
                                WHEN 1 THEN 'active'
                                WHEN 2 THEN 'inactive'
                                ELSE 'unknown'
                            END AS Status,
                            a.Created_At AS CreatedAt
                           FROM Account a
                           JOIN Client c ON a.User_Id = c.User_Id
                           JOIN LookAccount at ON a.Account_Type = at.Account_Type_Id
                           WHERE a.Status IN (1, 2) AND
                           (@SearchTerm = '' OR 
                            a.Iban LIKE '%' + @SearchTerm + '%' OR 
                            c.First_Name + ' ' + c.Last_Name LIKE '%' + @SearchTerm + '%' OR
                            c.National_Id LIKE '%' + @SearchTerm + '%')";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                try
                {
                    SqlDataAdapter da = new SqlDataAdapter(query, conn);
                    da.SelectCommand.Parameters.AddWithValue("@SearchTerm", searchTerm);

                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    gvAccounts.DataSource = dt;
                    gvAccounts.DataBind();
                }
                catch (Exception ex)
                {
                    // Log error or show message
                    ScriptManager.RegisterStartupScript(this, GetType(), "showError",
                        $"alert('Error loading accounts: {ex.Message}');", true);
                }
            }
        }

        private void UpdateSummaryCards()
        {
            string query = @"SELECT 
                            COUNT(*) AS TotalAccounts,
                            SUM(CASE WHEN status = 1 THEN 1 ELSE 0 END) AS ActiveAccounts,
                            SUM(CASE WHEN status = 2 THEN 1 ELSE 0 END) AS InactiveAccounts
                           FROM Account
                           WHERE status IN (1, 2)";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                try
                {
                    SqlCommand cmd = new SqlCommand(query, conn);
                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();

                    if (reader.Read())
                    {
                        lblTotalAccounts.Text = reader["TotalAccounts"].ToString();
                        lblActiveAccounts.Text = reader["ActiveAccounts"].ToString();
                        lblInactiveAccounts.Text = reader["InactiveAccounts"].ToString();
                    }
                }
                catch (Exception ex)
                {
                    // Log error or show message
                    ScriptManager.RegisterStartupScript(this, GetType(), "showError",
                        $"alert('Error updating summary: {ex.Message}');", true);

                    // Set default values in case of error
                    lblTotalAccounts.Text = "0";
                    lblActiveAccounts.Text = "0";
                    lblInactiveAccounts.Text = "0";
                }
            }
        }

        protected void txtSearch_TextChanged(object sender, EventArgs e)
        {
            LoadAccounts();
        }

        protected void gvAccounts_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Activate" || e.CommandName == "Deactivate")
            {
                string accountId = e.CommandArgument.ToString();
                try
                {
                    UpdateAccountStatus(accountId, e.CommandName == "Activate" ? 1 : 2);
                    LoadAccounts();
                    UpdateSummaryCards();

                    // Show success message
                    ScriptManager.RegisterStartupScript(this, GetType(), "showSuccess",
                        $"alert('Account {(e.CommandName == "Activate" ? "activated" : "deactivated")} successfully.');", true);
                }
                catch (Exception ex)
                {
                    // Show error message
                    ScriptManager.RegisterStartupScript(this, GetType(), "showError",
                        $"alert('Error updating account status: {ex.Message}');", true);
                }
            }
        }

        private void UpdateAccountStatus(string accountId, int status)
        {
            string query = @"UPDATE Account 
                           SET status = @Status
                           WHERE Account_id = @AccountId";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@AccountId", accountId);
                cmd.Parameters.AddWithValue("@Status", status);

                conn.Open();
                cmd.ExecuteNonQuery();
            }
        }
    }
}