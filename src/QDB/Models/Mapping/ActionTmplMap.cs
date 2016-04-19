using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class ActionTmplMap : EntityTypeConfiguration<ActionTmpl>
    {
        public ActionTmplMap()
        {
            // Primary Key
            this.HasKey(t => t.ActionID);

            // Properties
            this.Property(t => t.ActionName)
                .IsRequired()
                .HasMaxLength(256);

            // Table & Column Mappings
            this.ToTable("ActionTmpl");
            this.Property(t => t.ActionID).HasColumnName("ActionID");
            this.Property(t => t.ParentActionID).HasColumnName("ParentActionID");
            this.Property(t => t.ActionName).HasColumnName("ActionName");
            this.Property(t => t.OwnerJobID).HasColumnName("OwnerJobID");
            this.Property(t => t.ActionIdx).HasColumnName("ActionIdx");
            this.Property(t => t.VirtualJobID).HasColumnName("VirtualJobID");
            this.Property(t => t.ChildInvokeCount).HasColumnName("ChildInvokeCount");
            this.Property(t => t.BiasedTime).HasColumnName("BiasedTime");
            this.Property(t => t.ActionDefXMLPt).HasColumnName("ActionDefXMLPt");
            this.Property(t => t.LastSubmitTime).HasColumnName("LastSubmitTime");
            this.Property(t => t.LastCompletionTime).HasColumnName("LastCompletionTime");
            this.Property(t => t.ModificationTime).HasColumnName("ModificationTime");
            this.Property(t => t.PropID).HasColumnName("PropID");
            this.Property(t => t.QDW_Flag).HasColumnName("QDW_Flag");

            // Relationships
            this.HasRequired(t => t.Job)
                .WithMany(t => t.ActionTmpls)
                .HasForeignKey(d => d.OwnerJobID);
            this.HasOptional(t => t.Prop)
                .WithMany(t => t.ActionTmpls)
                .HasForeignKey(d => d.PropID);

        }
    }
}
