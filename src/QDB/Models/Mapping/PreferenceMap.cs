using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class PreferenceMap : EntityTypeConfiguration<Preference>
    {
        public PreferenceMap()
        {
            // Primary Key
            this.HasKey(t => new { t.MachineName, t.UserID, t.SectionName, t.KeyName });

            // Properties
            this.Property(t => t.MachineName)
                .IsRequired()
                .HasMaxLength(128);

            this.Property(t => t.UserID)
                .IsRequired()
                .HasMaxLength(85);

            this.Property(t => t.SectionName)
                .IsRequired()
                .HasMaxLength(128);

            this.Property(t => t.KeyName)
                .IsRequired()
                .HasMaxLength(255);

            this.Property(t => t.Value)
                .IsRequired()
                .HasMaxLength(255);

            // Table & Column Mappings
            this.ToTable("Preference");
            this.Property(t => t.MachineName).HasColumnName("MachineName");
            this.Property(t => t.UserID).HasColumnName("UserID");
            this.Property(t => t.SectionName).HasColumnName("SectionName");
            this.Property(t => t.KeyName).HasColumnName("KeyName");
            this.Property(t => t.Value).HasColumnName("Value");
        }
    }
}
