using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class DataLogonMap : EntityTypeConfiguration<DataLogon>
    {
        public DataLogonMap()
        {
            // Primary Key
            this.HasKey(t => new { t.MachineName, t.DataID });

            // Properties
            this.Property(t => t.MachineName)
                .IsRequired()
                .HasMaxLength(128);

            this.Property(t => t.DataID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("DataLogon");
            this.Property(t => t.MachineName).HasColumnName("MachineName");
            this.Property(t => t.EndPoint).HasColumnName("EndPoint");
            this.Property(t => t.DataID).HasColumnName("DataID");

            // Relationships
            this.HasRequired(t => t.DataHeader)
                .WithMany(t => t.DataLogons)
                .HasForeignKey(d => d.DataID);

        }
    }
}
