using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class ParentJobPropertyMap : EntityTypeConfiguration<ParentJobProperty>
    {
        public ParentJobPropertyMap()
        {
            // Primary Key
            this.HasKey(t => new { t.JobID, t.VersID });

            // Properties
            this.Property(t => t.JobID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.VersID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("ParentJobProperty");
            this.Property(t => t.JobID).HasColumnName("JobID");
            this.Property(t => t.VersID).HasColumnName("VersID");
            this.Property(t => t.LangID).HasColumnName("LangID");
            this.Property(t => t.PropID).HasColumnName("PropID");

            // Relationships
            this.HasRequired(t => t.Job)
                .WithMany(t => t.ParentJobProperties)
                .HasForeignKey(d => d.JobID);
            this.HasOptional(t => t.Prop)
                .WithMany(t => t.ParentJobProperties)
                .HasForeignKey(d => d.PropID);

        }
    }
}
