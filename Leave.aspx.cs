using System;

namespace Practical5
{
    public partial class Leave : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["leaveDate"] != null)
                {
                    DateTime leaveDate =
                        (DateTime)Session["leaveDate"];

                    lblLeaveDate.Text =
                        leaveDate.ToShortDateString();
                }
                else
                {
                    lblLeaveDate.Text =
                        "No leave date selected.";
                }
            }
        }

        protected void btnSubmit_Click(
            object sender,
            EventArgs e)
        {
            string name = txtName.Text;
            string reason = txtReason.Text;
            string leaveDate = lblLeaveDate.Text;
            string leaveType =
                ddlLeaveType.SelectedItem.Text;
            string leaveAdjustedWith =
                txtLoadAdjustedWith.Text;

            lblMessage.Text =
                "<h3>Leave Submitted Successfully!</h3>" +
                "Name: " + name + "<br/>" +
                "Reason: " + reason + "<br/>" +
                "Leave Date: " + leaveDate + "<br/>" +
                "Leave Type: " + leaveType + "<br/>" +
                "Leave Adjusted With: " +
                leaveAdjustedWith;
        }

        protected void btnLogout_Click(
            object sender,
            EventArgs e)
        {
            Session.Clear();
            Session.Abandon();

            Response.Redirect("Login.aspx");
        }
    }
}