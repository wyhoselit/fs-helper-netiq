using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class CC_ViewWithServerMembershipChangeMap : EntityTypeConfiguration<CC_ViewWithServerMembershipChange>
    {
        public CC_ViewWithServerMembershipChangeMap()
        {
            // Primary Key
            this.HasKey(t => t.ViewID);

            // Properties
            this.Property(t => t.ViewID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            // Table & Column Mappings
            this.ToTable("CC_ViewWithServerMembershipChange");
            this.Property(t => t.ViewID).HasColumnName("ViewID");

            // Relationships
            this.HasRequired(t => t.View)
                .WithOptional(t => t.CC_ViewWithServerMembershipChange);

        }
    }
}
