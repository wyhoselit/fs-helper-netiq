using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class MPropertyLastSyncMap : EntityTypeConfiguration<MPropertyLastSync>
    {
        public MPropertyLastSyncMap()
        {
            // Primary Key
            this.HasKey(t => t.TableName);

            // Properties
            this.Property(t => t.TableName)
                .IsRequired()
                .HasMaxLength(100);

            this.Property(t => t.LastMarkQDB)
                .IsRequired()
                .IsFixedLength()
                .HasMaxLength(8);

            // Table & Column Mappings
            this.ToTable("MPropertyLastSync");
            this.Property(t => t.TableName).HasColumnName("TableName");
            this.Property(t => t.LastMarkQDB).HasColumnName("LastMarkQDB");
            this.Property(t => t.ModTime).HasColumnName("ModTime");
        }
    }
}
