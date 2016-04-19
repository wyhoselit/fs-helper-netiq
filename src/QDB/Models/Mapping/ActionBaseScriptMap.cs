using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class ActionBaseScriptMap : EntityTypeConfiguration<ActionBaseScript>
    {
        public ActionBaseScriptMap()
        {
            // Primary Key
            this.HasKey(t => new { t.ActionID, t.VersID, t.LangID });

            // Properties
            this.Property(t => t.ActionID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.VersID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.LangID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("ActionBaseScript");
            this.Property(t => t.ActionID).HasColumnName("ActionID");
            this.Property(t => t.VersID).HasColumnName("VersID");
            this.Property(t => t.LangID).HasColumnName("LangID");
            this.Property(t => t.ActionScriptXMLPt).HasColumnName("ActionScriptXMLPt");

            // Relationships
            this.HasRequired(t => t.ActionTmpl)
                .WithMany(t => t.ActionBaseScripts)
                .HasForeignKey(d => d.ActionID);

        }
    }
}
