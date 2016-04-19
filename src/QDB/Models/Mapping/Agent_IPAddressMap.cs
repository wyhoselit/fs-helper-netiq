using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class Agent_IPAddressMap : EntityTypeConfiguration<Agent_IPAddress>
    {
        public Agent_IPAddressMap()
        {
            // Primary Key
            this.HasKey(t => t.Agent_IP);

            // Properties
            this.Property(t => t.Agent_IP)
                .IsRequired()
                .HasMaxLength(15);

            // Table & Column Mappings
            this.ToTable("Agent_IPAddress");
            this.Property(t => t.Agent_Id).HasColumnName("Agent_Id");
            this.Property(t => t.Agent_IP).HasColumnName("Agent_IP");
        }
    }
}
