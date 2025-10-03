using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;



namespace MiniBank
{
    public partial class MakeTransactions : System.Web.UI.Page
    {
        string connectionString = "Data Source=DESKTOP-E9KF496\\SQLEXPRESS;Initial Catalog=Bank;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["ClientId"] == null)
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                // Load client name and display it
                LoadClientInfo();

                // Rest of your existing code
                LoadFromAccounts();
                ddlCurrency.SelectedIndex = 0;
                ToggleRecipientFields();
            }
        }
        private void LoadClientInfo()
        {
            try
            {
                int clientId = Convert.ToInt32(Session["ClientId"]);
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    string query = "SELECT First_Name, Last_Name, Full_Name FROM Client WHERE User_Id = @ClientId";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@ClientId", clientId);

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

                        // Set the client name in the appropriate label
                        lblClientFullName.Text = fullName;

                        // Set the client's initials in the avatar if it exists
                        if (clientInitials != null && !string.IsNullOrEmpty(firstName) && !string.IsNullOrEmpty(lastName))
                        {
                            clientInitials.InnerText = $"{firstName[0]}{lastName[0]}".ToUpper();
                        }
                    }
                    reader.Close();

                    // Debug output
                    System.Diagnostics.Debug.WriteLine($"Client name loaded for ID: {clientId}");
                }
            }
            catch (Exception ex)
            {
                // Log error but don't stop execution
                System.Diagnostics.Debug.WriteLine($"Error loading client info: {ex.Message}");
            }
        }

        private void LoadFromAccounts()
        {
            try
            {
                int clientId = Convert.ToInt32(Session["ClientId"]);
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    // Modified query to include accounts regardless of Status
                    // This ensures we see all accounts that belong to the user
                    string query = @"SELECT 
                          Account_Id, 
                          ISNULL(IBAN, 'Account-' + CAST(Account_Id as varchar)) + ' (' + Currency + ' - ' + 
                          CAST(Account_balance AS VARCHAR) + ')' AS DisplayName
                          FROM Account 
                          WHERE User_Id=@UserId 
                          ORDER BY Account_Id";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@UserId", clientId);

                    conn.Open();

                    // Use a DataAdapter instead of DataReader for more reliable binding
                    SqlDataAdapter adapter = new SqlDataAdapter(cmd);
                    System.Data.DataTable dt = new System.Data.DataTable();
                    adapter.Fill(dt);

                    // Debug info to see what's being returned
                    System.Diagnostics.Debug.WriteLine($"Found {dt.Rows.Count} accounts for user {clientId}");

                    if (dt.Rows.Count > 0)
                    {
                        ddlFromAccount.DataSource = dt;
                        ddlFromAccount.DataTextField = "DisplayName";
                        ddlFromAccount.DataValueField = "Account_Id";
                        ddlFromAccount.DataBind();

                        // Add debug information for the bound items
                        System.Diagnostics.Debug.WriteLine($"Bound {ddlFromAccount.Items.Count} items to ddlFromAccount");
                    }
                    else
                    {
                        
                        ddlFromAccount.Items.Clear();
                        ddlFromAccount.Items.Add(new ListItem("No accounts found", "0"));

                        System.Diagnostics.Debug.WriteLine("No accounts found for this user");
                    }
                }

                LoadOwnToAccounts();
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error in LoadFromAccounts: {ex.Message}");
                ddlFromAccount.Items.Clear();
                ddlFromAccount.Items.Add(new ListItem("Error loading accounts", "0"));
            }
        }

        private void LoadOwnToAccounts()
        {
            try
            {
                // Don't proceed if there's no valid selection in the From account dropdown
                if (ddlFromAccount.SelectedValue == "0" || string.IsNullOrEmpty(ddlFromAccount.SelectedValue))
                {
                    ddlToAccount.Items.Clear();
                    ddlToAccount.Items.Add(new ListItem("No accounts available", "0"));
                    return;
                }

                int clientId = Convert.ToInt32(Session["ClientId"]);
                int fromAccountId = Convert.ToInt32(ddlFromAccount.SelectedValue);

                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    string query = @"SELECT 
                           Account_Id, 
                           ISNULL(IBAN, 'Account-' + CAST(Account_Id as varchar)) + ' (' + Currency + ' - ' + 
                           CAST(Account_balance AS VARCHAR) + ')' AS DisplayName
                           FROM Account 
                           WHERE User_Id=@UserId AND Account_Id<>@FromAccountId
                           ORDER BY Account_Id";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@UserId", clientId);
                    cmd.Parameters.AddWithValue("@FromAccountId", fromAccountId);

                    conn.Open();

                    // Use DataAdapter for more reliable binding
                    SqlDataAdapter adapter = new SqlDataAdapter(cmd);
                    System.Data.DataTable dt = new System.Data.DataTable();
                    adapter.Fill(dt);

                    System.Diagnostics.Debug.WriteLine($"Found {dt.Rows.Count} accounts for 'to account' dropdown");

                    if (dt.Rows.Count > 0)
                    {
                        ddlToAccount.DataSource = dt;
                        ddlToAccount.DataTextField = "DisplayName";
                        ddlToAccount.DataValueField = "Account_Id";
                        ddlToAccount.DataBind();
                    }
                    else
                    {
                        ddlToAccount.Items.Clear();
                        ddlToAccount.Items.Add(new ListItem("No other accounts found", "0"));
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error in LoadOwnToAccounts: {ex.Message}");
                ddlToAccount.Items.Clear();
                ddlToAccount.Items.Add(new ListItem("Error loading accounts", "0"));
            }
        }

        protected void ddlTransferType_SelectedIndexChanged(object sender, EventArgs e)
        {
            ToggleRecipientFields();
        }

        private void ToggleRecipientFields()
        {
            if (ddlTransferType.SelectedValue == "Other")
            {
                otherRecipientFields.Visible = true;
                ownRecipientFields.Visible = false;
            }
            else
            {
                otherRecipientFields.Visible = false;
                ownRecipientFields.Visible = true;
                LoadOwnToAccounts();
            }
        }

        protected void btnLoadRecipientAccounts_Click(object sender, EventArgs e)
        {
            string nationalId = txtRecipientNationalID.Text.Trim();
            if (string.IsNullOrEmpty(nationalId))
            {
                lblMessage.Text = "Please enter recipient National ID.";
                return;
            }

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = @"SELECT a.Account_Id, a.IBAN + ' (' + a.Currency + ')' AS DisplayName
                                 FROM Account a
                                 INNER JOIN Client c ON c.User_Id = a.User_Id
                                 WHERE c.National_Id=@NationalID AND a.Status=1";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@NationalID", nationalId);
                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                ddlRecipientAccount.DataSource = reader;
                ddlRecipientAccount.DataTextField = "DisplayName";
                ddlRecipientAccount.DataValueField = "Account_Id";
                ddlRecipientAccount.DataBind();
                conn.Close();
            }

            if (ddlRecipientAccount.Items.Count == 0)
            {
                lblMessage.Text = "No active accounts found for this National ID.";
            }
            else
            {
                lblMessage.Text = "";
            }
        }

        protected void btnMakeTransaction_Click(object sender, EventArgs e)
        {
            lblMessage.Text = "";
            try
            {
                int fromAccountId = Convert.ToInt32(ddlFromAccount.SelectedValue);
                int toAccountId = ddlTransferType.SelectedValue == "Other" ?
                    Convert.ToInt32(ddlRecipientAccount.SelectedValue) :
                    Convert.ToInt32(ddlToAccount.SelectedValue);

                decimal amount;
                if (!decimal.TryParse(txtAmount.Text.Trim(), out amount) || amount <= 0)
                {
                    lblMessage.Text = "Enter a valid positive amount.";
                    return;
                }

                if (fromAccountId == toAccountId)
                {
                    lblMessage.Text = "Cannot transfer to the same account.";
                    return;
                }

                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();
                    SqlTransaction transaction = conn.BeginTransaction();

                    try
                    {
                        // Verify From Account balance and PIN
                        SqlCommand cmdCheck = new SqlCommand(@"SELECT Account_balance FROM Account WHERE Account_Id=@FromAccountId AND User_Id=@UserId AND Status=1", conn, transaction);
                        cmdCheck.Parameters.AddWithValue("@FromAccountId", fromAccountId);
                        cmdCheck.Parameters.AddWithValue("@UserId", Convert.ToInt32(Session["ClientId"]));

                        SqlDataReader reader = cmdCheck.ExecuteReader();
                        if (!reader.Read())
                        {
                            reader.Close();
                            transaction.Rollback();
                            lblMessage.Text = "Invalid source account.";
                            return;
                        }

                        decimal fromBalance = Convert.ToDecimal(reader["Account_balance"]);
                        reader.Close();

                        if (fromBalance < amount)
                        {
                            transaction.Rollback();
                            lblMessage.Text = "Insufficient balance.";
                            return;
                        }

                        // Verify To Account exists and active
                        SqlCommand cmdTo = new SqlCommand("SELECT Status FROM Account WHERE Account_Id=@ToAccountId", conn, transaction);
                        cmdTo.Parameters.AddWithValue("@ToAccountId", toAccountId);
                        object toStatusObj = cmdTo.ExecuteScalar();
                        if (toStatusObj == null || Convert.ToInt32(toStatusObj) != 1)
                        {
                            transaction.Rollback();
                            lblMessage.Text = "Recipient account invalid or inactive.";
                            return;
                        }

                        // Deduct from source
                        SqlCommand cmdDeduct = new SqlCommand("UPDATE Account SET Account_balance = Account_balance - @Amount WHERE Account_Id=@FromAccountId", conn, transaction);
                        cmdDeduct.Parameters.AddWithValue("@Amount", amount);
                        cmdDeduct.Parameters.AddWithValue("@FromAccountId", fromAccountId);
                        cmdDeduct.ExecuteNonQuery();

                        // Add to destination
                        SqlCommand cmdAdd = new SqlCommand("UPDATE Account SET Account_balance = Account_balance + @Amount WHERE Account_Id=@ToAccountId", conn, transaction);
                        cmdAdd.Parameters.AddWithValue("@Amount", amount);
                        cmdAdd.Parameters.AddWithValue("@ToAccountId", toAccountId);
                        cmdAdd.ExecuteNonQuery();

                        // Insert transaction record
                        SqlCommand cmdInsert = new SqlCommand(@"INSERT INTO [Transaction] 
                        (Account_Id_From, Account_Id_To, TimeStamp, Amount, Currency, Status) 
                        VALUES (@From, @To, @Time, @Amount, @Currency, 5)", conn, transaction);
                        cmdInsert.Parameters.AddWithValue("@From", fromAccountId);
                        cmdInsert.Parameters.AddWithValue("@To", toAccountId);
                        cmdInsert.Parameters.AddWithValue("@Time", DateTime.Now);
                        cmdInsert.Parameters.AddWithValue("@Amount", amount);
                        cmdInsert.Parameters.AddWithValue("@Currency", ddlCurrency.SelectedValue);
                        cmdInsert.ExecuteNonQuery();

                        transaction.Commit();
                        lblMessage.Text = "Transaction successful.";

                        
                        txtAmount.Text = "";
                        txtDescription.Text = "";
                        txtRecipientNationalID.Text = "";
                        ddlTransferType.SelectedIndex = 0;
                        LoadFromAccounts();
                        ToggleRecipientFields();
                    }
                    catch (Exception ex)
                    {
                        transaction.Rollback();
                        lblMessage.Text = "Transaction failed: ";
                    }
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error: " + ex.Message;
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("Client.aspx");
        }
    }
}
