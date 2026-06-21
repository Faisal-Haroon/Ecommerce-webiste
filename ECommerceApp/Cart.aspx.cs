
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI.WebControls;

namespace ECommerceApp
{
    public partial class Cart : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindCart();
            }
        }

        private void BindCart()
        {
            List<CartItem> cart = Session["Cart"] as List<CartItem>;
            if (cart == null) cart = new List<CartItem>();

            gvCart.DataSource = cart;
            gvCart.DataBind();

            lblGrandTotal.Text = cart.Sum(c => c.Total).ToString("C");
        }

        protected void gvCart_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "RemoveItem")
            {
                int productId = Convert.ToInt32(e.CommandArgument);
                List<CartItem> cart = Session["Cart"] as List<CartItem>;
                if (cart != null)
                {
                    cart.RemoveAll(c => c.ProductId == productId);
                    Session["Cart"] = cart;
                }
                BindCart();
            }
        }

        protected void btnCheckout_Click(object sender, EventArgs e)
        {
            List<CartItem> cart = Session["Cart"] as List<CartItem>;
            if (cart == null || cart.Count == 0)
            {
                Response.Write("<script>alert('Your cart is empty!');</script>");
                return;
            }
            Response.Redirect("Checkout.aspx");
        }
    }
}
