using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class KMap : EntityTypeConfiguration<K>
    {
        public KMap()
        {
            // Primary Key
            this.HasKey(t => t.KSID);

            // Properties
            this.Property(t => t.Name)
                .IsRequired()
                .HasMaxLength(256);

            this.Property(t => t.OriginKSName)
                .HasMaxLength(256);

            this.Property(t => t.CreateUserID)
                .IsRequired()
                .HasMaxLength(85);

            this.Property(t => t.Comment)
                .HasMaxLength(255);

            this.Property(t => t.BuildID)
                .HasMaxLength(20);

            this.Property(t => t.Description)
                .HasMaxLength(255);

            this.Property(t => t.Help)
                .HasMaxLength(255);

            this.Property(t => t.Delimiter)
                .HasMaxLength(10);

            this.Property(t => t.PathDelimiter)
                .HasMaxLength(10);

            this.Property(t => t.ReservedVarchar)
                .HasMaxLength(255);

            // Table & Column Mappings
            this.ToTable("KS");
            this.Property(t => t.KSID).HasColumnName("KSID");
            this.Property(t => t.Name).HasColumnName("Name");
            this.Property(t => t.OriginKSName).HasColumnName("OriginKSName");
            this.Property(t => t.VersID).HasColumnName("VersID");
            this.Property(t => t.LangID).HasColumnName("LangID");
            this.Property(t => t.Status).HasColumnName("Status");
            this.Property(t => t.Platform).HasColumnName("Platform");
            this.Property(t => t.CreateTime).HasColumnName("CreateTime");
            this.Property(t => t.CreateUserID).HasColumnName("CreateUserID");
            this.Property(t => t.Comment).HasColumnName("Comment");
            this.Property(t => t.ModificationTime).HasColumnName("ModificationTime");
            this.Property(t => t.SourceID).HasColumnName("SourceID");
            this.Property(t => t.BuildID).HasColumnName("BuildID");
            this.Property(t => t.VirtualKSID).HasColumnName("VirtualKSID");
            this.Property(t => t.Description).HasColumnName("Description");
            this.Property(t => t.Help).HasColumnName("Help");
            this.Property(t => t.Delimiter).HasColumnName("Delimiter");
            this.Property(t => t.PathDelimiter).HasColumnName("PathDelimiter");
            this.Property(t => t.KSDataSourceXMLPt).HasColumnName("KSDataSourceXMLPt");
            this.Property(t => t.KSParameterXMLPt).HasColumnName("KSParameterXMLPt");
            this.Property(t => t.KSScheduleXMLPt).HasColumnName("KSScheduleXMLPt");
            this.Property(t => t.KSActionXMLPt).HasColumnName("KSActionXMLPt");
            this.Property(t => t.KSAdvancedXMLPt).HasColumnName("KSAdvancedXMLPt");
            this.Property(t => t.KSObjListXMLPt).HasColumnName("KSObjListXMLPt");
            this.Property(t => t.ReservedInteger1).HasColumnName("ReservedInteger1");
            this.Property(t => t.ReservedInteger2).HasColumnName("ReservedInteger2");
            this.Property(t => t.ReservedVarchar).HasColumnName("ReservedVarchar");

            // Relationships
            this.HasMany(t => t.KS1)
                .WithMany(t => t.KS)
                .Map(m =>
                    {
                        m.ToTable("KSLib_KS");
                        m.MapLeftKey("KSLibID");
                        m.MapRightKey("KSID");
                    });

            this.HasOptional(t => t.VirtualK)
                .WithMany(t => t.KS)
                .HasForeignKey(d => d.VirtualKSID);

        }
    }
}
