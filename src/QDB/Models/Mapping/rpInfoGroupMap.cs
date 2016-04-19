using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class rpInfoGroupMap : EntityTypeConfiguration<rpInfoGroup>
    {
        public rpInfoGroupMap()
        {
            // Primary Key
            this.HasKey(t => new { t.idInfoGroup, t.Name, t.Description, t.AggregationName, t.Aggregation, t.Status, t.MaxItemID });

            // Properties
            this.Property(t => t.idInfoGroup)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.Identity);

            this.Property(t => t.Name)
                .IsRequired()
                .HasMaxLength(255);

            this.Property(t => t.Description)
                .IsRequired()
                .HasMaxLength(1000);

            this.Property(t => t.AggregationName)
                .IsRequired()
                .HasMaxLength(255);

            this.Property(t => t.Aggregation)
                .IsRequired()
                .HasMaxLength(4000);

            this.Property(t => t.Status)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.MaxItemID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("rpInfoGroup");
            this.Property(t => t.idInfoGroup).HasColumnName("idInfoGroup");
            this.Property(t => t.Name).HasColumnName("Name");
            this.Property(t => t.Description).HasColumnName("Description");
            this.Property(t => t.AggregationName).HasColumnName("AggregationName");
            this.Property(t => t.Aggregation).HasColumnName("Aggregation");
            this.Property(t => t.Status).HasColumnName("Status");
            this.Property(t => t.MaxItemID).HasColumnName("MaxItemID");
            this.Property(t => t.TextPointerID).HasColumnName("TextPointerID");
        }
    }
}
