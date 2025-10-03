using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MiniBank
{
    public partial class ViewTransactions : System.Web.UI.Page
    {
        string connectionString = "Data Source=DESKTOP-E9KF496\\SQLEXPRESS;Initial Catalog=Bank;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Check if user is logged in
                if (Session["ClientId"] == null)
                {
                    Response.Redirect("~/Login.aspx");
                    return;
                }

                // Set current date/time
                lblDateTime.Text = DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss");

                // Set username if available in session
                if (Session["Username"] != null)
                {
                    lblUserLogin.Text = Session["Username"].ToString();
                }

                // Load client name and initials
                LoadClientInfo();

                // Load transactions and summary
                LoadTransactions();
                LoadSummaryData();
            }
        }

        private void LoadClientInfo()
        {
            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    string query = "SELECT First_Name, Last_Name, Full_Name FROM Client WHERE User_Id = @ClientId";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@ClientId", Session["ClientId"]);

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

                        // Set initials for avatar
                        if (!string.IsNullOrEmpty(firstName) && !string.IsNullOrEmpty(lastName))
                        {
                            clientInitials.InnerText = $"{firstName[0]}{lastName[0]}".ToUpper();
                        }
                    }
                    reader.Close();
                }
            }
            catch (Exception ex)
            {
                // Log error but don't stop execution
                System.Diagnostics.Debug.WriteLine($"Error loading client info: {ex.Message}");
            }
        }

        private void LoadTransactions()
        {
            string searchTerm = txtSearch.Text.Trim();
            string statusFilter = ddlStatus.SelectedValue;
            string timeRange = ddlTimeRange.SelectedValue;

            try
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();

                    // Build dynamic query based on filters
                    string query = @"
                        SELECT 
                            t.Account_Id_From,
                            t.Account_Id_To,
                            t.Amount,
                            t.TimeStamp,
                            t.Currency,
                            CASE 
                                WHEN t.Status = 5 THEN 'Successful' 
                                WHEN t.Status = 6 THEN 'Failed'
                                ELSE 'Pending'
                            END AS Status,
                            fromAcc.Iban AS FromIban,
                            toAcc.Iban AS ToIban,
                            fromClient.First_Name + ' ' + fromClient.Last_Name AS FromName,
                            toClient.First_Name + ' ' + toClient.Last_Name AS ToName
                        FROM [Transaction] t
                        JOIN Account fromAcc ON t.Account_Id_From = fromAcc.Account_Id
                        JOIN Account toAcc ON t.Account_Id_To = toAcc.Account_Id
                        JOIN Client fromClient ON fromAcc.User_Id = fromClient.User_Id
                        JOIN Client toClient ON toAcc.User_Id = toClient.User_Id
                        WHERE (fromAcc.User_Id = @ClientId OR toAcc.User_Id = @ClientId)";

                    // Add filters if selected
                    if (!string.IsNullOrEmpty(searchTerm))
                    {
                        query += @" AND (
                            fromAcc.Iban LIKE '%' + @SearchTerm + '%' OR
                            toAcc.Iban LIKE '%' + @SearchTerm + '%' OR
                            fromClient.First_Name + ' ' + fromClient.Last_Name LIKE '%' + @SearchTerm + '%' OR
                            toClient.First_Name + ' ' + toClient.Last_Name LIKE '%' + @SearchTerm + '%' OR
                            CAST(t.Amount AS NVARCHAR) LIKE '%' + @SearchTerm + '%'
                        )";
                    }

                    if (statusFilter != "all")
                    {
                        if (statusFilter == "Successful")
                        {
                            query += " AND t.Status = 5";
                        }
                        else if (statusFilter == "failed") // Lowercase in the HTML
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

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@ClientId", Session["ClientId"]);

                    if (!string.IsNullOrEmpty(searchTerm))
                    {
                        cmd.Parameters.AddWithValue("@SearchTerm", searchTerm);
                    }

                    // Use a data adapter to fill a data table
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    // Log for debugging
                    System.Diagnostics.Debug.WriteLine($"Found {dt.Rows.Count} transactions");

                    // Create a new DataTable for display format
                    DataTable displayTable = new DataTable();
                    displayTable.Columns.Add("TimeStamp", typeof(DateTime));
                    displayTable.Columns.Add("FromAccountInfo", typeof(string));
                    displayTable.Columns.Add("ToAccountInfo", typeof(string));
                    displayTable.Columns.Add("Amount", typeof(decimal));
                    displayTable.Columns.Add("Currency", typeof(string));
                    displayTable.Columns.Add("Status", typeof(string));

                    foreach (DataRow row in dt.Rows)
                    {
                        DataRow newRow = displayTable.NewRow();
                        newRow["TimeStamp"] = row["TimeStamp"];
                        newRow["FromAccountInfo"] = $"{row["FromIban"]} ({row["FromName"]})";
                        newRow["ToAccountInfo"] = $"{row["ToIban"]} ({row["ToName"]})";
                        newRow["Amount"] = row["Amount"];
                        newRow["Currency"] = row["Currency"];
                        newRow["Status"] = row["Status"];
                        displayTable.Rows.Add(newRow);
                    }

                    // Bind the data to the GridView
                    gvTransactions.DataSource = displayTable;
                    gvTransactions.DataBind();
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error loading transactions: {ex.Message}");
                ScriptManager.RegisterStartupScript(this, GetType(), "error",
                    "alert('Error loading transactions: " + ex.Message.Replace("'", "\\'") + "');", true);
            }
        }

        private void LoadSummaryData()
        {
            if (Session["User_Id"] == null)
            {
                SetDefaultValues();
                return;
            }

            string query = @"
        WITH TransactionSummary AS (
            SELECT DISTINCT
                t.Account_Id_From,
                t.Account_Id_To,
                t.Amount,
                t.Status,
                t.TimeStamp
            FROM [Transaction] t
            INNER JOIN Account acc ON (t.Account_Id_From = acc.Account_Id OR t.Account_Id_To = acc.Account_Id)
            WHERE acc.User_Id = @UserId
        )
        SELECT 
            COUNT(*) AS TotalTransactions,
            ISNULL(SUM(Amount), 0) AS TotalAmount,
            SUM(CASE WHEN Status = 5 THEN 1 ELSE 0 END) AS Successful,
            SUM(CASE WHEN Status = 6 THEN 1 ELSE 0 END) AS Failed,
            MAX(TimeStamp) as LastTransactionDate
        FROM TransactionSummary";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                try
                {
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@UserId", Session["ClientId"]);

                    conn.Open();
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            // Set current date/time
                            lblDateTime.Text = DateTime.UtcNow.ToString("yyyy-MM-dd HH:mm:ss");

                            // Set username
                            lblUserLogin.Text = Session["Username"]?.ToString() ?? "Guest";

                            // Total Transactions
                            int totalTransactions = reader["TotalTransactions"] != DBNull.Value ?
                                Convert.ToInt32(reader["TotalTransactions"]) : 0;
                            lblTotalTransactions.Text = totalTransactions.ToString("#,##0");

                            // Total Amount
                            decimal totalAmount = reader["TotalAmount"] != DBNull.Value ?
                                Convert.ToDecimal(reader["TotalAmount"]) : 0M;
                            lblTotalAmount.Text = $"EGP {totalAmount:#,##0.00}";

                            // Successful Transactions
                            int successfulCount = reader["Successful"] != DBNull.Value ?
                                Convert.ToInt32(reader["Successful"]) : 0;
                            lblSuccessful.Text = successfulCount.ToString("#,##0");

                            // Failed Transactions
                            int failedCount = reader["Failed"] != DBNull.Value ?
                                Convert.ToInt32(reader["Failed"]) : 0;
                            lblFailed.Text = failedCount.ToString("#,##0");

                            // Store in session
                            Session["TotalTransactions"] = totalTransactions;
                            Session["TotalAmount"] = totalAmount;
                            Session["SuccessfulTransactions"] = successfulCount;
                            Session["FailedTransactions"] = failedCount;
                        }
                        else
                        {
                            SetDefaultValues();
                        }
                    }
                }
                catch (Exception ex)
                {
                    System.Diagnostics.Debug.WriteLine($"Error in LoadSummaryData: {ex.Message}");
                    SetDefaultValues();
                    ScriptManager.RegisterStartupScript(this, GetType(), "error",
                        "alert('Error loading summary data. Please try again.');", true);
                }
            }
        }

        private void SetDefaultValues()
        {
            // Set current date/time
            lblDateTime.Text = DateTime.UtcNow.ToString("yyyy-MM-dd HH:mm:ss");

            // Set username
            lblUserLogin.Text = Session["Username"]?.ToString() ?? "Guest";

            // Set default values for statistics
            lblTotalTransactions.Text = "0";
            lblTotalAmount.Text = "EGP 0.00";
            lblSuccessful.Text = "0";
            lblFailed.Text = "0";
        }

        protected void FilterChanged(object sender, EventArgs e)
        {
            LoadTransactions();
            LoadSummaryData();
        }
    }
}