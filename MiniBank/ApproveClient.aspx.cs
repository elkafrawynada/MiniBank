using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MiniBank
{
    public partial class ApproveClient : System.Web.UI.Page
    {
        private readonly string connectionString = "Data Source=DESKTOP-E9KF496\\SQLEXPRESS;Initial Catalog=Bank;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadPendingClients();
            }
        }

        private void LoadPendingClients()
        {
            string searchTerm = txtSearch.Text.Trim();
            string query = @"SELECT 
                            c.User_Id AS Id,
                            c.First_Name + ' ' + c.Last_Name AS FullName,
                            c.National_Id AS NationalID,
                            c.PhoneNumber AS Phone,
                            FORMAT(c.Created_At, 'yyyy-MM-dd') AS SubmissionDate,
                            'pending' AS Status
                           FROM Client c
                           WHERE c.Status = 3 AND
                           (@SearchTerm = '' OR 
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

                    gvClients.DataSource = dt;
                    gvClients.DataBind();
                    lblPendingCount.Text = dt.Rows.Count.ToString();
                }
                catch (Exception ex)
                {
                    // Log error or show message
                    ScriptManager.RegisterStartupScript(this, GetType(), "showError",
                        $"alert('Error loading clients: {ex.Message}');", true);
                }
            }
        }

        protected void txtSearch_TextChanged(object sender, EventArgs e)
        {
            LoadPendingClients();
        }

        protected void gvClients_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Approve" || e.CommandName == "Reject")
            {
                string clientId = e.CommandArgument.ToString();
                try
                {
                    UpdateClientStatus(clientId, e.CommandName == "Approve" ? 1 : 4);
                    LoadPendingClients();

                    // Show success message
                    ScriptManager.RegisterStartupScript(this, GetType(), "showSuccess",
                        $"alert('Client {(e.CommandName == "Approve" ? "approved" : "rejected")} successfully.');", true);
                }
                catch (Exception ex)
                {
                    // Show error message
                    ScriptManager.RegisterStartupScript(this, GetType(), "showError",
                        $"alert('Error updating client status: {ex.Message}');", true);
                }
            }
        }

        private void UpdateClientStatus(string clientId, int status)
        {
            string query = @"UPDATE Client 
                           SET status = @Status
                           WHERE User_id = @ClientId";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@ClientId", clientId);
                cmd.Parameters.AddWithValue("@Status", status);

                conn.Open();
                cmd.ExecuteNonQuery();
            }
        }
    }
}