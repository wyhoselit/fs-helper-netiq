using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class DeletedMachJobMap : EntityTypeConfiguration<DeletedMachJob>
    {
        public DeletedMachJobMap()
        {
            // Primary Key
            this.HasKey(t => new { t.MachID, t.MachineName, t.MachStatus, t.JobID, t.JobStatus });

            // Properties
            this.Property(t => t.MachID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.MachineName)
                .IsRequired()
                .HasMaxLength(128);

            this.Property(t => t.MachStatus)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.JobID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.JobStatus)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.PrimaryMS)
                .HasMaxLength(128);

            this.Property(t => t.SecondaryMS)
                .HasMaxLength(128);

            // Table & Column Mappings
            this.ToTable("DeletedMachJob");
            this.Property(t => t.MachID).HasColumnName("MachID");
            this.Property(t => t.MachineName).HasColumnName("MachineName");
            this.Property(t => t.MachStatus).HasColumnName("MachStatus");
            this.Property(t => t.JobID).HasColumnName("JobID");
            this.Property(t => t.JobStatus).HasColumnName("JobStatus");
            this.Property(t => t.PrimaryMS).HasColumnName("PrimaryMS");
            this.Property(t => t.SecondaryMS).HasColumnName("SecondaryMS");
        }
    }
}
