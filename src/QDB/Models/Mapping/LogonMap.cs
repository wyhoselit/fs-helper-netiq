using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class LogonMap : EntityTypeConfiguration<Logon>
    {
        public LogonMap()
        {
            // Primary Key
            this.HasKey(t => new { t.UserID, t.ViewID, t.MachineName, t.Type, t.LogonTime });

            // Properties
            this.Property(t => t.UserID)
                .IsRequired()
                .HasMaxLength(85);

            this.Property(t => t.ViewID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.MachineName)
                .IsRequired()
                .HasMaxLength(128);

            this.Property(t => t.Type)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.LogonTime)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("Logon");
            this.Property(t => t.UserID).HasColumnName("UserID");
            this.Property(t => t.ViewID).HasColumnName("ViewID");
            this.Property(t => t.MachineName).HasColumnName("MachineName");
            this.Property(t => t.Type).HasColumnName("Type");
            this.Property(t => t.LogonTime).HasColumnName("LogonTime");
            this.Property(t => t.EndPoint).HasColumnName("EndPoint");
        }
    }
}
