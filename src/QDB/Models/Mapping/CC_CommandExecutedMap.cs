using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class CC_CommandExecutedMap : EntityTypeConfiguration<CC_CommandExecuted>
    {
        public CC_CommandExecutedMap()
        {
            // Primary Key
            this.HasKey(t => t.CommandID);

            // Properties
            this.Property(t => t.ReservedChar1)
                .HasMaxLength(255);

            // Table & Column Mappings
            this.ToTable("CC_CommandExecuted");
            this.Property(t => t.CommandID).HasColumnName("CommandID");
            this.Property(t => t.ModificationTime).HasColumnName("ModificationTime");
            this.Property(t => t.ReservedChar1).HasColumnName("ReservedChar1");
            this.Property(t => t.ReservedInteger1).HasColumnName("ReservedInteger1");
        }
    }
}
