using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class CC_ParameterMap : EntityTypeConfiguration<CC_Parameter>
    {
        public CC_ParameterMap()
        {
            // Primary Key
            this.HasKey(t => t.ParamName);

            // Properties
            this.Property(t => t.ParamName)
                .IsRequired()
                .HasMaxLength(40);

            this.Property(t => t.Format)
                .HasMaxLength(10);

            this.Property(t => t.ValueStr)
                .HasMaxLength(512);

            // Table & Column Mappings
            this.ToTable("CC_Parameter");
            this.Property(t => t.ParamID).HasColumnName("ParamID");
            this.Property(t => t.ParamName).HasColumnName("ParamName");
            this.Property(t => t.Format).HasColumnName("Format");
            this.Property(t => t.ValueStr).HasColumnName("ValueStr");
            this.Property(t => t.ValueInt).HasColumnName("ValueInt");
            this.Property(t => t.ValueFloat).HasColumnName("ValueFloat");
            this.Property(t => t.ValueDatetime).HasColumnName("ValueDatetime");
        }
    }
}
