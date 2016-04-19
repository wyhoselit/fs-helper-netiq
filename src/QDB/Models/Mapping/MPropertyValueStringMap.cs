using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class MPropertyValueStringMap : EntityTypeConfiguration<MPropertyValueString>
    {
        public MPropertyValueStringMap()
        {
            // Primary Key
            this.HasKey(t => new { t.PropID, t.PropEntityID });

            // Properties
            this.Property(t => t.PropEntityID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.PropValue)
                .IsRequired()
                .HasMaxLength(3000);

            this.Property(t => t.RowStamp)
                .IsRequired()
                .IsFixedLength()
                .HasMaxLength(8)
                .IsRowVersion();

            this.Property(t => t.Reserved2)
                .HasMaxLength(500);

            // Table & Column Mappings
            this.ToTable("MPropertyValueString");
            this.Property(t => t.PropID).HasColumnName("PropID");
            this.Property(t => t.PropValueID).HasColumnName("PropValueID");
            this.Property(t => t.PropEntityID).HasColumnName("PropEntityID");
            this.Property(t => t.PropValue).HasColumnName("PropValue");
            this.Property(t => t.Status).HasColumnName("Status");
            this.Property(t => t.ValueSynced).HasColumnName("ValueSynced");
            this.Property(t => t.ModTime).HasColumnName("ModTime");
            this.Property(t => t.RowStamp).HasColumnName("RowStamp");
            this.Property(t => t.Reserved1).HasColumnName("Reserved1");
            this.Property(t => t.Reserved2).HasColumnName("Reserved2");

            // Relationships
            this.HasRequired(t => t.MProperty)
                .WithMany(t => t.MPropertyValueStrings)
                .HasForeignKey(d => d.PropID);

        }
    }
}
