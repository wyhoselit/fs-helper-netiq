using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class CC_ManagementGroupMap : EntityTypeConfiguration<CC_ManagementGroup>
    {
        public CC_ManagementGroupMap()
        {
            // Primary Key
            this.HasKey(t => t.LocalMGID);

            // Properties
            this.Property(t => t.MGName)
                .HasMaxLength(255);

            // Table & Column Mappings
            this.ToTable("CC_ManagementGroup");
            this.Property(t => t.LocalMGID).HasColumnName("LocalMGID");
            this.Property(t => t.MGGUID).HasColumnName("MGGUID");
            this.Property(t => t.MGName).HasColumnName("MGName");
            this.Property(t => t.EventFilterType).HasColumnName("EventFilterType");
            this.Property(t => t.JobFilterType).HasColumnName("JobFilterType");
            this.Property(t => t.MGServerRepopulationNeeded).HasColumnName("MGServerRepopulationNeeded");
            this.Property(t => t.ModificationTime).HasColumnName("ModificationTime");
        }
    }
}
