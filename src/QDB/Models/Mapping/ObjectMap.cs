using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class ObjectMap : EntityTypeConfiguration<QDBObject>
    {
        public ObjectMap()
        {
            // Primary Key
            this.HasKey(t => t.ObjID);

            // Properties
            this.Property(t => t.Name)
                .IsRequired()
                .HasMaxLength(128);

            this.Property(t => t.String1)
                .HasMaxLength(128);

            this.Property(t => t.String2)
                .HasMaxLength(128);

            this.Property(t => t.String3)
                .HasMaxLength(128);

            this.Property(t => t.String4)
                .HasMaxLength(128);

            this.Property(t => t.String5)
                .HasMaxLength(128);

            this.Property(t => t.String6)
                .HasMaxLength(128);

            this.Property(t => t.String7)
                .HasMaxLength(128);

            this.Property(t => t.String8)
                .HasMaxLength(128);

            // Table & Column Mappings
            this.ToTable("Object");
            this.Property(t => t.ObjID).HasColumnName("ObjID");
            this.Property(t => t.Name).HasColumnName("Name");
            this.Property(t => t.TypeID).HasColumnName("TypeID");
            this.Property(t => t.DiscoveryTime).HasColumnName("DiscoveryTime");
            this.Property(t => t.Status).HasColumnName("Status");
            this.Property(t => t.Platform).HasColumnName("Platform");
            this.Property(t => t.Proxy).HasColumnName("Proxy");
            this.Property(t => t.C1EventCount).HasColumnName("C1EventCount");
            this.Property(t => t.C2EventCount).HasColumnName("C2EventCount");
            this.Property(t => t.C3EventCount).HasColumnName("C3EventCount");
            this.Property(t => t.C4EventCount).HasColumnName("C4EventCount");
            this.Property(t => t.JobCount).HasColumnName("JobCount");
            this.Property(t => t.RootMachineObjID).HasColumnName("RootMachineObjID");
            this.Property(t => t.String1).HasColumnName("String1");
            this.Property(t => t.String2).HasColumnName("String2");
            this.Property(t => t.String3).HasColumnName("String3");
            this.Property(t => t.String4).HasColumnName("String4");
            this.Property(t => t.String5).HasColumnName("String5");
            this.Property(t => t.String6).HasColumnName("String6");
            this.Property(t => t.String7).HasColumnName("String7");
            this.Property(t => t.String8).HasColumnName("String8");
            this.Property(t => t.ModificationTime).HasColumnName("ModificationTime");
            this.Property(t => t.RootSrvObjID).HasColumnName("RootSrvObjID");
            this.Property(t => t.QDW_Flag).HasColumnName("QDW_Flag");
            this.Property(t => t.IsValid).HasColumnName("IsValid");
            this.Property(t => t.IsMachine).HasColumnName("IsMachine");

            // Relationships
            this.HasRequired(t => t.ObjectType)
                .WithMany(t => t.Objects)
                .HasForeignKey(d => d.TypeID);

        }
    }
}
