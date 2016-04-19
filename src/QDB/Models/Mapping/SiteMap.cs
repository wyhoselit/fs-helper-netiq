using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class SiteMap : EntityTypeConfiguration<Site>
    {
        public SiteMap()
        {
            // Primary Key
            this.HasKey(t => new { t.SiteID, t.Name, t.Type, t.CreateTime, t.UpgradeTime, t.UniqID });

            // Properties
            this.Property(t => t.SiteID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.Name)
                .IsRequired()
                .HasMaxLength(255);

            this.Property(t => t.Type)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.CreateTime)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.UpgradeTime)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.Description)
                .HasMaxLength(255);

            this.Property(t => t.LicenseNo)
                .HasMaxLength(255);

            this.Property(t => t.UniqID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.SiteKey)
                .HasMaxLength(255);

            // Table & Column Mappings
            this.ToTable("Site");
            this.Property(t => t.SiteID).HasColumnName("SiteID");
            this.Property(t => t.Name).HasColumnName("Name");
            this.Property(t => t.Type).HasColumnName("Type");
            this.Property(t => t.Status).HasColumnName("Status");
            this.Property(t => t.CreateTime).HasColumnName("CreateTime");
            this.Property(t => t.UpgradeTime).HasColumnName("UpgradeTime");
            this.Property(t => t.Description).HasColumnName("Description");
            this.Property(t => t.LicenseNo).HasColumnName("LicenseNo");
            this.Property(t => t.UniqID).HasColumnName("UniqID");
            this.Property(t => t.SiteKey).HasColumnName("SiteKey");
        }
    }
}
