

using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web.UI.WebControls;

namespace ECommerceApp
{
    public partial class Products : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["ECommerceDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ApplyFilterAndBind();
            }
        }

        // Step 1: Saare products database se simple SELECT * ke through fetch karo (ADO.NET)
        private List<Product> GetAllProducts()
        {
            List<Product> products = new List<Product>();

            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("SELECT ProductId, Name, Price, ImageUrl, Category FROM Products", con);
                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                while (reader.Read())
                {
                    products.Add(new Product
                    {
                        ProductId = Convert.ToInt32(reader["ProductId"]),
                        Name = reader["Name"].ToString(),
                        Price = Convert.ToDecimal(reader["Price"]),
                        ImageUrl = reader["ImageUrl"].ToString(),
                        Category = reader["Category"].ToString()
                    });
                }
            }
            return products;
        }

        // Step 2: LINQ se filtering karo (yahan asal "Language Integrated Query" use ho raha hai)
        private void ApplyFilterAndBind()
        {
            List<Product> allProducts = GetAllProducts();

            string search = txtSearch.Text.Trim();
            string category = ddlCategory.SelectedValue;

            var filtered = allProducts
                .Where(p => p.Name.ToLower().Contains(search.ToLower()))
                .Where(p => string.IsNullOrEmpty(category) || p.Category == category)
                .OrderBy(p => p.Name)
                .ToList();

            rptProducts.DataSource = filtered;
            rptProducts.DataBind();
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            ApplyFilterAndBind();
        }

        protected void ddlCategory_SelectedIndexChanged(object sender, EventArgs e)
        {
            ApplyFilterAndBind();
        }

        protected void rptProducts_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "AddToCart")
            {
                int productId = Convert.ToInt32(e.CommandArgument);

                // LINQ: us specific product ko list mein se dhoondo
                List<Product> allProducts = GetAllProducts();
                Product selected = allProducts.FirstOrDefault(p => p.ProductId == productId);

                if (selected != null)
                {
                    List<CartItem> cart = Session["Cart"] as List<CartItem>;
                    if (cart == null) cart = new List<CartItem>();

                    // LINQ: dekho yeh product cart mein pehle se hai ya nahi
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
                }

                lblMessage.Text = "Item added to cart!";
                lblMessage.Visible = true;
                ApplyFilterAndBind();
            }
        }
    }
}
