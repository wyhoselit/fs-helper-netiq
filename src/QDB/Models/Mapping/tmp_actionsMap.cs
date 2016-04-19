using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class tmp_actionsMap : EntityTypeConfiguration<tmp_actions>
    {
        public tmp_actionsMap()
        {
            // Primary Key
            this.HasKey(t => new { t.actionidx, t.status, t.actiontext });

            // Properties
            this.Property(t => t.actionidx)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.actionksname)
                .HasMaxLength(256);

            this.Property(t => t.status)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.actiontext)
                .IsRequired()
                .HasMaxLength(5000);

            // Table & Column Mappings
            this.ToTable("tmp_actions");
            this.Property(t => t.actionidx).HasColumnName("actionidx");
            this.Property(t => t.actionksname).HasColumnName("actionksname");
            this.Property(t => t.status).HasColumnName("status");
            this.Property(t => t.actiontext).HasColumnName("actiontext");
            this.Property(t => t.startindex).HasColumnName("startindex");
            this.Property(t => t.endindex).HasColumnName("endindex");
        }
    }
}
