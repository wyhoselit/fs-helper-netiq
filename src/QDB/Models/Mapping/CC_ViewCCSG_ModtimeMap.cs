using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class CC_ViewCCSG_ModtimeMap : EntityTypeConfiguration<CC_ViewCCSG_Modtime>
    {
        public CC_ViewCCSG_ModtimeMap()
        {
            // Primary Key
            this.HasKey(t => new { t.VSGID, t.Type });

            // Properties
            this.Property(t => t.VSGID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.Type)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("CC_ViewCCSG_Modtime");
            this.Property(t => t.VSGID).HasColumnName("VSGID");
            this.Property(t => t.Type).HasColumnName("Type");
            this.Property(t => t.ModificationTime_Server).HasColumnName("ModificationTime_Server");
            this.Property(t => t.ModificationTime_Event).HasColumnName("ModificationTime_Event");
            this.Property(t => t.ModificationTime_Job).HasColumnName("ModificationTime_Job");
            this.Property(t => t.ReservedInteger1).HasColumnName("ReservedInteger1");
        }
    }
}
