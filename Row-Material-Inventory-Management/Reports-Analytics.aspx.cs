using System;
using System.Collections.Generic;
using System.Web.Script.Serialization;
using System.Linq;
using System.Web.UI;

public partial class _ReportsAnalytics : System.Web.UI.Page
{
    public string HighValueLabelsJson;
    public string HighValueAmountsJson;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            HighValueLabelsJson = "[]";
            HighValueAmountsJson = "[]";

            LoadHighValueMaterials();
        }
    }
    private void LoadHighValueMaterials()
    {
       
        var rawMaterials = new List<MaterialValuationItem>
            {
                new MaterialValuationItem { MaterialName = "Redensyl Active",    CurrentStock = 12.5m,  UnitRate = 48500m }, // ₹6,06,250
                new MaterialValuationItem { MaterialName = "Hyaluronic Acid",    CurrentStock = 25.0m,  UnitRate = 18200m }, // ₹4,55,000
                new MaterialValuationItem { MaterialName = "Argan Oil (Cold)",   CurrentStock = 120.0m, UnitRate = 2800m },  // ₹3,36,000
                new MaterialValuationItem { MaterialName = "Niacinamide Pure",   CurrentStock = 350.0m, UnitRate = 850m },   // ₹2,97,500
                new MaterialValuationItem { MaterialName = "Squalane Olive",     CurrentStock = 85.0m,  UnitRate = 3200m },  // ₹2,72,000
                new MaterialValuationItem { MaterialName = "Salicylic Acid USP", CurrentStock = 400.0m, UnitRate = 540m },   // ₹2,16,000
                new MaterialValuationItem { MaterialName = "Fragrance Jasmine",  CurrentStock = 60.0m,  UnitRate = 3100m },  // ₹1,86,000
                new MaterialValuationItem { MaterialName = "Cetyl Alcohol",      CurrentStock = 1200m,  UnitRate = 145m },   // ₹1,74,000
                new MaterialValuationItem { MaterialName = "Vitamin C Derivative", CurrentStock = 30.0m, UnitRate = 5200m }, // ₹1,56,000
                new MaterialValuationItem { MaterialName = "Polysorbate 20",     CurrentStock = 650.0m, UnitRate = 220m },   // ₹1,43,000
                new MaterialValuationItem { MaterialName = "Citric Acid Anhyd.", CurrentStock = 800.0m, UnitRate = 110m }   // ₹88,000 (Excluded: #11)
            };

           // Order by total value in descending order and select top 10

            var top10Items = rawMaterials.Select(m => new { m.MaterialName,
                TotalHoldingValue = Math.Round(m.CurrentStock * m.UnitRate, 2)
            }).OrderByDescending(x => x.TotalHoldingValue).Take(10).ToList();

        var labels = top10Items.Select(x => x.MaterialName).ToArray();
        var amounts = top10Items.Select(x => x.TotalHoldingValue).ToArray();

        var serializer = new JavaScriptSerializer();
        HighValueLabelsJson = serializer.Serialize(labels);
        HighValueAmountsJson = serializer.Serialize(amounts);
    }

    public class MaterialValuationItem
    {
        public string MaterialName { get; set; }
        public decimal CurrentStock { get; set; }
        public decimal UnitRate { get; set; }
    }

}
