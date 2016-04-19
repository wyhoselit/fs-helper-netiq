using System.Data.Entity.ModelConfiguration;
using TSMC.Models;

namespace TSMC.Repository.Mapping
{
    public class DepartmentMap : EntityTypeConfiguration<Department>
    {
        public DepartmentMap()
        {
            // Primary Key
            this.HasKey(t => t.DEPTID);

            // Properties
            this.Property(t => t.DEPTID)
                .IsRequired()
                .HasMaxLength(30);

            this.Property(t => t.DESCR)
                .HasMaxLength(180);

            this.Property(t => t.TW_CHINESE_DESCR)
                .HasMaxLength(180);

            this.Property(t => t.DESCRSHORT)
                .HasMaxLength(30);

            this.Property(t => t.MANAGER_ID)
                .HasMaxLength(33);

            this.Property(t => t.TW_SITE_CODE)
                .HasMaxLength(12);

            this.Property(t => t.DEPT_LEVEL)
                .HasMaxLength(30);

            this.Property(t => t.REPORT_TO)
                .HasMaxLength(60);

            this.Property(t => t.TW_COST_CENTRE_CD)
                .HasMaxLength(30);

            this.Property(t => t.LOCATION)
                .HasMaxLength(30);

            // Table & Column Mappings
            this.ToTable("Department");
            this.Property(t => t.DEPTID).HasColumnName("DEPTID");
            this.Property(t => t.DESCR).HasColumnName("DESCR");
            this.Property(t => t.TW_CHINESE_DESCR).HasColumnName("TW_CHINESE_DESCR");
            this.Property(t => t.DESCRSHORT).HasColumnName("DESCRSHORT");
            this.Property(t => t.MANAGER_ID).HasColumnName("MANAGER_ID");
            this.Property(t => t.TW_SITE_CODE).HasColumnName("TW_SITE_CODE");
            this.Property(t => t.DEPT_LEVEL).HasColumnName("DEPT_LEVEL");
            this.Property(t => t.REPORT_TO).HasColumnName("REPORT_TO");
            this.Property(t => t.TW_COST_CENTRE_CD).HasColumnName("TW_COST_CENTRE_CD");
            this.Property(t => t.LOCATION).HasColumnName("LOCATION");
        }
    }
}