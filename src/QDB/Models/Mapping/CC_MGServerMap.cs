using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class CC_MGServerMap : EntityTypeConfiguration<CC_MGServer>
    {
        public CC_MGServerMap()
        {
            // Primary Key
            this.HasKey(t => new { t.LocalMGID, t.SrvObjID });

            // Properties
            this.Property(t => t.LocalMGID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.SrvObjID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("CC_MGServer");
            this.Property(t => t.LocalMGID).HasColumnName("LocalMGID");
            this.Property(t => t.SrvObjID).HasColumnName("SrvObjID");
            this.Property(t => t.RootMachineObjID).HasColumnName("RootMachineObjID");
            this.Property(t => t.ModificationTime).HasColumnName("ModificationTime");
            this.Property(t => t.ModificationTime_Event).HasColumnName("ModificationTime_Event");
            this.Property(t => t.ModificationTime_Job).HasColumnName("ModificationTime_Job");

            // Relationships
            this.HasRequired(t => t.CC_ManagementGroup)
                .WithMany(t => t.CC_MGServer)
                .HasForeignKey(d => d.LocalMGID);
            this.HasRequired(t => t.Object)
                .WithMany(t => t.CC_MGServer)
                .HasForeignKey(d => d.SrvObjID);
            this.HasRequired(t => t.Object1)
                .WithMany(t => t.CC_MGServer1)
                .HasForeignKey(d => d.RootMachineObjID);

        }
    }
}
