using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class RuleMap : EntityTypeConfiguration<Rule>
    {
        public RuleMap()
        {
            // Primary Key
            this.HasKey(t => t.RuleID);

            // Properties
            this.Property(t => t.CreateUserID)
                .IsRequired()
                .HasMaxLength(85);

            this.Property(t => t.Name)
                .IsRequired()
                .HasMaxLength(128);

            this.Property(t => t.XMLRule)
                .IsRequired();

            // Table & Column Mappings
            this.ToTable("Rules");
            this.Property(t => t.RuleID).HasColumnName("RuleID");
            this.Property(t => t.RuleGUID).HasColumnName("RuleGUID");
            this.Property(t => t.CreateUserID).HasColumnName("CreateUserID");
            this.Property(t => t.CreateTime).HasColumnName("CreateTime");
            this.Property(t => t.Name).HasColumnName("Name");
            this.Property(t => t.XMLRule).HasColumnName("XMLRule");
            this.Property(t => t.SQL).HasColumnName("SQL");
            this.Property(t => t.SQLTextPointerID).HasColumnName("SQLTextPointerID");
        }
    }
}
