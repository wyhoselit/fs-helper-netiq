using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class JobObjectMap : EntityTypeConfiguration<JobObject>
    {
        public JobObjectMap()
        {
            // Primary Key
            this.HasKey(t => new { t.JobID, t.TargetObjID });

            // Properties
            this.Property(t => t.JobID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.TargetObjID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("JobObject");
            this.Property(t => t.JobID).HasColumnName("JobID");
            this.Property(t => t.TargetObjID).HasColumnName("TargetObjID");
            this.Property(t => t.ModificationTime).HasColumnName("ModificationTime");
            this.Property(t => t.RootSrvObjID).HasColumnName("RootSrvObjID");
            this.Property(t => t.Status).HasColumnName("Status");
            this.Property(t => t.QDW_Flag).HasColumnName("QDW_Flag");

            // Relationships
            this.HasRequired(t => t.Job)
                .WithMany(t => t.JobObjects)
                .HasForeignKey(d => d.JobID);
            this.HasRequired(t => t.Object)
                .WithMany(t => t.JobObjects)
                .HasForeignKey(d => d.RootSrvObjID);
            this.HasRequired(t => t.Object1)
                .WithMany(t => t.JobObjects1)
                .HasForeignKey(d => d.TargetObjID);

        }
    }
}
