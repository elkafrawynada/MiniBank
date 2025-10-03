using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace MiniBank
{
    public partial class ViewAllAccounts : System.Web.UI.Page
    {
        private readonly string connectionString = "Data Source=DESKTOP-E9KF496\\SQLEXPRESS;Initial Catalog=Bank;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadAllAccounts();
            }
        }

        private void LoadAllAccounts()
        {
            string searchTerm = txtSearch.Text.Trim();
            string query = @"SELECT 
                            a.Account_Id AS Id,
                            a.Iban AS IBAN,
                            c.First_Name + ' ' + c.Last_Name AS FullName,
                            c.National_Id AS NationalId,
                            at.Account_Type_Name AS AccountType,
                            a.Currency AS Currency,
                            a.Account_balance AS Balance,
                            CASE a.status 
                                WHEN 1 THEN 'active'
                                WHEN 2 THEN 'closed'
                                WHEN 3 THEN 'pending'
                                WHEN 4 THEN 'rejected'
                                ELSE 'unknown'
                            END AS Status,
                            a.Created_At AS CreatedAt
                           FROM Account a
                           JOIN Client c ON a.User_id = c.User_id
                           JOIN LookAccount at ON a.Account_type = at.Account_Type_id
                           WHERE (@SearchTerm = '' OR 
                            a.Iban LIKE '%' + @SearchTerm + '%' OR 
                            c.First_Name + ' ' + c.Last_Name LIKE '%' + @SearchTerm + '%' OR
                            c.National_id LIKE '%' + @SearchTerm + '%' OR
                            at.Account_Type_Name LIKE '%' + @SearchTerm + '%')
                           ORDER BY a.Created_At DESC";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                try
                {
                    SqlDataAdapter da = new SqlDataAdapter(query, conn);
                    da.SelectCommand.Parameters.AddWithValue("@SearchTerm", searchTerm);

                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    rptAccounts.DataSource = dt;
                    rptAccounts.DataBind();
                }
                catch (Exception ex)
                {
                    // Log error or show message
                    ScriptManager.RegisterStartupScript(this, GetType(), "showError",
                        $"alert('Error loading accounts: {ex.Message}');", true);
                }
            }
        }

        protected void txtSearch_TextChanged(object sender, EventArgs e)
        {
            LoadAllAccounts();
        }
    }
}