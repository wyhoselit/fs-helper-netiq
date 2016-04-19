using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class vViewServerMap : EntityTypeConfiguration<vViewServer>
    {
        public vViewServerMap()
        {
            // Primary Key
            this.HasKey(t => new { t.ViewID, t.ServerObjID, t.ObjectName, t.TypeID });

            // Properties
            this.Property(t => t.ViewID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.ServerObjID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.ObjectName)
                .IsRequired()
                .HasMaxLength(128);

            this.Property(t => t.TypeID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.MachineName)
                .HasMaxLength(128);

            this.Property(t => t.ParentObjectName)
                .HasMaxLength(128);

            // Table & Column Mappings
            this.ToTable("vViewServer");
            this.Property(t => t.ViewID).HasColumnName("ViewID");
            this.Property(t => t.ServerObjID).HasColumnName("ServerObjID");
            this.Property(t => t.MachineObjID).HasColumnName("MachineObjID");
            this.Property(t => t.ParentObjID).HasColumnName("ParentObjID");
            this.Property(t => t.ObjectName).HasColumnName("ObjectName");
            this.Property(t => t.TypeID).HasColumnName("TypeID");
            this.Property(t => t.MachineName).HasColumnName("MachineName");
            this.Property(t => t.ParentObjectName).HasColumnName("ParentObjectName");
        }
    }
}
