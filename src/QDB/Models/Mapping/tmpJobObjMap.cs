using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class tmpJobObjMap : EntityTypeConfiguration<tmpJobObj>
    {
        public tmpJobObjMap()
        {
            // Primary Key
            this.HasKey(t => new { t.ObjID, t.spid });

            // Properties
            this.Property(t => t.ObjID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.spid)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("tmpJobObj");
            this.Property(t => t.MachineObjID).HasColumnName("MachineObjID");
            this.Property(t => t.ObjID).HasColumnName("ObjID");
            this.Property(t => t.RootSrvObjID).HasColumnName("RootSrvObjID");
            this.Property(t => t.TypeID).HasColumnName("TypeID");
            this.Property(t => t.spid).HasColumnName("spid");
            this.Property(t => t.ModificationTime).HasColumnName("ModificationTime");
        }
    }
}
