using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;

namespace ECommerceApp
{
    public partial class ProductDetails : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["ECommerceDB"].ConnectionString;
        int productId;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(Request.QueryString["id"]) || !int.TryParse(Request.QueryString["id"], out productId))
            {
                Response.Redirect("Products.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadProductDetails();
            }
        }

        private void LoadProductDetails()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("SELECT Name, Price, ImageUrl, Category FROM Products WHERE ProductId = @id", con);
                cmd.Parameters.AddWithValue("@id", productId);
                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    lblName.Text = reader["Name"].ToString();
                    lblPrice.Text = Convert.ToDecimal(reader["Price"]).ToString("0.00");
                    lblCategory.Text = reader["Category"].ToString();
                    imgProduct.ImageUrl = reader["ImageUrl"].ToString();
                }
                else
                {
                    Response.Redirect("Products.aspx");
                }
            }
        }

        protected void btnAddToCart_Click(object sender, EventArgs e)
        {
            Product selected = null;
            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("SELECT ProductId, Name, Price, ImageUrl, Category FROM Products WHERE ProductId = @id", con);
                cmd.Parameters.AddWithValue("@id", productId);
                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    selected = new Product
                    {
                        ProductId = Convert.ToInt32(productId),
                        Name = reader["Name"].ToString(),
                        Price = Convert.ToDecimal(reader["Price"]),
                        ImageUrl = reader["ImageUrl"].ToString(),
                        Category = reader["Category"].ToString()
                    };
                }
            }

            if (selected != null)
            {
                List<CartItem> cart = Session["Cart"] as List<CartItem>;
                if (cart == null) cart = new List<CartItem>();

                CartItem existing = cart.FirstOrDefault(c => c.ProductId == productId);
                if (existing != null)
                {
                    existing.Quantity += 1;
                }
                else
                {
                    cart.Add(new CartItem
                    {
                        ProductId = selected.ProductId,
                        ProductName = selected.Name,
                        Price = selected.Price,
                        ImageUrl = selected.ImageUrl,
                        Quantity = 1
                    });
                }
                Session["Cart"] = cart;

                lblMessage.Text = "Item added to cart!";
                lblMessage.Visible = true;
            }
        }
    }
}
