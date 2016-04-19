using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class vDataHeaderXMLMap : EntityTypeConfiguration<vDataHeaderXML>
    {
        public vDataHeaderXMLMap()
        {
            // Primary Key
            this.HasKey(t => new { t.DataID, t.JobID, t.MachineObjID, t.ModificationTime });

            // Properties
            this.Property(t => t.DataID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.JobID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.RawKSName)
                .HasMaxLength(256);

            this.Property(t => t.ModKSName)
                .HasMaxLength(128);

            this.Property(t => t.ModLegend)
                .HasMaxLength(255);

            this.Property(t => t.KSLegend)
                .HasMaxLength(386);

            this.Property(t => t.Units)
                .HasMaxLength(255);

            this.Property(t => t.MachineName)
                .HasMaxLength(128);

            this.Property(t => t.ServerName)
                .HasMaxLength(128);

            this.Property(t => t.ObjectName)
                .HasMaxLength(128);

            this.Property(t => t.MachineObjID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.ModificationTime)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("vDataHeaderXML");
            this.Property(t => t.DataID).HasColumnName("DataID");
            this.Property(t => t.JobID).HasColumnName("JobID");
            this.Property(t => t.RawKSName).HasColumnName("RawKSName");
            this.Property(t => t.ModKSName).HasColumnName("ModKSName");
            this.Property(t => t.ModLegend).HasColumnName("ModLegend");
            this.Property(t => t.KSLegend).HasColumnName("KSLegend");
            this.Property(t => t.Units).HasColumnName("Units");
            this.Property(t => t.MachineName).HasColumnName("MachineName");
            this.Property(t => t.ServerName).HasColumnName("ServerName");
            this.Property(t => t.ObjectName).HasColumnName("ObjectName");
            this.Property(t => t.MachineObjID).HasColumnName("MachineObjID");
            this.Property(t => t.ServerObjID).HasColumnName("ServerObjID");
            this.Property(t => t.ObjID).HasColumnName("ObjID");
            this.Property(t => t.DynamicLegendXML).HasColumnName("DynamicLegendXML");
            this.Property(t => t.SchemaXML).HasColumnName("SchemaXML");
            this.Property(t => t.ModificationTime).HasColumnName("ModificationTime");
        }
    }
}
