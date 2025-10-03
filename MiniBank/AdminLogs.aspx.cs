using System;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Web.UI;

namespace MiniBank
{
    public partial class AdminLogs : Page
    {
        string connectionString = "Data Source=DESKTOP-E9KF496\\SQLEXPRESS;Initial Catalog=Bank;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadLogs();
            }
        }

        private void LoadLogs()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = @"SELECT LogId, AdminId, Action, Target, Status, TimeStamp, IpAddress 
                                 FROM AdminLogs 
                                 ORDER BY TimeStamp DESC";

                SqlDataAdapter da = new SqlDataAdapter(query, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptLogs.DataSource = dt;
                rptLogs.DataBind();
            }
        }

        protected void txtSearch_TextChanged(object sender, EventArgs e)
        {
            string searchTerm = txtSearch.Text.Trim();

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = @"SELECT LogId, AdminId, Action, Target, Status, TimeStamp, IpAddress 
                                 FROM AdminLogs 
                                 WHERE AdminId LIKE @SearchTerm 
                                    OR Action LIKE @SearchTerm 
                                    OR Target LIKE @SearchTerm 
                                    OR IpAddress LIKE @SearchTerm
                                 ORDER BY TimeStamp DESC";

                SqlDataAdapter da = new SqlDataAdapter(query, conn);
                da.SelectCommand.Parameters.AddWithValue("@SearchTerm", "%" + searchTerm + "%");

                DataTable dt = new DataTable();
                da.Fill(dt);

                rptLogs.DataSource = dt;
                rptLogs.DataBind();
            }
        }
    }
}