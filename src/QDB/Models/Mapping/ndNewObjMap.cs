using System.ComponentModel.DataAnnotations;
using System.Data.Entity.ModelConfiguration;

namespace QDB.Models.Mapping
{
    public class ndNewObjMap : EntityTypeConfiguration<ndNewObj>
    {
        public ndNewObjMap()
        {
            // Primary Key
            this.HasKey(t => t.ndid);

            // Properties
            this.Property(t => t.name)
                .IsRequired()
                .HasMaxLength(128);

            this.Property(t => t.p_name)
                .IsRequired()
                .HasMaxLength(128);

            this.Property(t => t.str1)
                .HasMaxLength(128);

            this.Property(t => t.str2)
                .HasMaxLength(128);

            this.Property(t => t.str3)
                .HasMaxLength(128);

            this.Property(t => t.str4)
                .HasMaxLength(128);

            this.Property(t => t.str5)
                .HasMaxLength(128);

            this.Property(t => t.str6)
                .HasMaxLength(128);

            this.Property(t => t.str7)
                .HasMaxLength(128);

            this.Property(t => t.str8)
                .HasMaxLength(128);

            this.Property(t => t.typename)
                .HasMaxLength(40);

            this.Property(t => t.p_typename)
                .HasMaxLength(40);

            this.Property(t => t.objpath)
                .HasMaxLength(255);

            this.Property(t => t.objpath2)
                .HasMaxLength(255);

            // Table & Column Mappings
            this.ToTable("ndNewObj");
            this.Property(t => t.ndid).HasColumnName("ndid");
            this.Property(t => t.objid).HasColumnName("objid");
            this.Property(t => t.name).HasColumnName("name");
            this.Property(t => t.typeid).HasColumnName("typeid");
            this.Property(t => t.platform).HasColumnName("platform");
            this.Property(t => t.p_name).HasColumnName("p_name");
            this.Property(t => t.p_typeid).HasColumnName("p_typeid");
            this.Property(t => t.disctime).HasColumnName("disctime");
            this.Property(t => t.str1).HasColumnName("str1");
            this.Property(t => t.str2).HasColumnName("str2");
            this.Property(t => t.str3).HasColumnName("str3");
            this.Property(t => t.str4).HasColumnName("str4");
            this.Property(t => t.str5).HasColumnName("str5");
            this.Property(t => t.str6).HasColumnName("str6");
            this.Property(t => t.str7).HasColumnName("str7");
            this.Property(t => t.str8).HasColumnName("str8");
            this.Property(t => t.typename).HasColumnName("typename");
            this.Property(t => t.p_typename).HasColumnName("p_typename");
            this.Property(t => t.objpath).HasColumnName("objpath");
            this.Property(t => t.objpath2).HasColumnName("objpath2");
            this.Property(t => t.iconid).HasColumnName("iconid");
            this.Property(t => t.level_no).HasColumnName("level_no");
        }
    }
}
