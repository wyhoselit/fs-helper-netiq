using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class MCVersLangMap : EntityTypeConfiguration<MCVersLang>
    {
        public MCVersLangMap()
        {
            // Primary Key
            this.HasKey(t => new { t.MCMachineObjID, t.VersID, t.LangID, t.ModificationTime });

            // Properties
            this.Property(t => t.MCMachineObjID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.VersID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.LangID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.ModificationTime)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("MCVersLang");
            this.Property(t => t.MCMachineObjID).HasColumnName("MCMachineObjID");
            this.Property(t => t.VersID).HasColumnName("VersID");
            this.Property(t => t.LangID).HasColumnName("LangID");
            this.Property(t => t.ModificationTime).HasColumnName("ModificationTime");

            // Relationships
            this.HasRequired(t => t.Object)
                .WithMany(t => t.MCVersLangs)
                .HasForeignKey(d => d.MCMachineObjID);

        }
    }
}
