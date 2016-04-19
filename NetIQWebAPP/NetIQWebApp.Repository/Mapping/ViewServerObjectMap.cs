using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;
using NetIQWebAPP.Models;
using System.ComponentModel.DataAnnotations.Schema;

namespace NetIQWebAPP.Repository.Mapping
{
    public class ViewServerObjectMap : EntityTypeConfiguration<ViewServerObject>
    {
        public ViewServerObjectMap()
        {
            // Primary Key
            this.HasKey(t => new { t.ViewID, t.SrvObjID });

            // Properties
            this.Property(t => t.ViewID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.SrvObjID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("ViewServerObject");
            this.Property(t => t.ViewID).HasColumnName("ViewID");
            this.Property(t => t.SrvObjID).HasColumnName("SrvObjID");
            this.Property(t => t.MachObjID).HasColumnName("MachObjID");
            this.Property(t => t.IconID).HasColumnName("IconID");
            this.Property(t => t.ModificationTime).HasColumnName("ModificationTime");
            this.Property(t => t.Status).HasColumnName("Status");
            this.Property(t => t.QDW_Flag).HasColumnName("QDW_Flag");

            //// Relationships
            this.HasRequired(t => t.Object)
                .WithMany(t => t.ViewServerObjects)
                .HasForeignKey(d => d.SrvObjID);
            this.HasRequired(t => t.View)
                .WithMany(t => t.ViewServerObjects)
                .HasForeignKey(d => d.ViewID);
        }
    }
}