using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class tmp_rootmachMap : EntityTypeConfiguration<tmp_rootmach>
    {
        public tmp_rootmachMap()
        {
            // Primary Key
            this.HasKey(t => new { t.ViewID, t.RootMachineObjID, t.Retry, t.Status });

            // Properties
            this.Property(t => t.ViewID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.RootMachineObjID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.Retry)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.Status)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("tmp_rootmach");
            this.Property(t => t.ViewID).HasColumnName("ViewID");
            this.Property(t => t.RootMachineObjID).HasColumnName("RootMachineObjID");
            this.Property(t => t.Retry).HasColumnName("Retry");
            this.Property(t => t.Status).HasColumnName("Status");
        }
    }
}
