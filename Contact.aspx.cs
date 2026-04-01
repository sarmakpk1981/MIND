using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MIND
{
    public partial class Contact : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                if (!IsPostBack)
                {
                    // Initialize page state here.
                    // Example: populate controls, set default values, etc.
                    // Keep minimal to avoid side effects that could cause startup errors.
                }
            }
            catch (Exception ex)
            {
                // Log full exception for diagnostics
                System.Diagnostics.Trace.TraceError("Contact.Page_Load error: {0}", ex);

                // If there's a Label with ID "ErrorMessage" on the page, show a friendly message.
                var errorLabel = FindControl("ErrorMessage") as Label;
                if (errorLabel != null)
                {
                    errorLabel.Text = "An unexpected error occurred while loading the page.";
                }

                // In debug mode rethrow to aid troubleshooting, otherwise swallow to avoid exposing details.
                if (System.Web.HttpContext.Current?.IsDebuggingEnabled == true)
                {
                    throw;
                }
            }
        }
    }
}