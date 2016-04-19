using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class KSScriptMap : EntityTypeConfiguration<KSScript>
    {
        public KSScriptMap()
        {
            // Primary Key
            this.HasKey(t => new { t.KSID, t.LangID });

            // Properties
            this.Property(t => t.KSID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.Name)
                .IsRequired()
                .HasMaxLength(256);

            this.Property(t => t.LangID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.CreateUserID)
                .IsRequired()
                .HasMaxLength(85);

            // Table & Column Mappings
            this.ToTable("KSScript");
            this.Property(t => t.KSID).HasColumnName("KSID");
            this.Property(t => t.Name).HasColumnName("Name");
            this.Property(t => t.VersID).HasColumnName("VersID");
            this.Property(t => t.LangID).HasColumnName("LangID");
            this.Property(t => t.CreateUserID).HasColumnName("CreateUserID");
            this.Property(t => t.CreateTime).HasColumnName("CreateTime");
            this.Property(t => t.KSScriptXMLPt).HasColumnName("KSScriptXMLPt");

            // Relationships
            this.HasRequired(t => t.K)
                .WithMany(t => t.KSScripts)
                .HasForeignKey(d => d.KSID);

        }
    }
}
