using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class QueryMap : EntityTypeConfiguration<Query>
    {
        public QueryMap()
        {
            // Primary Key
            this.HasKey(t => new { t.ViewID, t.ParentGrpObjID, t.GrpObjID, t.RuleID, t.PrecedenceID });

            // Properties
            this.Property(t => t.ViewID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.CreateUserID)
                .IsRequired()
                .HasMaxLength(85);

            this.Property(t => t.ParentGrpObjID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.GrpObjID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.RuleID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.PrecedenceID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("Query");
            this.Property(t => t.ViewID).HasColumnName("ViewID");
            this.Property(t => t.CreateUserID).HasColumnName("CreateUserID");
            this.Property(t => t.CreateTime).HasColumnName("CreateTime");
            this.Property(t => t.ParentGrpObjID).HasColumnName("ParentGrpObjID");
            this.Property(t => t.GrpObjID).HasColumnName("GrpObjID");
            this.Property(t => t.RuleID).HasColumnName("RuleID");
            this.Property(t => t.PrecedenceID).HasColumnName("PrecedenceID");

            // Relationships
            this.HasRequired(t => t.Rule)
                .WithMany(t => t.Queries)
                .HasForeignKey(d => d.RuleID);
            this.HasRequired(t => t.View)
                .WithMany(t => t.Queries)
                .HasForeignKey(d => d.ViewID);

        }
    }
}
