using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class MSStatuMap : EntityTypeConfiguration<MSStatu>
    {
        public MSStatuMap()
        {
            // Primary Key
            this.HasKey(t => new { t.MSID, t.MachineObjID, t.UUID });

            // Properties
            this.Property(t => t.MSID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.Identity);

            this.Property(t => t.MachineObjID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.UUID)
                .IsRequired()
                .HasMaxLength(255);

            // Table & Column Mappings
            this.ToTable("MSStatus");
            this.Property(t => t.MSID).HasColumnName("MSID");
            this.Property(t => t.MachineObjID).HasColumnName("MachineObjID");
            this.Property(t => t.UUID).HasColumnName("UUID");
            this.Property(t => t.ModificationTime).HasColumnName("ModificationTime");
        }
    }
}
