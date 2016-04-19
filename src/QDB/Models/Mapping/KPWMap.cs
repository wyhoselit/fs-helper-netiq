using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class KPWMap : EntityTypeConfiguration<KPW>
    {
        public KPWMap()
        {
            // Primary Key
            this.HasKey(t => t.KPWID);

            // Properties
            this.Property(t => t.KPWID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.CreateUserID)
                .IsRequired()
                .HasMaxLength(85);

            this.Property(t => t.Label)
                .IsRequired()
                .HasMaxLength(255);

            this.Property(t => t.SubLabel)
                .IsRequired()
                .HasMaxLength(255);

            this.Property(t => t.Val1)
                .HasMaxLength(255);

            this.Property(t => t.Val2)
                .HasMaxLength(255);

            this.Property(t => t.Val3)
                .HasMaxLength(255);

            // Table & Column Mappings
            this.ToTable("KPW");
            this.Property(t => t.KPWID).HasColumnName("KPWID");
            this.Property(t => t.MachineObjID).HasColumnName("MachineObjID");
            this.Property(t => t.CreateUserID).HasColumnName("CreateUserID");
            this.Property(t => t.CreateTime).HasColumnName("CreateTime");
            this.Property(t => t.Label).HasColumnName("Label");
            this.Property(t => t.SubLabel).HasColumnName("SubLabel");
            this.Property(t => t.Val1).HasColumnName("Val1");
            this.Property(t => t.Val2).HasColumnName("Val2");
            this.Property(t => t.Val3).HasColumnName("Val3");

            // Relationships
            this.HasOptional(t => t.Object)
                .WithMany(t => t.KPWs)
                .HasForeignKey(d => d.MachineObjID);

        }
    }
}
