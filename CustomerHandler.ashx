<%@ WebHandler Language="C#" Class="CustomerHandler" %>

using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web;
using System.Web.Script.Serialization;

public class CustomerHandler : IHttpHandler
{
    public void ProcessRequest(HttpContext context)
    {
        context.Response.ContentType = "application/json";
        context.Response.ContentEncoding = System.Text.Encoding.UTF8;
        string mobile = context.Request["mobile"];
        object result;

        if (string.IsNullOrWhiteSpace(mobile))
        {
            result = new
            {
                ok = false,
                msg = "Mobile number is required."
            };

            WriteResponse(context, result);
            return;
        }

        mobile = mobile.Trim();

        try
        {
            string connectionString = ConfigurationManager.ConnectionStrings["Forever"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();
                string customerId = "";
                using (SqlCommand cmd = new SqlCommand("sp_CustomerMaster", con))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@Flag", "2");
                    cmd.Parameters.AddWithValue("@MobileNo", mobile);
                    using (SqlDataReader dr = cmd.ExecuteReader())
                    {
                        if (dr.Read())
                        {
                            customerId = Convert.ToString(dr["Customer_ID"]);

                        }
                    }
                }
                if (string.IsNullOrEmpty(customerId))
                {
                    result = new
                    {
                        ok = false,
                        msg = "Customer not found."
                    };

                    WriteResponse(context, result);

                    return;
                }

                // =====================================================
                // 3. GET CUSTOMER ADDRESS
                // =====================================================

                DataTable dtAddress = new DataTable();
                using (SqlCommand cmdAddress = new SqlCommand("SP_AllAddressMaster", con))
                {
                    cmdAddress.CommandType = CommandType.StoredProcedure;
                    cmdAddress.Parameters.AddWithValue("@Flag","SELECT");
                    cmdAddress.Parameters.AddWithValue("@CustomerID", customerId);
                    using (SqlDataAdapter da = new SqlDataAdapter(cmdAddress))
                    {
                        da.Fill(dtAddress);
                    }
                }

                // =====================================================
                // 4. CUSTOMER FOUND BUT NO ADDRESS
                // =====================================================

                if (dtAddress.Rows.Count == 0)
                {
                    result = new
                    {
                        ok = true,
                        msg = "Customer found but address not found.",
                        CustomerID = customerId,
                        MobileNo = mobile,
                        HasAddress = false
                    };

                    WriteResponse(context, result);
                    return;
                }

                // =====================================================
                // 5. GET FIRST ADDRESS
                // =====================================================

                DataRow row = dtAddress.Rows[0];

                // Safely get columns
                string addressId = GetColumnValue(row, "Address_ID");
                string name = GetColumnValue(row, "Name");
                string address = GetColumnValue(row, "Address");
                string city = GetColumnValue(row, "City");
                string state = GetColumnValue(row, "State");
                string pincode = GetColumnValue(row, "Pincode");

                // =====================================================
                // 6. FINAL RESPONSE
                // =====================================================

                result = new
                {
                    ok = true,
                    msg = "Customer found.",
                    CustomerID = customerId,
                    MobileNo = mobile,
                    HasAddress = true,
                    AddressID = addressId,
                    Name = name,
                    Address = address,
                    City = city,
                    State = state,
                    Pincode = pincode
                };
            }
        }
        catch (Exception ex)
        {
            result = new
            {
                ok = false,
                msg = ex.Message
            };
        }

        WriteResponse(context, result);
    }


    // =============================================================
    // WRITE JSON RESPONSE
    // =============================================================

    private void WriteResponse(HttpContext context, object result)
    {
        JavaScriptSerializer js = new JavaScriptSerializer();

        context.Response.Write(
            js.Serialize(result)
        );
    }


    // =============================================================
    // SAFELY GET DATATABLE COLUMN VALUE
    // =============================================================

    private string GetColumnValue(DataRow row, string columnName)
    {
        if (row.Table.Columns.Contains(columnName))
        {
            if (row[columnName] != DBNull.Value)
            {
                return Convert.ToString(row[columnName]);
            }
        }

        return "";
    }


    // =============================================================
    // IHttpHandler
    // =============================================================

    public bool IsReusable
    {
        get
        {
            return false;
        }
    }
}