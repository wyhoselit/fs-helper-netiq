using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class SExRightMap : EntityTypeConfiguration<SExRight>
    {
        public SExRightMap()
        {
            // Primary Key
            this.HasKey(t => new { t.RoleID, t.MachineObjID, t.RightID });

            // Properties
            this.Property(t => t.RoleID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.MachineObjID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.RightID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("SExRight");
            this.Property(t => t.RoleID).HasColumnName("RoleID");
            this.Property(t => t.MachineObjID).HasColumnName("MachineObjID");
            this.Property(t => t.RightID).HasColumnName("RightID");

            // Relationships
            this.HasRequired(t => t.Object)
                .WithMany(t => t.SExRights)
                .HasForeignKey(d => d.MachineObjID);
            this.HasRequired(t => t.SRole)
                .WithMany(t => t.SExRights)
                .HasForeignKey(d => d.RoleID);

        }
    }
}
