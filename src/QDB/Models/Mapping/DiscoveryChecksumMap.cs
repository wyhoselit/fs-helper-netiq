using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class DiscoveryChecksumMap : EntityTypeConfiguration<DiscoveryChecksum>
    {
        public DiscoveryChecksumMap()
        {
            // Primary Key
            this.HasKey(t => new { t.DiscoveryCheckID, t.ViewName, t.Version, t.DiscoveryChecksum1, t.RootMachineObjID, t.ServerName, t.TotalCount });

            // Properties
            this.Property(t => t.DiscoveryCheckID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.Identity);

            this.Property(t => t.ViewName)
                .IsRequired()
                .HasMaxLength(20);

            this.Property(t => t.Version)
                .IsRequired()
                .HasMaxLength(255);

            this.Property(t => t.DiscoveryChecksum1)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.RootMachineObjID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.ServerName)
                .IsRequired()
                .HasMaxLength(255);

            this.Property(t => t.TotalCount)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("DiscoveryChecksum");
            this.Property(t => t.DiscoveryCheckID).HasColumnName("DiscoveryCheckID");
            this.Property(t => t.ViewName).HasColumnName("ViewName");
            this.Property(t => t.Version).HasColumnName("Version");
            this.Property(t => t.DiscoveryChecksum1).HasColumnName("DiscoveryChecksum");
            this.Property(t => t.RootMachineObjID).HasColumnName("RootMachineObjID");
            this.Property(t => t.ServerName).HasColumnName("ServerName");
            this.Property(t => t.TotalCount).HasColumnName("TotalCount");
        }
    }
}
