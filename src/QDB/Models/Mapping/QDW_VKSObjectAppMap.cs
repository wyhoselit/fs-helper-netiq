using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class QDW_VKSObjectAppMap : EntityTypeConfiguration<QDW_VKSObjectApp>
    {
        public QDW_VKSObjectAppMap()
        {
            // Primary Key
            this.HasKey(t => new { t.KSName, t.VirtualKSID, t.ApplicationLevel, t.LeafLevel });

            // Properties
            this.Property(t => t.KSName)
                .IsRequired()
                .HasMaxLength(256);

            this.Property(t => t.VirtualKSID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.ApplicationLevel)
                .IsRequired()
                .HasMaxLength(255);

            this.Property(t => t.LeafLevel)
                .IsRequired()
                .HasMaxLength(255);

            // Table & Column Mappings
            this.ToTable("QDW_VKSObjectApp");
            this.Property(t => t.KSName).HasColumnName("KSName");
            this.Property(t => t.VirtualKSID).HasColumnName("VirtualKSID");
            this.Property(t => t.ApplicationLevel).HasColumnName("ApplicationLevel");
            this.Property(t => t.LeafLevel).HasColumnName("LeafLevel");
        }
    }
}
