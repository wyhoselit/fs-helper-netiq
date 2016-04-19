using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class CC_SrvEventJobCountMap : EntityTypeConfiguration<CC_SrvEventJobCount>
    {
        public CC_SrvEventJobCountMap()
        {
            // Primary Key
            this.HasKey(t => new { t.RootMachineObjID, t.SrvObjID });

            // Properties
            this.Property(t => t.RootMachineObjID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.SrvObjID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("CC_SrvEventJobCount");
            this.Property(t => t.RootMachineObjID).HasColumnName("RootMachineObjID");
            this.Property(t => t.SrvObjID).HasColumnName("SrvObjID");
            this.Property(t => t.C1EventCount).HasColumnName("C1EventCount");
            this.Property(t => t.C2EventCount).HasColumnName("C2EventCount");
            this.Property(t => t.C3EventCount).HasColumnName("C3EventCount");
            this.Property(t => t.C4EventCount).HasColumnName("C4EventCount");
            this.Property(t => t.JobCount).HasColumnName("JobCount");

            // Relationships
            this.HasRequired(t => t.Object)
                .WithMany(t => t.CC_SrvEventJobCount)
                .HasForeignKey(d => d.SrvObjID);

        }
    }
}
