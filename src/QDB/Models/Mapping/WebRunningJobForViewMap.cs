using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class WebRunningJobForViewMap : EntityTypeConfiguration<WebRunningJobForView>
    {
        public WebRunningJobForViewMap()
        {
            // Primary Key
            this.HasKey(t => new { t.ViewID, t.RunningJobCount, t.ModificationTime });

            // Properties
            this.Property(t => t.ViewID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.RunningJobCount)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.ModificationTime)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("WebRunningJobForView");
            this.Property(t => t.ViewID).HasColumnName("ViewID");
            this.Property(t => t.RunningJobCount).HasColumnName("RunningJobCount");
            this.Property(t => t.ModificationTime).HasColumnName("ModificationTime");
        }
    }
}
