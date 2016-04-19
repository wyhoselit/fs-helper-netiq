using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class CC_FetchTrace_EventMap : EntityTypeConfiguration<CC_FetchTrace_Event>
    {
        public CC_FetchTrace_EventMap()
        {
            // Primary Key
            this.HasKey(t => t.Time);

            // Properties
            this.Property(t => t.SP_Name)
                .IsRequired()
                .HasMaxLength(256);

            this.Property(t => t.Status)
                .IsRequired()
                .IsFixedLength()
                .HasMaxLength(1);

            // Table & Column Mappings
            this.ToTable("CC_FetchTrace_Event");
            this.Property(t => t.Time).HasColumnName("Time");
            this.Property(t => t.SP_Name).HasColumnName("SP_Name");
            this.Property(t => t.Spot).HasColumnName("Spot");
            this.Property(t => t.Status).HasColumnName("Status");
            this.Property(t => t.LocalMGID).HasColumnName("LocalMGID");
            this.Property(t => t.MGServerRepopulationNeeded).HasColumnName("MGServerRepopulationNeeded");
            this.Property(t => t.LastRetrievalTime_Event).HasColumnName("LastRetrievalTime_Event");
            this.Property(t => t.FullRetrievalRequired_Event).HasColumnName("FullRetrievalRequired_Event");
            this.Property(t => t.MyLastVSGModRefreshTime_Event).HasColumnName("MyLastVSGModRefreshTime_Event");
            this.Property(t => t.MAX_ModificationTime_Event).HasColumnName("MAX_ModificationTime_Event");
            this.Property(t => t.Additiontime_Server).HasColumnName("Additiontime_Server");
            this.Property(t => t.Retrievalmode).HasColumnName("Retrievalmode");
        }
    }
}
