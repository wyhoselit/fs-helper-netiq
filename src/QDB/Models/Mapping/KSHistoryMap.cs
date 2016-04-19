using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class KSHistoryMap : EntityTypeConfiguration<KSHistory>
    {
        public KSHistoryMap()
        {
            // Primary Key
            this.HasKey(t => t.LogID);

            // Properties
            this.Property(t => t.Name)
                .IsRequired()
                .HasMaxLength(256);

            this.Property(t => t.Operation)
                .HasMaxLength(40);

            this.Property(t => t.UserID)
                .HasMaxLength(85);

            this.Property(t => t.BuildID)
                .HasMaxLength(20);

            this.Property(t => t.LogComment)
                .HasMaxLength(255);

            this.Property(t => t.ReservedVarchar)
                .HasMaxLength(255);

            // Table & Column Mappings
            this.ToTable("KSHistory");
            this.Property(t => t.LogID).HasColumnName("LogID");
            this.Property(t => t.KSID).HasColumnName("KSID");
            this.Property(t => t.Name).HasColumnName("Name");
            this.Property(t => t.Operation).HasColumnName("Operation");
            this.Property(t => t.UserID).HasColumnName("UserID");
            this.Property(t => t.LogTime).HasColumnName("LogTime");
            this.Property(t => t.VersID).HasColumnName("VersID");
            this.Property(t => t.BuildID).HasColumnName("BuildID");
            this.Property(t => t.SourceID).HasColumnName("SourceID");
            this.Property(t => t.LogComment).HasColumnName("LogComment");
            this.Property(t => t.ModificationTime).HasColumnName("ModificationTime");
            this.Property(t => t.ReservedInteger1).HasColumnName("ReservedInteger1");
            this.Property(t => t.ReservedVarchar).HasColumnName("ReservedVarchar");
        }
    }
}
