using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class ObjectPropMap : EntityTypeConfiguration<ObjectProp>
    {
        public ObjectPropMap()
        {
            // Primary Key
            this.HasKey(t => new { t.ObjID, t.Format, t.Status });

            // Properties
            this.Property(t => t.ObjID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.Name)
                .HasMaxLength(40);

            this.Property(t => t.Format)
                .IsRequired()
                .HasMaxLength(8);

            this.Property(t => t.ValueStr)
                .HasMaxLength(3000);

            this.Property(t => t.Status)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("ObjectProp");
            this.Property(t => t.ObjID).HasColumnName("ObjID");
            this.Property(t => t.Name).HasColumnName("Name");
            this.Property(t => t.Format).HasColumnName("Format");
            this.Property(t => t.ValueStr).HasColumnName("ValueStr");
            this.Property(t => t.ValueInt).HasColumnName("ValueInt");
            this.Property(t => t.ValueFloat).HasColumnName("ValueFloat");
            this.Property(t => t.ValueDatetime).HasColumnName("ValueDatetime");
            this.Property(t => t.Status).HasColumnName("Status");
            this.Property(t => t.ViewID).HasColumnName("ViewID");
            this.Property(t => t.MachineObjID).HasColumnName("MachineObjID");
        }
    }
}
