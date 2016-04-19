using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class QDW_ServerGroupTableMap : EntityTypeConfiguration<QDW_ServerGroupTable>
    {
        public QDW_ServerGroupTableMap()
        {
            // Primary Key
            this.HasKey(t => new { t.SiteName, t.ViewName, t.GroupName, t.MachineName });

            // Properties
            this.Property(t => t.SiteName)
                .IsRequired()
                .HasMaxLength(255);

            this.Property(t => t.ViewName)
                .IsRequired()
                .HasMaxLength(255);

            this.Property(t => t.GroupName)
                .IsRequired()
                .HasMaxLength(255);

            this.Property(t => t.MachineName)
                .IsRequired()
                .HasMaxLength(255);

            // Table & Column Mappings
            this.ToTable("QDW_ServerGroupTable");
            this.Property(t => t.SiteName).HasColumnName("SiteName");
            this.Property(t => t.ViewName).HasColumnName("ViewName");
            this.Property(t => t.GroupName).HasColumnName("GroupName");
            this.Property(t => t.MachineName).HasColumnName("MachineName");
        }
    }
}
