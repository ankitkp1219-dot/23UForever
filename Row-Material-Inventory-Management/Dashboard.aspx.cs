using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class _dashboard : System.Web.UI.Page
{
    public int OkCount;
    public int LowCount;
    public int CritCount;
    public int OutCount;

    public string ConsumedLabelsJson;
    public string ConsumedValuesJson;

    protected void Page_Load(object sender, EventArgs e)
    {
        LoadStockHealthDistribution();
        ConsumedLabelsJson = "[]";
        ConsumedValuesJson = "[]";

        LoadTopConsumedMaterials();
    }
    private void LoadStockHealthDistribution()
    {
        var rawMaterials = new List<RawMaterialItem>
            {
                new RawMaterialItem { Name = "Active Solvent", CurrentStock = 0,   SafetyStock = 100, ReorderPoint = 300 }, 
                new RawMaterialItem { Name = "Packaging Box",  CurrentStock = 70,  SafetyStock = 100, ReorderPoint = 250 }, 
                new RawMaterialItem { Name = "Bottle Caps",    CurrentStock = 180, SafetyStock = 100, ReorderPoint = 300 }, 
                new RawMaterialItem { Name = "Labels Roll",    CurrentStock = 650, SafetyStock = 200, ReorderPoint = 500 }, 
                new RawMaterialItem { Name = "Emulsifier",     CurrentStock = 850, SafetyStock = 150, ReorderPoint = 400 }, 
                new RawMaterialItem { Name = "Preservative",   CurrentStock = 210, SafetyStock = 100, ReorderPoint = 300 } 
            };

        foreach (var item in rawMaterials)
        {
            if (item.CurrentStock <= 0)
            {
                OutCount++;
            }
            else if (item.CurrentStock <= item.SafetyStock)
            {
                CritCount++;
            }
            else if (item.CurrentStock <= item.ReorderPoint)
            {
                LowCount++;
            }
            else
            {
                OkCount++;
            }
        }
    }

    public class RawMaterialItem
    {
        public string Name { get; set; }
        public decimal CurrentStock { get; set; }
        public decimal SafetyStock { get; set; }
        public decimal ReorderPoint { get; set; }
    }

    private void LoadTopConsumedMaterials()
    {
        var rawMaterials = new List<ConsumedMaterialItem>
            {
                new ConsumedMaterialItem { MaterialName = "Ethanol 99%", ConsumedQty = 4250 },
                new ConsumedMaterialItem { MaterialName = "Purified Water", ConsumedQty = 8900 },
                new ConsumedMaterialItem { MaterialName = "Glycerin BP", ConsumedQty = 3120 },
                new ConsumedMaterialItem { MaterialName = "Liquid Paraffin", ConsumedQty = 2450 },
                new ConsumedMaterialItem { MaterialName = "Cetyl Alcohol", ConsumedQty = 1890 },
                new ConsumedMaterialItem { MaterialName = "Citric Acid", ConsumedQty = 1430 },
                new ConsumedMaterialItem { MaterialName = "Sodium Benzoate", ConsumedQty = 1100 },
                new ConsumedMaterialItem { MaterialName = "Zinc Oxide", ConsumedQty = 980 },
                new ConsumedMaterialItem { MaterialName = "Menthol", ConsumedQty = 450 } 
            };
        var top8 = rawMaterials.OrderByDescending(x => x.ConsumedQty).Take(8).ToList();
        var labels = top8.Select(x => x.MaterialName).ToArray();
        var values = top8.Select(x => x.ConsumedQty).ToArray();
        var serializer = new JavaScriptSerializer();
        ConsumedLabelsJson = serializer.Serialize(labels);
        ConsumedValuesJson = serializer.Serialize(values);
    }
    public class ConsumedMaterialItem
    {
        public string MaterialName { get; set; }
        public decimal ConsumedQty { get; set; }
    }
}