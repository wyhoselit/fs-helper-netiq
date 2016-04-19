using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class machineinfoMap : EntityTypeConfiguration<machineinfo>
    {
        public machineinfoMap()
        {
            // Primary Key
            this.HasKey(t => t.objid);

            // Properties
            this.Property(t => t.objid)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("machineinfo");
            this.Property(t => t.objid).HasColumnName("objid");
            this.Property(t => t.msobjid).HasColumnName("msobjid");
            this.Property(t => t.daylight).HasColumnName("daylight");
            this.Property(t => t.status).HasColumnName("status");
            this.Property(t => t.modificationtime).HasColumnName("modificationtime");
            this.Property(t => t.ms2objid).HasColumnName("ms2objid");

            // Relationships
            this.HasRequired(t => t.Object)
                .WithOptional(t => t.machineinfo);

        }
    }
}
