using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class QDW_ObjectMap : EntityTypeConfiguration<QDW_Object>
    {
        public QDW_ObjectMap()
        {
            // Primary Key
            this.HasKey(t => new { t.NQObjID, t.Name, t.TypeID, t.DiscoveryTime, t.Status, t.ModificationTime });

            // Properties
            this.Property(t => t.NQObjID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.Name)
                .IsRequired()
                .HasMaxLength(128);

            this.Property(t => t.TypeID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.TypeName)
                .HasMaxLength(40);

            this.Property(t => t.ParentTypeName)
                .HasMaxLength(40);

            this.Property(t => t.DiscoveryTime)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.Status)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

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

            this.Property(t => t.RootMachineName)
                .HasMaxLength(128);

            this.Property(t => t.ModificationTime)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.RootSrvName)
                .HasMaxLength(128);

            this.Property(t => t.ApplicationLevel)
                .HasMaxLength(128);

            this.Property(t => t.LeafLevel)
                .HasMaxLength(128);

            // Table & Column Mappings
            this.ToTable("QDW_Object");
            this.Property(t => t.NQObjID).HasColumnName("NQObjID");
            this.Property(t => t.Name).HasColumnName("Name");
            this.Property(t => t.TypeID).HasColumnName("TypeID");
            this.Property(t => t.TypeName).HasColumnName("TypeName");
            this.Property(t => t.ParentTypeName).HasColumnName("ParentTypeName");
            this.Property(t => t.DiscoveryTime).HasColumnName("DiscoveryTime");
            this.Property(t => t.Status).HasColumnName("Status");
            this.Property(t => t.String1).HasColumnName("String1");
            this.Property(t => t.String2).HasColumnName("String2");
            this.Property(t => t.String3).HasColumnName("String3");
            this.Property(t => t.String4).HasColumnName("String4");
            this.Property(t => t.String5).HasColumnName("String5");
            this.Property(t => t.String6).HasColumnName("String6");
            this.Property(t => t.String7).HasColumnName("String7");
            this.Property(t => t.String8).HasColumnName("String8");
            this.Property(t => t.RootMachineObjID).HasColumnName("RootMachineObjID");
            this.Property(t => t.RootMachineName).HasColumnName("RootMachineName");
            this.Property(t => t.ModificationTime).HasColumnName("ModificationTime");
            this.Property(t => t.RootSrvObjID).HasColumnName("RootSrvObjID");
            this.Property(t => t.RootSrvName).HasColumnName("RootSrvName");
            this.Property(t => t.ApplicationLevel).HasColumnName("ApplicationLevel");
            this.Property(t => t.LeafLevel).HasColumnName("LeafLevel");
        }
    }
}
