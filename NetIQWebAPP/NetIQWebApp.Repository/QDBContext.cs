using System.Data.Entity;
using System.Data.Entity.Infrastructure;
using NetIQWebAPP.Models;
using NetIQWebAPP.Repository.Mapping;

namespace NetIQWebAPP.Repository
{
    public class QDBContext : DbContext
    {
        static QDBContext()
        {
            Database.SetInitializer<QDBContext>(null);
        }

        public QDBContext()
            : base("Name=QDBContext")
        {
        }

        public DbSet<Event> Events { get; set; }

        public DbSet<EventDetail> EventDetails { get; set; }

        public DbSet<GlobalPref> GlobalPrefs { get; set; }

        public DbSet<Job> Jobs { get; set; }

        public DbSet<QDBObject> Objects { get; set; }

        public DbSet<ObjectType> ObjectTypes { get; set; }

        public DbSet<timezone> timezones { get; set; }

        public DbSet<ViewHierarchy> ViewHierarchies { get; set; }

        public DbSet<View> Views { get; set; }

        public DbSet<ViewServerObject> ViewServerObjects { get; set; }

        protected override void OnModelCreating(DbModelBuilder modelBuilder)
        {
            modelBuilder.Configurations.Add(new EventMap());
            modelBuilder.Configurations.Add(new EventDetailMap());

            modelBuilder.Configurations.Add(new GlobalPrefMap());
            modelBuilder.Configurations.Add(new JobMap());

            modelBuilder.Configurations.Add(new ObjectMap());
            modelBuilder.Configurations.Add(new ObjectTypeMap());

            modelBuilder.Configurations.Add(new timezoneMap());

            modelBuilder.Configurations.Add(new ViewHierarchyMap());
            modelBuilder.Configurations.Add(new ViewMap());
            modelBuilder.Configurations.Add(new ViewServerObjectMap());

            modelBuilder.Conventions.Remove<IncludeMetadataConvention>();
        }
    }
}