using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class REMachineFactMap : EntityTypeConfiguration<REMachineFact>
    {
        public REMachineFactMap()
        {
            // Primary Key
            this.HasKey(t => new { t.idRule, t.idExpression, t.idMachine });

            // Properties
            this.Property(t => t.idExpression)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.idMachine)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("REMachineFacts");
            this.Property(t => t.idRule).HasColumnName("idRule");
            this.Property(t => t.idExpression).HasColumnName("idExpression");
            this.Property(t => t.idMachine).HasColumnName("idMachine");
        }
    }
}
