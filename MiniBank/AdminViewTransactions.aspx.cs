using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MiniBank
{
    public partial class AdminViewTransactions : System.Web.UI.Page
    {
        private readonly string connectionString = "Data Source=DESKTOP-E9KF496\\SQLEXPRESS;Initial Catalog=Bank;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadTransactions();
                LoadSummaryData();
            }
        }

        private void LoadTransactions()
        {
            string searchTerm = txtSearch.Text.Trim();
            string statusFilter = ddlStatus.SelectedValue;
            string timeRange = ddlTimeRange.SelectedValue;

            string query = @"SELECT 
                            t.Account_Id_From,
                            t.Account_Id_To,
                            t.TimeStamp,
                            t.Amount,
                            t.Currency,
                            s.StatusName AS Status,
                            from_acc.Iban + ' (' + from_client.First_Name + ' ' + from_client.Last_Name + ')' AS FromAccountInfo,
                            to_acc.Iban + ' (' + to_client.First_Name + ' ' + to_client.Last_Name + ')' AS ToAccountInfo
                           FROM [Transaction] t
                           INNER JOIN LookStatus s ON t.Status = s.StatusID
                           INNER JOIN Account from_acc ON t.Account_Id_From = from_acc.Account_Id
                           INNER JOIN Account to_acc ON t.Account_Id_To = to_acc.Account_Id
                           INNER JOIN Client from_client ON from_acc.User_Id = from_client.User_Id
                           INNER JOIN Client to_client ON to_acc.User_Id = to_client.User_Id
                           WHERE 1=1";

            if (!string.IsNullOrEmpty(searchTerm))
            {
                query += @" AND (from_acc.Iban LIKE '%' + @SearchTerm + '%' 
                          OR to_acc.Iban LIKE '%' + @SearchTerm + '%'
                          OR from_client.First_Name + ' ' + from_client.Last_Name LIKE '%' + @SearchTerm + '%'
                          OR to_client.First_Name + ' ' + to_client.Last_Name LIKE '%' + @SearchTerm + '%'
                          OR CAST(t.Amount AS VARCHAR) LIKE '%' + @SearchTerm + '%')";
            }

            if (statusFilter != "all")
            {
                if (statusFilter == "Successful")
                {
                    query += " AND t.Status = 5";
                }
                else if (statusFilter == "failed")
                {
                    query += " AND t.Status = 6";
                }
            }

            if (timeRange != "all")
            {
                switch (timeRange)
                {
                    case "today":
                        query += " AND CAST(t.TimeStamp AS DATE) = CAST(GETDATE() AS DATE)";
                        break;
                    case "7":
                        query += " AND t.TimeStamp >= DATEADD(day, -7, GETDATE())";
                        break;
                    case "30":
                        query += " AND t.TimeStamp >= DATEADD(day, -30, GETDATE())";
                        break;
                }
            }

            query += " ORDER BY t.TimeStamp DESC";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                SqlCommand cmd = new SqlCommand(query, conn);

                if (!string.IsNullOrEmpty(searchTerm))
                {
                    cmd.Parameters.AddWithValue("@SearchTerm", searchTerm);
                }

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvTransactions.DataSource = dt;
                gvTransactions.DataBind();
            }
        }

        private void LoadSummaryData()
        {
            string query = @"SELECT 
                            COUNT(*) AS TotalTransactions,
                            SUM(CASE WHEN t.Status IN (5, 6) THEN Amount ELSE 0 END) AS TotalAmount,
                            SUM(CASE WHEN t.Status = 5 THEN 1 ELSE 0 END) AS Successful,
                            SUM(CASE WHEN t.Status = 6 THEN 1 ELSE 0 END) AS Failed
                           FROM [Transaction] t
                           WHERE t.Status IN (5, 6)";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                SqlCommand cmd = new SqlCommand(query, conn);
                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    lblTotalTransactions.Text = reader["TotalTransactions"].ToString();

                    object totalAmountValue = reader["TotalAmount"];
                    if (totalAmountValue != DBNull.Value)
                    {
                        lblTotalAmount.Text = "EGP " + Convert.ToDecimal(totalAmountValue).ToString("N2");
                    }
                    else
                    {
                        lblTotalAmount.Text = "EGP 0.00";
                    }

                    lblSuccessful.Text = reader["Successful"].ToString();
                    lblFailed.Text = reader["Failed"].ToString();
                }
                else
                {
                    lblTotalTransactions.Text = "0";
                    lblTotalAmount.Text = "EGP 0.00";
                    lblSuccessful.Text = "0";
                    lblFailed.Text = "0";
                }
            }
        }
        protected void FilterChanged(object sender, EventArgs e)
        {
            LoadTransactions();
            LoadSummaryData();
        }
    }
}