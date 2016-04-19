using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class DataHeaderMap : EntityTypeConfiguration<DataHeader>
    {
        public DataHeaderMap()
        {
            // Primary Key
            this.HasKey(t => t.DataID);

            // Properties
            this.Property(t => t.Legend)
                .IsRequired()
                .HasMaxLength(128);

            this.Property(t => t.MachineName)
                .HasMaxLength(128);

            this.Property(t => t.KPName)
                .HasMaxLength(256);

            this.Property(t => t.HiddenLegend)
                .HasMaxLength(128);

            this.Property(t => t.StreamName)
                .HasMaxLength(1024);

            this.Property(t => t.ReservedVarchar1)
                .HasMaxLength(255);

            // Table & Column Mappings
            this.ToTable("DataHeader");
            this.Property(t => t.DataID).HasColumnName("DataID");
            this.Property(t => t.ParentJobID).HasColumnName("ParentJobID");
            this.Property(t => t.JobID).HasColumnName("JobID");
            this.Property(t => t.Config).HasColumnName("Config");
            this.Property(t => t.nLogIter).HasColumnName("nLogIter");
            this.Property(t => t.MCMachineObjID).HasColumnName("MCMachineObjID");
            this.Property(t => t.ObjID).HasColumnName("ObjID");
            this.Property(t => t.KPID).HasColumnName("KPID");
            this.Property(t => t.StreamID).HasColumnName("StreamID");
            this.Property(t => t.GraphID).HasColumnName("GraphID");
            this.Property(t => t.Legend).HasColumnName("Legend");
            this.Property(t => t.DynamicLegendXMLPt).HasColumnName("DynamicLegendXMLPt");
            this.Property(t => t.SchemaXMLPt).HasColumnName("SchemaXMLPt");
            this.Property(t => t.LogLimit).HasColumnName("LogLimit");
            this.Property(t => t.Color).HasColumnName("Color");
            this.Property(t => t.Style).HasColumnName("Style");
            this.Property(t => t.MaxVal).HasColumnName("MaxVal");
            this.Property(t => t.MinVal).HasColumnName("MinVal");
            this.Property(t => t.HighWatermark).HasColumnName("HighWatermark");
            this.Property(t => t.LowWatermark).HasColumnName("LowWatermark");
            this.Property(t => t.Interval).HasColumnName("Interval");
            this.Property(t => t.PtCount).HasColumnName("PtCount");
            this.Property(t => t.ModificationTime).HasColumnName("ModificationTime");
            this.Property(t => t.Status).HasColumnName("Status");
            this.Property(t => t.MachineName).HasColumnName("MachineName");
            this.Property(t => t.KPName).HasColumnName("KPName");
            this.Property(t => t.IconID).HasColumnName("IconID");
            this.Property(t => t.HiddenLegend).HasColumnName("HiddenLegend");
            this.Property(t => t.StreamName).HasColumnName("StreamName");
            this.Property(t => t.LastVal).HasColumnName("LastVal");
            this.Property(t => t.StatAvgVal).HasColumnName("StatAvgVal");
            this.Property(t => t.StatMaxVal).HasColumnName("StatMaxVal");
            this.Property(t => t.StatMinVal).HasColumnName("StatMinVal");
            this.Property(t => t.ReservedInteger1).HasColumnName("ReservedInteger1");
            this.Property(t => t.ReservedInteger2).HasColumnName("ReservedInteger2");
            this.Property(t => t.ReservedVarchar1).HasColumnName("ReservedVarchar1");
            this.Property(t => t.QDW_Flag).HasColumnName("QDW_Flag");
        }
    }
}
