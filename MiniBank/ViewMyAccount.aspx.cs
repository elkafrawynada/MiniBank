using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MiniBank
{
    public partial class ViewMyAccount : System.Web.UI.Page
    {
        string connectionString = "Data Source=DESKTOP-E9KF496\\SQLEXPRESS;Initial Catalog=Bank;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Set client name from session
                if (Session["ClientName"] != null)
                {
                    lblClientFullName.Text = Session["ClientName"].ToString();

                    // Set initials for avatar
                    string[] nameParts = Session["ClientName"].ToString().Split(' ');
                    string initials = "";
                    if (nameParts.Length > 0)
                    {
                        initials += nameParts[0][0];
                        if (nameParts.Length > 1)
                        {
                            initials += nameParts[1][0];
                        }
                    }
                    clientInitials.InnerText = initials.ToUpper();
                }

                LoadAccounts();
                LoadSummaryData();
  
            }
        }

        private void LoadAccounts()
        {
            int clientId = Convert.ToInt32(Session["ClientId"]);

            string query = @"SELECT 
                            a.Account_Id,
                            a.Account_balance,
                            a.Currency,
                            a.IBAN,
                            a.Created_At,
                            la.Account_Type_Name,
                            ls.StatusName
                           FROM Account a
                           INNER JOIN LookAccount la ON a.Account_type = la.Account_Type_Id
                           INNER JOIN LookStatus ls ON a.Status = ls.StatusID
                           WHERE a.User_Id = @ClientId
                           ORDER BY a.Created_At DESC";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@ClientId", clientId);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptAccounts.DataSource = dt;
                rptAccounts.DataBind();
            }
        }

        private void LoadSummaryData()
        {
            int clientId = Convert.ToInt32(Session["ClientId"]);

            // Get account counts
            string countQuery = @"SELECT 
                                COUNT(*) as TotalAccounts,
                                SUM(CASE WHEN a.Status = 1 THEN 1 ELSE 0 END) as ActiveAccounts,
                                SUM(CASE WHEN a.Status = 3 THEN 1 ELSE 0 END) as PendingAccounts,
                                COUNT(DISTINCT a.Currency) as CurrencyCount
                               FROM Account a
                               WHERE a.User_Id = @ClientId";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                SqlCommand cmd = new SqlCommand(countQuery, conn);
                cmd.Parameters.AddWithValue("@ClientId", clientId);
                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    lblTotalAccounts.Text = reader["TotalAccounts"].ToString();
                    lblActiveAccounts.Text = reader["ActiveAccounts"].ToString();
                    lblPendingAccounts.Text = reader["PendingAccounts"].ToString();
                    lblCurrencyCount.Text = reader["CurrencyCount"].ToString();
                }
            }

            // Get currency-specific balances
            string balanceQuery = @"SELECT 
                                   Currency,
                                   SUM(Account_balance) as TotalBalance
                                   FROM Account 
                                   WHERE User_Id = @ClientId AND Status = 1
                                   GROUP BY Currency";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                SqlCommand cmd = new SqlCommand(balanceQuery, conn);
                cmd.Parameters.AddWithValue("@ClientId", clientId);
                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                while (reader.Read())
                {
                    string currency = reader["Currency"].ToString();
                    decimal balance = Convert.ToDecimal(reader["TotalBalance"]);

                    switch (currency.ToUpper())
                    {
                        case "EGP":
                            lblTotalEGP.Text = $"{currency} {balance:N2}";
                            break;
                        case "USD":
                            lblTotalUSD.Text = $"{currency} {balance:N2}";
                            break;
                        case "EUR":
                            lblTotalEUR.Text = $"{currency} {balance:N2}";
                            break;
                    }
                }
            }
        }

        public string GetStatusClass(string statusName)
        {
            switch (statusName.ToLower())
            {
                case "active": return "active";
                case "pending": return "pending";
                case "closed": return "closed";
                case "rejected": return "rejected";
                default: return "pending";
            }
        }
    }
}