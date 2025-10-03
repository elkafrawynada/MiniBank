using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MiniBank
{
    public partial class ApproveAccounts : System.Web.UI.Page
    {
        private readonly string connectionString = "Data Source=DESKTOP-E9KF496\\SQLEXPRESS;Initial Catalog=Bank;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadPendingApplications();
            }
        }

        private void LoadPendingApplications()
        {
            string searchTerm = txtSearch.Text.Trim();
            string query = @"SELECT 
                            a.Account_id AS Id,
                            c.First_Name + ' ' + c.Last_Name AS FullName,
                            at.Account_Type_Name AS AccountType,
                            c.National_ID AS NationalID,
                            c.PhoneNumber AS Phone,
                            FORMAT(a.Created_at, 'yyyy-MM-dd') AS SubmissionDate,
                            'pending' AS Status
                           FROM Account a
                           JOIN Client c ON a.User_id = c.User_id
                           JOIN LookAccount at ON a.Account_type = at.Account_Type_id
                           WHERE a.status = 3 AND
                           (@SearchTerm = '' OR 
                            c.First_Name + ' ' + c.Last_Name LIKE '%' + @SearchTerm + '%' OR
                            c.National_ID LIKE '%' + @SearchTerm + '%')";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                try
                {
                    SqlDataAdapter da = new SqlDataAdapter(query, conn);
                    da.SelectCommand.Parameters.AddWithValue("@SearchTerm", searchTerm);

                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    gvApplications.DataSource = dt;
                    gvApplications.DataBind();
                    lblPendingCount.Text = dt.Rows.Count.ToString();
                }
                catch (Exception ex)
                {
                    // Log error or show message
                    ScriptManager.RegisterStartupScript(this, GetType(), "showError",
                        $"alert('Error loading applications: {ex.Message}');", true);
                }
            }
        }

        protected void txtSearch_TextChanged(object sender, EventArgs e)
        {
            LoadPendingApplications();
        }

        protected void gvApplications_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Approve" || e.CommandName == "Reject")
            {
                string accountId = e.CommandArgument.ToString();
                try
                {
                    UpdateAccountStatus(accountId, e.CommandName == "Approve" ? 1 : 4);
                    LoadPendingApplications();

                    // Show success message
                    ScriptManager.RegisterStartupScript(this, GetType(), "showSuccess",
                        $"alert('Account {(e.CommandName == "Approve" ? "approved" : "rejected")} successfully.');", true);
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