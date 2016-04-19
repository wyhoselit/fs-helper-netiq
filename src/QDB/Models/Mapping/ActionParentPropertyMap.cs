using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class ActionParentPropertyMap : EntityTypeConfiguration<ActionParentProperty>
    {
        public ActionParentPropertyMap()
        {
            // Primary Key
            this.HasKey(t => new { t.ActionID, t.VersID });

            // Properties
            this.Property(t => t.ActionID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.VersID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("ActionParentProperty");
            this.Property(t => t.ActionID).HasColumnName("ActionID");
            this.Property(t => t.VersID).HasColumnName("VersID");
            this.Property(t => t.PropID).HasColumnName("PropID");

            // Relationships
            this.HasRequired(t => t.ActionTmpl)
                .WithMany(t => t.ActionParentProperties)
                .HasForeignKey(d => d.ActionID);
            this.HasRequired(t => t.Prop)
                .WithMany(t => t.ActionParentProperties)
                .HasForeignKey(d => d.PropID);

        }
    }
}
