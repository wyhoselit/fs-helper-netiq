using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class C__KSMap : EntityTypeConfiguration<C__KS>
    {
        public C__KSMap()
        {
            // Primary Key
            this.HasKey(t => new { t.KSID, t.Name, t.Status, t.Platform, t.CreateTime, t.CreateUserID, t.ModificationTime });

            // Properties
            this.Property(t => t.KSID)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.Name)
                .IsRequired()
                .HasMaxLength(256);

            this.Property(t => t.OriginKSName)
                .HasMaxLength(256);

            this.Property(t => t.Status)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.Platform)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.CreateTime)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

            this.Property(t => t.CreateUserID)
                .IsRequired()
                .HasMaxLength(85);

            this.Property(t => t.Comment)
                .HasMaxLength(255);

            this.Property(t => t.ModificationTime)
                .HasDatabaseGeneratedOption(DatabaseGeneratedOption.None);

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
            this.ToTable("__KS");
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
        }
    }
}
