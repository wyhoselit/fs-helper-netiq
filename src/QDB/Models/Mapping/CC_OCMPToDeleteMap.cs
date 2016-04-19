using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class CC_OCMPToDeleteMap : EntityTypeConfiguration<CC_OCMPToDelete>
    {
        public CC_OCMPToDeleteMap()
        {
            // Primary Key
            this.HasKey(t => new { t.ObjID, t.VirtualKSID });

            // Properties
            this.Property(t => t.ObjID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.VirtualKSID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("CC_OCMPToDelete");
            this.Property(t => t.ObjID).HasColumnName("ObjID");
            this.Property(t => t.VirtualKSID).HasColumnName("VirtualKSID");
        }
    }
}
