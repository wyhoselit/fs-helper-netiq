using System.Data.Entity.ModelConfiguration;
using TSMC.Models;

namespace TSMC.Repository.Mapping
{
    public class EmployeeMap : EntityTypeConfiguration<Employee>
    {
        public EmployeeMap()
        {
            // Primary Key
            this.HasKey(t => t.EMPLID);

            // Properties
            this.Property(t => t.EMPLID)
                .IsRequired()
                .HasMaxLength(33);

            this.Property(t => t.NAME)
                .IsRequired()
                .HasMaxLength(150);

            this.Property(t => t.TW_ENGLISH_NAME)
                .HasMaxLength(150);

            this.Property(t => t.TW_EMAIL_ADDRESS)
                .HasMaxLength(150);

            this.Property(t => t.DEPTID)
                .HasMaxLength(30);

            this.Property(t => t.TW_SHIFT_CODE)
                .HasMaxLength(12);

            this.Property(t => t.TW_USERNAME)
                .HasMaxLength(30);

            this.Property(t => t.PHONE)
                .HasMaxLength(72);

            this.Property(t => t.TW_EE_CATEGORY)
                .HasMaxLength(9);

            this.Property(t => t.SEX)
                .HasMaxLength(3);

            this.Property(t => t.TW_SITE_CODE)
                .HasMaxLength(12);

            this.Property(t => t.TW_WORKSTATION_CD)
                .HasMaxLength(12);

            this.Property(t => t.SUPERVISOR_ID)
                .HasMaxLength(33);

            this.Property(t => t.MANAGER_ID)
                .HasMaxLength(33);

            this.Property(t => t.DEPTNAME)
                .HasMaxLength(90);

            this.Property(t => t.DEPTNAME_ABBRV)
                .HasMaxLength(30);

            this.Property(t => t.MANAGER_LEVEL)
                .HasMaxLength(6);

            this.Property(t => t.TW_ORG_TITLE)
                .HasMaxLength(1);

            // Table & Column Mappings
            this.ToTable("Employee");
            this.Property(t => t.EMPLID).HasColumnName("EMPLID");
            this.Property(t => t.NAME).HasColumnName("NAME");
            this.Property(t => t.TW_ENGLISH_NAME).HasColumnName("TW_ENGLISH_NAME");
            this.Property(t => t.TW_EMAIL_ADDRESS).HasColumnName("TW_EMAIL_ADDRESS");
            this.Property(t => t.DEPTID).HasColumnName("DEPTID");
            this.Property(t => t.TW_SHIFT_CODE).HasColumnName("TW_SHIFT_CODE");
            this.Property(t => t.TW_USERNAME).HasColumnName("TW_USERNAME");
            this.Property(t => t.PHONE).HasColumnName("PHONE");
            this.Property(t => t.HIRE_DT).HasColumnName("HIRE_DT");
            this.Property(t => t.TW_EE_CATEGORY).HasColumnName("TW_EE_CATEGORY");
            this.Property(t => t.SEX).HasColumnName("SEX");
            this.Property(t => t.TW_SITE_CODE).HasColumnName("TW_SITE_CODE");
            this.Property(t => t.TW_WORKSTATION_CD).HasColumnName("TW_WORKSTATION_CD");
            this.Property(t => t.SUPERVISOR_ID).HasColumnName("SUPERVISOR_ID");
            this.Property(t => t.MANAGER_ID).HasColumnName("MANAGER_ID");
            this.Property(t => t.DEPTNAME).HasColumnName("DEPTNAME");
            this.Property(t => t.DEPTNAME_ABBRV).HasColumnName("DEPTNAME_ABBRV");
            this.Property(t => t.MANAGER_LEVEL).HasColumnName("MANAGER_LEVEL");
            this.Property(t => t.TW_ORG_TITLE).HasColumnName("TW_ORG_TITLE");
        }
    }
}