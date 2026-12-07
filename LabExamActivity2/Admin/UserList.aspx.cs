using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace LabExamActivity2.Admin
{
    public partial class UserList : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                
            }
        }

        protected void DropDownList1_SelectedIndexChanged(object sender, EventArgs e)
        {
            // GridView1 uses SqlDataSource2, whose ControlParameter reads DropDownList1.SelectedValue,
            // so the grid refreshes by itself: one user when a name is picked, all users otherwise.
            // (Changing SqlDataSource1 here used to rebind the drop-down list too and empty it.)
        }

        protected void SqlDataSource1_Selecting(object sender, SqlDataSourceSelectingEventArgs e)
        {

        }
    }
}