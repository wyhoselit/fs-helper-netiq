using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class ViewMap : EntityTypeConfiguration<View>
    {
        public ViewMap()
        {
            // Primary Key
            this.HasKey(t => t.ViewID);

            // Properties
            this.Property(t => t.Name)
                .IsRequired()
                .HasMaxLength(20);

            this.Property(t => t.CreateUserID)
                .IsRequired()
                .HasMaxLength(85);

            this.Property(t => t.ViewType)
                .HasMaxLength(40);

            // Table & Column Mappings
            this.ToTable("Views");
            this.Property(t => t.ViewID).HasColumnName("ViewID");
            this.Property(t => t.Name).HasColumnName("Name");
            this.Property(t => t.CreateUserID).HasColumnName("CreateUserID");
            this.Property(t => t.CreateTime).HasColumnName("CreateTime");
            this.Property(t => t.MapID).HasColumnName("MapID");
            this.Property(t => t.RootObjID).HasColumnName("RootObjID");
            this.Property(t => t.ModificationTime).HasColumnName("ModificationTime");
            this.Property(t => t.ViewType).HasColumnName("ViewType");
            this.Property(t => t.Status).HasColumnName("Status");

            // Relationships
            this.HasRequired(t => t.Object)
                .WithMany(t => t.Views)
                .HasForeignKey(d => d.RootObjID);

        }
    }
}
