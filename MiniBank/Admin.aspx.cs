using System;
using System.Data.SqlClient;
using System.Web.Services.Description;
using System.Web.UI.WebControls;
 

namespace MiniBank
{
    public partial class Admin : System.Web.UI.Page
    {
        // Connection string to your database
        private readonly string connectionString = "Data Source=DESKTOP-E9KF496\\SQLEXPRESS;Initial Catalog=Bank;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            // Ensure the user is an Admin
            if (Session["UserRole"] == null || !Session["UserRole"].ToString().Equals("Admin", StringComparison.OrdinalIgnoreCase))
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadMetrics();
            }
        }

        // Load all statistical metrics for the dashboard
        private void LoadMetrics()
        {
            try
            {
                int totalAccounts = ExecuteCount("SELECT COUNT(*) FROM Account;");
                int pendingApprovals = ExecuteCount("SELECT COUNT(*) FROM Client WHERE Status = 3;"); // 3 = Pending
                int activeAccounts = ExecuteCount("SELECT COUNT(*) FROM Account WHERE Status = 1;"); // 1 = Active
                int inactiveAccounts = ExecuteCount("SELECT COUNT(*) FROM Account WHERE Status = 2;"); // 2 = Inactive

                // Assign values to ASP.NET Labels
                lblTotalAccounts.Text = totalAccounts.ToString("N0");
                lblPendingApprovals.Text = pendingApprovals.ToString("N0");
                //lblActiveAccounts.Text = activeAccounts.ToString("N0");
                lblInactiveAccounts.Text = inactiveAccounts.ToString("N0");
            }
            catch (Exception ex)
            {
                // In case of any error, default all labels to 0
                lblTotalAccounts.Text = "0";
                lblPendingApprovals.Text = "0";
                //lblActiveAccounts.Text = "0";
                lblInactiveAccounts.Text = "0";
            }
        }

        // Helper method to execute COUNT queries
        private int ExecuteCount(string sql)
        {
            using (var conn = new SqlConnection(connectionString))
            using (var cmd = new SqlCommand(sql, conn))
            {
                conn.Open();
                object result = cmd.ExecuteScalar();
                if (result == null || result == DBNull.Value) return 0;
                return Convert.ToInt32(result);
            }
        }
    }
}
