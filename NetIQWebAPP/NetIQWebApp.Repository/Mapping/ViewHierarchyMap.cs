using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;
using NetIQWebAPP.Models;
using System.ComponentModel.DataAnnotations.Schema;

namespace NetIQWebAPP.Repository.Mapping
{
    public class ViewHierarchyMap : EntityTypeConfiguration<ViewHierarchy>
    {
        public ViewHierarchyMap()
        {
            // Primary Key
            this.HasKey(t => new { t.ViewID, t.ObjID });

            // Properties
            this.Property(t => t.ViewID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.ObjID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("ViewHierarchy");
            this.Property(t => t.ViewID).HasColumnName("ViewID");
            this.Property(t => t.ObjID).HasColumnName("ObjID");
            this.Property(t => t.ParentObjID).HasColumnName("ParentObjID");
            this.Property(t => t.IconID).HasColumnName("IconID");
            this.Property(t => t.ModificationTime).HasColumnName("ModificationTime");
            this.Property(t => t.Status).HasColumnName("Status");
            this.Property(t => t.QDW_Flag).HasColumnName("QDW_Flag");

            // Relationships
            this.HasRequired(t => t.Object)
                .WithMany(t => t.ViewHierarchies)
                .HasForeignKey(d => d.ObjID);
            this.HasRequired(t => t.View)
                .WithMany(t => t.ViewHierarchies)
                .HasForeignKey(d => d.ViewID);
        }
    }
}