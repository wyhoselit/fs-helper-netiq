using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class QLogonoffHistoryMap : EntityTypeConfiguration<QLogonoffHistory>
    {
        public QLogonoffHistoryMap()
        {
            // Primary Key
            this.HasKey(t => t.QLogHID);

            // Properties
            this.Property(t => t.UserID)
                .HasMaxLength(85);

            this.Property(t => t.MachineName)
                .IsRequired()
                .HasMaxLength(128);

            // Table & Column Mappings
            this.ToTable("QLogonoffHistory");
            this.Property(t => t.QLogHID).HasColumnName("QLogHID");
            this.Property(t => t.UserID).HasColumnName("UserID");
            this.Property(t => t.Type).HasColumnName("Type");
            this.Property(t => t.MachineName).HasColumnName("MachineName");
            this.Property(t => t.OnoffType).HasColumnName("OnoffType");
            this.Property(t => t.LogTime).HasColumnName("LogTime");
        }
    }
}
