using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;
using TSMC.Models;
using System.ComponentModel.DataAnnotations.Schema;

namespace TSMC.Repository.Mapping
{
    public class MaillogMap : EntityTypeConfiguration<Maillog>
    {
        public MaillogMap()
        {
            // Primary Key
            this.HasKey(t => t.ID);

            // Properties
            this.Property(t => t.ID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.Subject)
                .HasMaxLength(255);

            // Table & Column Mappings
            this.ToTable("Maillog");
            this.Property(t => t.ID).HasColumnName("ID");
            this.Property(t => t.MailTos).HasColumnName("MailTos");
            this.Property(t => t.Subject).HasColumnName("Subject");
            this.Property(t => t.Body).HasColumnName("Body");
            this.Property(t => t.Message).HasColumnName("Message");
            this.Property(t => t.MailTime).HasColumnName("MailTime");
        }
    }
}