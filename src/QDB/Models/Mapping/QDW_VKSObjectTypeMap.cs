using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class QDW_VKSObjectTypeMap : EntityTypeConfiguration<QDW_VKSObjectType>
    {
        public QDW_VKSObjectTypeMap()
        {
            // Primary Key
            this.HasKey(t => new { t.KSName, t.VirtualKSID, t.TypeName });

            // Properties
            this.Property(t => t.KSName)
                .IsRequired()
                .HasMaxLength(256);

            this.Property(t => t.VirtualKSID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.TypeName)
                .IsRequired()
                .HasMaxLength(255);

            // Table & Column Mappings
            this.ToTable("QDW_VKSObjectType");
            this.Property(t => t.KSName).HasColumnName("KSName");
            this.Property(t => t.VirtualKSID).HasColumnName("VirtualKSID");
            this.Property(t => t.TypeName).HasColumnName("TypeName");
        }
    }
}
