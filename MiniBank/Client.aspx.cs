using System;
using System.Data.SqlClient;
using System.Data.SqlTypes;
using System.Web.UI;

namespace MiniBank
{
    public partial class Client : System.Web.UI.Page
    {
        string connectionString = "Data Source=DESKTOP-E9KF496\\SQLEXPRESS;Initial Catalog=Bank;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["User_Id"] == null)
                {
                    Response.Redirect("Login.aspx");
                    return;
                }


                LoadClientData();
                //LoadAccountBalance();
            }
        }

        private void LoadClientData()
        {
            if (Session["User_Id"] != null)
            {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    string query = @"SELECT First_Name, Last_Name, First_Name + ' ' + Last_Name AS FullName 
                                   FROM Client 
                                   WHERE User_Id = @UserId";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@UserId", Session["ClientId"]);

                    try
                    {
                        conn.Open();
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                string fullName = reader["FullName"].ToString();
                                Session["ClientName"] = fullName;

                                lblClientName.Text = fullName;
                                lblClientName2.Text = fullName;

                                string firstName = reader["First_Name"].ToString();
                                string lastName = reader["Last_Name"].ToString();
                                string initials = "";

                                if (!string.IsNullOrEmpty(firstName))
                                    initials += firstName[0];
                                if (!string.IsNullOrEmpty(lastName))
                                    initials += lastName[0];

                                lblClientInitials.Text = initials.ToUpper();
                                Session["ClientInitials"] = initials.ToUpper();
                            }
                        }
                    }
                    catch (Exception ex)
                    {
                        System.Diagnostics.Debug.WriteLine($"Error loading client data: {ex.Message}");
                        ScriptManager.RegisterStartupScript(this, GetType(), "error",
                            "alert('Error loading client data. Please try again.');", true);
                    }
                }
            }
        }

        //private void LoadAccountBalance()
        //{
        //    if (Session["User_Id"] != null)
        //    {
        //        using (SqlConnection conn = new SqlConnection(connectionString))
        //        {
        //            string balanceQuery = @"SELECT 
        //                   Currency,
        //                   SUM(Account_balance) as TotalBalance
        //                   FROM Account 
        //                   WHERE User_Id = @UserId AND Status = 1
        //                   GROUP BY Currency";

        //            SqlCommand cmd = new SqlCommand(balanceQuery, conn);
        //            cmd.Parameters.AddWithValue("@UserId", Session["User_Id"]);

        //            try
        //            {
        //                conn.Open();

        //                // Use SqlDataReader instead of ExecuteScalar since we might have multiple currencies
        //                SqlDataReader reader = cmd.ExecuteReader();

        //                decimal totalEGPBalance = 0;

        //                while (reader.Read())
        //                {
        //                    string currency = reader["Currency"].ToString();
        //                    decimal balance = Convert.ToDecimal(reader["TotalBalance"]);

        //                    // Sum up EGP balances
        //                    if (currency.Equals("EGP", StringComparison.OrdinalIgnoreCase))
        //                    {
        //                        totalEGPBalance += balance;
        //                    }

        //                    // You can handle other currencies here if needed
        //                }

        //                reader.Close();

        //                // Format the EGP balance with commas for thousands
        //                lblTotalEGP.Text = string.Format("EGP {0:N2}", totalEGPBalance);

        //                // Store in session
        //                Session["TotalBalance"] = totalEGPBalance;

        //                // Debug output
        //                System.Diagnostics.Debug.WriteLine($"Loaded EGP balance: {totalEGPBalance}");
        //            }
        //            catch (Exception ex)
        //            {
        //                System.Diagnostics.Debug.WriteLine($"Error loading account balance: {ex.Message}");
        //                lblTotalEGP.Text = "EGP 0.00";
        //                ScriptManager.RegisterStartupScript(this, GetType(), "error",
        //                    "alert('Error loading account balance. Please try again.');", true);
        //            }
        //        }
        //    }
        //    else
        //    {
        //        lblTotalEGP.Text = "EGP 0.00";
        //    }
        //}

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Response.Redirect("Login.aspx");
        }
    }
}