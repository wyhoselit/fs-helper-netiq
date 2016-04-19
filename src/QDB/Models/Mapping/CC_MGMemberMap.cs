using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class CC_MGMemberMap : EntityTypeConfiguration<CC_MGMember>
    {
        public CC_MGMemberMap()
        {
            // Primary Key
            this.HasKey(t => new { t.LocalMGID, t.VSGID, t.Type });

            // Properties
            this.Property(t => t.MemberID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.Identity);

            this.Property(t => t.LocalMGID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.VSGID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.Type)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("CC_MGMember");
            this.Property(t => t.MemberID).HasColumnName("MemberID");
            this.Property(t => t.LocalMGID).HasColumnName("LocalMGID");
            this.Property(t => t.VSGID).HasColumnName("VSGID");
            this.Property(t => t.Type).HasColumnName("Type");

            // Relationships
            this.HasRequired(t => t.CC_ManagementGroup)
                .WithMany(t => t.CC_MGMember)
                .HasForeignKey(d => d.LocalMGID);

        }
    }
}
