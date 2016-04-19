using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class QDW_DTSTrackingMap : EntityTypeConfiguration<QDW_DTSTracking>
    {
        public QDW_DTSTrackingMap()
        {
            // Primary Key
            this.HasKey(t => new { t.idQDW_DTSTracking, t.SQLTime });

            // Properties
            this.Property(t => t.idQDW_DTSTracking)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.Identity);

            this.Property(t => t.RDBServerName)
                .HasMaxLength(255);

            this.Property(t => t.RDBSQLServerName)
                .HasMaxLength(255);

            this.Property(t => t.RDBDatabaseName)
                .HasMaxLength(255);

            this.Property(t => t.Version)
                .HasMaxLength(255);

            this.Property(t => t.Description)
                .HasMaxLength(255);

            // Table & Column Mappings
            this.ToTable("QDW_DTSTracking");
            this.Property(t => t.idQDW_DTSTracking).HasColumnName("idQDW_DTSTracking");
            this.Property(t => t.SQLTime).HasColumnName("SQLTime");
            this.Property(t => t.RDBServerName).HasColumnName("RDBServerName");
            this.Property(t => t.RDBSQLServerName).HasColumnName("RDBSQLServerName");
            this.Property(t => t.RDBDatabaseName).HasColumnName("RDBDatabaseName");
            this.Property(t => t.Version).HasColumnName("Version");
            this.Property(t => t.Description).HasColumnName("Description");
            this.Property(t => t.DTSLineage_Full).HasColumnName("DTSLineage_Full");
            this.Property(t => t.DTSLineage_Short).HasColumnName("DTSLineage_Short");
        }
    }
}
