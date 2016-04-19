using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class ArchiveDataHeaderMap : EntityTypeConfiguration<ArchiveDataHeader>
    {
        public ArchiveDataHeaderMap()
        {
            // Primary Key
            this.HasKey(t => new { t.DataID, t.ParentJobID, t.JobID, t.Config, t.nLogIter, t.MCMachineObjID, t.KPID, t.StreamID, t.GraphID, t.Legend, t.LogLimit, t.Color, t.Style, t.MaxVal, t.MinVal, t.HighWatermark, t.LowWatermark, t.Interval, t.ModificationTime });

            // Properties
            this.Property(t => t.DataID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.ParentJobID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.JobID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.Config)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.nLogIter)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.MCMachineObjID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.KPID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.StreamID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.GraphID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.Legend)
                .IsRequired()
                .HasMaxLength(128);

            this.Property(t => t.LogLimit)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.Color)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.Style)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.Interval)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.MachineName)
                .HasMaxLength(128);

            this.Property(t => t.KPName)
                .HasMaxLength(256);

            this.Property(t => t.HiddenLegend)
                .HasMaxLength(128);

            this.Property(t => t.StreamName)
                .HasMaxLength(1024);

            this.Property(t => t.ModificationTime)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("ArchiveDataHeader");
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
            this.Property(t => t.MachineName).HasColumnName("MachineName");
            this.Property(t => t.KPName).HasColumnName("KPName");
            this.Property(t => t.HiddenLegend).HasColumnName("HiddenLegend");
            this.Property(t => t.StreamName).HasColumnName("StreamName");
            this.Property(t => t.ModificationTime).HasColumnName("ModificationTime");
            this.Property(t => t.LastVal).HasColumnName("LastVal");
            this.Property(t => t.StatAvgVal).HasColumnName("StatAvgVal");
            this.Property(t => t.StatMaxVal).HasColumnName("StatMaxVal");
            this.Property(t => t.StatMinVal).HasColumnName("StatMinVal");
            this.Property(t => t.QDW_Flag).HasColumnName("QDW_Flag");
            this.Property(t => t.Status).HasColumnName("Status");
        }
    }
}
