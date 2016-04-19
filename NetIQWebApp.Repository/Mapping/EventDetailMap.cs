using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;
using NetIQWebAPP.Models;
using System.ComponentModel.DataAnnotations.Schema;

namespace NetIQWebAPP.Repository.Mapping
{
    public class EventDetailMap : EntityTypeConfiguration<EventDetail>
    {
        public EventDetailMap()
        {
            // Primary Key
            this.HasKey(t => t.EventID);

            // Properties
            this.Property(t => t.EventID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.TypeObjName)
                .HasMaxLength(169);

            this.Property(t => t.Comment)
                .HasMaxLength(255);

            this.Property(t => t.AgentMsgshort)
                .HasMaxLength(255);

            this.Property(t => t.AckUserID)
                .HasMaxLength(85);

            this.Property(t => t.ActionIdxString)
                .HasMaxLength(255);

            this.Property(t => t.ReservedVarchar1)
                .HasMaxLength(255);

            // Table & Column Mappings
            this.ToTable("EventDetail");
            this.Property(t => t.EventID).HasColumnName("EventID");
            this.Property(t => t.DropKPObjID).HasColumnName("DropKPObjID");
            this.Property(t => t.FirstOccurTime).HasColumnName("FirstOccurTime");
            this.Property(t => t.UserStatusID).HasColumnName("UserStatusID");
            this.Property(t => t.TypeObjName).HasColumnName("TypeObjName");
            this.Property(t => t.Comment).HasColumnName("Comment");
            this.Property(t => t.AgentMsgshort).HasColumnName("AgentMsgshort");
            this.Property(t => t.AgentMsglong).HasColumnName("AgentMsglong");
            this.Property(t => t.AckTime).HasColumnName("AckTime");
            this.Property(t => t.AckUserID).HasColumnName("AckUserID");
            this.Property(t => t.AJobID).HasColumnName("AJobID");
            this.Property(t => t.ActionIdxString).HasColumnName("ActionIdxString");
            this.Property(t => t.ReservedInteger1).HasColumnName("ReservedInteger1");
            this.Property(t => t.ReservedInteger2).HasColumnName("ReservedInteger2");
            this.Property(t => t.ReservedVarchar1).HasColumnName("ReservedVarchar1");

            // Relationships
            this.HasRequired(t => t.Event)
                .WithOptional(t => t.EventDetail);
        }
    }
}