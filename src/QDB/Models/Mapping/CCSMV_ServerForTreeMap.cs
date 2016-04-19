using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class CCSMV_ServerForTreeMap : EntityTypeConfiguration<CCSMV_ServerForTree>
    {
        public CCSMV_ServerForTreeMap()
        {
            // Primary Key
            this.HasKey(t => t.SrvObjID);

            // Properties
            this.Property(t => t.SrvObjID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.ReservedString1)
                .HasMaxLength(256);

            // Table & Column Mappings
            this.ToTable("CCSMV_ServerForTree");
            this.Property(t => t.SrvObjID).HasColumnName("SrvObjID");
            this.Property(t => t.InsertionTime).HasColumnName("InsertionTime");
            this.Property(t => t.ReservedInteger1).HasColumnName("ReservedInteger1");
            this.Property(t => t.ReservedString1).HasColumnName("ReservedString1");
        }
    }
}
