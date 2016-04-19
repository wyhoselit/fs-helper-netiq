using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class ParameterOverrideMap : EntityTypeConfiguration<ParameterOverride>
    {
        public ParameterOverrideMap()
        {
            // Primary Key
            this.HasKey(t => t.overrideid);

            // Properties
            this.Property(t => t.actionkp)
                .IsRequired()
                .HasMaxLength(256);

            this.Property(t => t.ksname)
                .HasMaxLength(256);

            this.Property(t => t.propname)
                .IsRequired()
                .HasMaxLength(40);

            this.Property(t => t.proptype)
                .IsRequired()
                .HasMaxLength(100);

            this.Property(t => t.valuestamp)
                .IsFixedLength()
                .HasMaxLength(8);

            this.Property(t => t.ksgname)
                .HasMaxLength(256);

            this.Property(t => t.rowstamp)
                .IsRequired()
                .IsFixedLength()
                .HasMaxLength(8)
                .IsRowVersion();

            // Table & Column Mappings
            this.ToTable("ParameterOverrides");
            this.Property(t => t.overrideid).HasColumnName("overrideid");
            this.Property(t => t.entityid).HasColumnName("entityid");
            this.Property(t => t.entitytype).HasColumnName("entitytype");
            this.Property(t => t.versid).HasColumnName("versid");
            this.Property(t => t.actionkp).HasColumnName("actionkp");
            this.Property(t => t.ksname).HasColumnName("ksname");
            this.Property(t => t.propname).HasColumnName("propname");
            this.Property(t => t.proptype).HasColumnName("proptype");
            this.Property(t => t.objid).HasColumnName("objid");
            this.Property(t => t.status).HasColumnName("status");
            this.Property(t => t.valuestamp).HasColumnName("valuestamp");
            this.Property(t => t.parentjobid).HasColumnName("parentjobid");
            this.Property(t => t.paramindex).HasColumnName("paramindex");
            this.Property(t => t.ksgname).HasColumnName("ksgname");
            this.Property(t => t.rowstamp).HasColumnName("rowstamp");
            this.Property(t => t.ismsaction).HasColumnName("ismsaction");
        }
    }
}
