using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class CC_CMMGLastRetrievalTimeProfileMap : EntityTypeConfiguration<CC_CMMGLastRetrievalTimeProfile>
    {
        public CC_CMMGLastRetrievalTimeProfileMap()
        {
            // Primary Key
            this.HasKey(t => new { t.SQLTime, t.LocalMGID });

            // Properties
            this.Property(t => t.LocalMGID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.ApplicationName)
                .HasMaxLength(255);

            this.Property(t => t.UserName)
                .HasMaxLength(255);

            // Table & Column Mappings
            this.ToTable("CC_CMMGLastRetrievalTimeProfile");
            this.Property(t => t.SQLTime).HasColumnName("SQLTime");
            this.Property(t => t.LocalMGID).HasColumnName("LocalMGID");
            this.Property(t => t.OldServerTime).HasColumnName("OldServerTime");
            this.Property(t => t.NewServerTime).HasColumnName("NewServerTime");
            this.Property(t => t.OldEventTime).HasColumnName("OldEventTime");
            this.Property(t => t.NewEventTime).HasColumnName("NewEventTime");
            this.Property(t => t.OldJobTime).HasColumnName("OldJobTime");
            this.Property(t => t.NewJobTime).HasColumnName("NewJobTime");
            this.Property(t => t.ApplicationName).HasColumnName("ApplicationName");
            this.Property(t => t.UserName).HasColumnName("UserName");
        }
    }
}
