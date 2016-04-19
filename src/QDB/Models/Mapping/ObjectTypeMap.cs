using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class ObjectTypeMap : EntityTypeConfiguration<ObjectType>
    {
        public ObjectTypeMap()
        {
            // Primary Key
            this.HasKey(t => t.TypeID);

            // Properties
            this.Property(t => t.Name)
                .IsRequired()
                .HasMaxLength(40);

            this.Property(t => t.Header1)
                .HasMaxLength(20);

            this.Property(t => t.Header2)
                .HasMaxLength(20);

            this.Property(t => t.Header3)
                .HasMaxLength(20);

            this.Property(t => t.Header4)
                .HasMaxLength(20);

            this.Property(t => t.Header5)
                .HasMaxLength(20);

            this.Property(t => t.Header6)
                .HasMaxLength(20);

            this.Property(t => t.Header7)
                .HasMaxLength(20);

            this.Property(t => t.Header8)
                .HasMaxLength(20);

            // Table & Column Mappings
            this.ToTable("ObjectType");
            this.Property(t => t.TypeID).HasColumnName("TypeID");
            this.Property(t => t.Name).HasColumnName("Name");
            this.Property(t => t.IconID).HasColumnName("IconID");
            this.Property(t => t.Header1).HasColumnName("Header1");
            this.Property(t => t.Header2).HasColumnName("Header2");
            this.Property(t => t.Header3).HasColumnName("Header3");
            this.Property(t => t.Header4).HasColumnName("Header4");
            this.Property(t => t.Header5).HasColumnName("Header5");
            this.Property(t => t.Header6).HasColumnName("Header6");
            this.Property(t => t.Header7).HasColumnName("Header7");
            this.Property(t => t.Header8).HasColumnName("Header8");
            this.Property(t => t.ComponentID).HasColumnName("ComponentID");
            this.Property(t => t.VTypeID).HasColumnName("VTypeID");

            // Relationships
            this.HasMany(t => t.VirtualKS)
                .WithMany(t => t.ObjectTypes)
                .Map(m =>
                    {
                        m.ToTable("VirtualKS_ObjectType");
                        m.MapLeftKey("TypeID");
                        m.MapRightKey("VirtualKSID");
                    });

            this.HasOptional(t => t.Component)
                .WithMany(t => t.ObjectTypes)
                .HasForeignKey(d => d.ComponentID);

        }
    }
}
