using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class MSDesignationMap : EntityTypeConfiguration<MSDesignation>
    {
        public MSDesignationMap()
        {
            // Primary Key
            this.HasKey(t => new { t.MCID, t.MachineObjID });

            // Properties
            this.Property(t => t.MCID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.Identity);

            this.Property(t => t.MachineObjID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("MSDesignation");
            this.Property(t => t.MCID).HasColumnName("MCID");
            this.Property(t => t.MachineObjID).HasColumnName("MachineObjID");
            this.Property(t => t.PrimaryMSID).HasColumnName("PrimaryMSID");
            this.Property(t => t.SecondaryMSID).HasColumnName("SecondaryMSID");
        }
    }
}
