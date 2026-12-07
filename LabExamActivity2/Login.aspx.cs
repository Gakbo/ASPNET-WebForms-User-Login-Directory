using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace LabExamActivity2
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Login1_Authenticate1(object sender, AuthenticateEventArgs e)
        {
            string username = Login1.UserName;
            string password = Login1.Password;
            string connString = ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connString))
            {
                string query = "SELECT COUNT(*) FROM Users WHERE UserName = @UserName AND UserPassword = @UserPassword";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@UserName", username);
                    cmd.Parameters.AddWithValue("@UserPassword", password);
                    con.Open();
                    int count = (int)cmd.ExecuteScalar();
                    if (count == 1)
                    {
                        e.Authenticated = true;
                        // يمكن إضافة إعدادات جلسة (Session) إذا لزم الأمر
                    }
                    else
                    {
                        e.Authenticated = false;
                    }
                }
            }
        }
    }
}