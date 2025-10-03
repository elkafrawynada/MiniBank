using System;
using System.Data.SqlClient;
using System.Configuration;

namespace MiniBank.Helpers
{
    public class LogHelper
    {
        public static void AddAdminLog(int adminId, string action, string target, string status)
        {
            string connectionString = "Data Source=DESKTOP-E9KF496\\SQLEXPRESS;Initial Catalog=Bank;Integrated Security=True";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = @"INSERT INTO AdminLogs (AdminId, Action, Target, Status, Timestamp, IpAddress)
                                 VALUES (@AdminId, @Action, @Target, @Status, @Timestamp, @IpAddress)";

                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@AdminId", adminId);
                cmd.Parameters.AddWithValue("@Action", action);
                cmd.Parameters.AddWithValue("@Target", target ?? "");
                cmd.Parameters.AddWithValue("@Status", status ?? "");
                cmd.Parameters.AddWithValue("@Timestamp", DateTime.Now);
                cmd.Parameters.AddWithValue("@IpAddress", System.Web.HttpContext.Current.Request.UserHostAddress);

                conn.Open();
                cmd.ExecuteNonQuery();
            }
        }
    }
}
