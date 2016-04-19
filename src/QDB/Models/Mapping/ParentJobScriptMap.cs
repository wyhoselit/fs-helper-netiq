using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class ParentJobScriptMap : EntityTypeConfiguration<ParentJobScript>
    {
        public ParentJobScriptMap()
        {
            // Primary Key
            this.HasKey(t => new { t.JobID, t.VersID, t.LangID });

            // Properties
            this.Property(t => t.JobID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.VersID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.LangID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("ParentJobScript");
            this.Property(t => t.JobID).HasColumnName("JobID");
            this.Property(t => t.VersID).HasColumnName("VersID");
            this.Property(t => t.LangID).HasColumnName("LangID");
            this.Property(t => t.JobScriptXMLPt).HasColumnName("JobScriptXMLPt");

            // Relationships
            this.HasRequired(t => t.ParentJobProperty)
                .WithMany(t => t.ParentJobScripts)
                .HasForeignKey(d => new { d.JobID, d.VersID });

        }
    }
}
