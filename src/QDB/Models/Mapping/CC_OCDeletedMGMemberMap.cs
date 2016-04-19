using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class CC_OCDeletedMGMemberMap : EntityTypeConfiguration<CC_OCDeletedMGMember>
    {
        public CC_OCDeletedMGMemberMap()
        {
            // Primary Key
            this.HasKey(t => new { t.LocalMGID, t.VSGID, t.Type, t.DeleteTime });

            // Properties
            this.Property(t => t.LocalMGID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.VSGID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.Type)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.DeleteTime)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.RemovedBy)
                .HasMaxLength(50);

            // Table & Column Mappings
            this.ToTable("CC_OCDeletedMGMember");
            this.Property(t => t.LocalMGID).HasColumnName("LocalMGID");
            this.Property(t => t.VSGID).HasColumnName("VSGID");
            this.Property(t => t.Type).HasColumnName("Type");
            this.Property(t => t.DeleteTime).HasColumnName("DeleteTime");
            this.Property(t => t.RemovedBy).HasColumnName("RemovedBy");

            // Relationships
            this.HasRequired(t => t.CC_ManagementGroup)
                .WithMany(t => t.CC_OCDeletedMGMember)
                .HasForeignKey(d => d.LocalMGID);

        }
    }
}
