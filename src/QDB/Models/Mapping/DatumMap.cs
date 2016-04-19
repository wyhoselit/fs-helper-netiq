using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class DatumMap : EntityTypeConfiguration<Datum>
    {
        public DatumMap()
        {
            // Primary Key
            this.HasKey(t => new { t.DataID, t.Value, t.Time, t.ModificationTime });

            // Properties
            this.Property(t => t.DataID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.Time)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.Detailshort)
                .HasMaxLength(255);

            this.Property(t => t.ModificationTime)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.ReservedVarchar1)
                .HasMaxLength(255);

            // Table & Column Mappings
            this.ToTable("Data");
            this.Property(t => t.DataID).HasColumnName("DataID");
            this.Property(t => t.Value).HasColumnName("Value");
            this.Property(t => t.Time).HasColumnName("Time");
            this.Property(t => t.Detailshort).HasColumnName("Detailshort");
            this.Property(t => t.Detaillong).HasColumnName("Detaillong");
            this.Property(t => t.ModificationTime).HasColumnName("ModificationTime");
            this.Property(t => t.BiasedTime).HasColumnName("BiasedTime");
            this.Property(t => t.QDW_Flag).HasColumnName("QDW_Flag");
            this.Property(t => t.ReservedInteger1).HasColumnName("ReservedInteger1");
            this.Property(t => t.ReservedInteger2).HasColumnName("ReservedInteger2");
            this.Property(t => t.ReservedVarchar1).HasColumnName("ReservedVarchar1");

            // Relationships
            this.HasRequired(t => t.DataHeader)
                .WithMany(t => t.Data)
                .HasForeignKey(d => d.DataID);

        }
    }
}
