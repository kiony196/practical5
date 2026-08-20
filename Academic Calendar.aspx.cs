using System;

namespace Practical5
{
    public partial class Academic_Calendar : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserID"] != null)
                {
                    lblWelcome.Text = "Welcome, " + Session["UserID"].ToString();
                }
                else
                {
                    lblWelcome.Text = "Welcome";
                }
            }
        }

        protected void Calendar1_SelectionChanged(
            object sender,
            EventArgs e)
        {
            DateTime selectedDate = Calendar1.SelectedDate;

            lblSelectedDate.Text =  "Selected Date: " + selectedDate.ToShortDateString();

            Session["leaveDate"] = selectedDate;
        }

        protected void btnApplyLeave_Click(
            object sender,
            EventArgs e)
        {
            if (Session["leaveDate"] != null)
            {
                Response.Redirect("Leave.aspx");
            }
            else
            {
                lblSelectedDate.Text = "Please select a date first.";
            }
        }
    }
}