using System;
using System.Web;

namespace Practical5
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.Cookies["userid"] != null)
                {
                    txtUserID.Text =
                        Request.Cookies["userid"].Value;
                }
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string userID = txtUserID.Text;
            string password = txtPassword.Text;

            if (userID == "student" && password == "1234")
            {
                Session["UserID"] = userID;
                if (chkRememberMe.Checked)
                {
                    HttpCookie cookie = new HttpCookie("userid");

                    cookie.Value = userID;
                    cookie.Expires = DateTime.Now.AddDays(7);

                    Response.Cookies.Add(cookie);
                }
                else
                {
                    if (Request.Cookies["userid"] != null)
                    {
                        HttpCookie cookie = new HttpCookie("userid");
                        cookie.Expires = DateTime.Now.AddDays(-1);
                        Response.Cookies.Add(cookie);
                    }
                }

                Response.Redirect("Academic Calendar.aspx");
            }
            else
            {
                lblMessage.Text = "Invalid username or password.";
            }
        }
    }
}