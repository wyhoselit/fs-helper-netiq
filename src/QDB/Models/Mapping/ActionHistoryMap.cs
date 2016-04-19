using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class ActionHistoryMap : EntityTypeConfiguration<ActionHistory>
    {
        public ActionHistoryMap()
        {
            // Primary Key
            this.HasKey(t => t.AHID);

            // Properties
            this.Property(t => t.KSName)
                .HasMaxLength(256);

            this.Property(t => t.Operation)
                .HasMaxLength(40);

            this.Property(t => t.MachineName)
                .HasMaxLength(128);

            this.Property(t => t.ReservedVarchar)
                .HasMaxLength(255);

            // Table & Column Mappings
            this.ToTable("ActionHistory");
            this.Property(t => t.AHID).HasColumnName("AHID");
            this.Property(t => t.ActionID).HasColumnName("ActionID");
            this.Property(t => t.OwnerJobID).HasColumnName("OwnerJobID");
            this.Property(t => t.ActionIdx).HasColumnName("ActionIdx");
            this.Property(t => t.EventID).HasColumnName("EventID");
            this.Property(t => t.KSName).HasColumnName("KSName");
            this.Property(t => t.LogTime).HasColumnName("LogTime");
            this.Property(t => t.Operation).HasColumnName("Operation");
            this.Property(t => t.ModificationTime).HasColumnName("ModificationTime");
            this.Property(t => t.MachineName).HasColumnName("MachineName");
            this.Property(t => t.ReservedInteger1).HasColumnName("ReservedInteger1");
            this.Property(t => t.ReservedVarchar).HasColumnName("ReservedVarchar");
        }
    }
}
