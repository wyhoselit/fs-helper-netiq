using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class PropMap : EntityTypeConfiguration<Prop>
    {
        public PropMap()
        {
            // Primary Key
            this.HasKey(t => t.PropID);

            // Properties
            this.Property(t => t.ReservedVarchar)
                .HasMaxLength(255);

            // Table & Column Mappings
            this.ToTable("Props");
            this.Property(t => t.PropID).HasColumnName("PropID");
            this.Property(t => t.DataSourceXMLPt).HasColumnName("DataSourceXMLPt");
            this.Property(t => t.ParameterXMLPt).HasColumnName("ParameterXMLPt");
            this.Property(t => t.ScheduleXMLPt).HasColumnName("ScheduleXMLPt");
            this.Property(t => t.AdvanceXMLPt).HasColumnName("AdvanceXMLPt");
            this.Property(t => t.ActionDefXMLPt).HasColumnName("ActionDefXMLPt");
            this.Property(t => t.PrivateObjListXMLPt).HasColumnName("PrivateObjListXMLPt");
            this.Property(t => t.ReservedInteger1).HasColumnName("ReservedInteger1");
            this.Property(t => t.ReservedInteger2).HasColumnName("ReservedInteger2");
            this.Property(t => t.ReservedVarchar).HasColumnName("ReservedVarchar");
        }
    }
}
