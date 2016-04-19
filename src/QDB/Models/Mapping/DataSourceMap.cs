using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class DataSourceMap : EntityTypeConfiguration<DataSource>
    {
        public DataSourceMap()
        {
            // Primary Key
            this.HasKey(t => new { t.idDataSource, t.DataSourceName, t.ServerName, t.DatabaseName });

            // Properties
            this.Property(t => t.idDataSource)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.Identity);

            this.Property(t => t.DataSourceName)
                .IsRequired()
                .HasMaxLength(255);

            this.Property(t => t.ServerName)
                .IsRequired()
                .HasMaxLength(255);

            this.Property(t => t.DatabaseName)
                .IsRequired()
                .HasMaxLength(255);

            this.Property(t => t.SubDatabaseName)
                .HasMaxLength(255);

            this.Property(t => t.UserName)
                .HasMaxLength(255);

            this.Property(t => t.Passwd)
                .HasMaxLength(255);

            // Table & Column Mappings
            this.ToTable("DataSource");
            this.Property(t => t.idDataSource).HasColumnName("idDataSource");
            this.Property(t => t.DataSourceName).HasColumnName("DataSourceName");
            this.Property(t => t.ServerName).HasColumnName("ServerName");
            this.Property(t => t.DatabaseName).HasColumnName("DatabaseName");
            this.Property(t => t.SubDatabaseName).HasColumnName("SubDatabaseName");
            this.Property(t => t.Type).HasColumnName("Type");
            this.Property(t => t.UserName).HasColumnName("UserName");
            this.Property(t => t.Passwd).HasColumnName("Passwd");
        }
    }
}
