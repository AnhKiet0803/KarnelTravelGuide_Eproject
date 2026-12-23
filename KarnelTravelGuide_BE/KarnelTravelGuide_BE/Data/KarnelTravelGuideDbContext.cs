using Microsoft.EntityFrameworkCore;
using KarnelTravelGuide_BE.Entities;
using ServiceProvider = KarnelTravelGuide_BE.Entities.ServiceProvider;

namespace KarnelTravelGuide_BE.Data
{
    public class KarnelTravelGuideDbContext : DbContext
    {
        public KarnelTravelGuideDbContext(DbContextOptions<KarnelTravelGuideDbContext> options)
            : base(options)
        {
        }

        public DbSet<User> Users => Set<User>();
        public DbSet<Location> Locations => Set<Location>();
        public DbSet<CategoryType> CategoryTypes => Set<CategoryType>();
        public DbSet<MediaGallery> MediaGalleries => Set<MediaGallery>();
        public DbSet<TouristSpot> TouristSpots => Set<TouristSpot>();
        public DbSet<ServiceProvider> ServiceProviders => Set<ServiceProvider>();
        public DbSet<ServiceItem> ServiceItems => Set<ServiceItem>();
        public DbSet<Vehicle> Vehicles => Set<Vehicle>();
        public DbSet<TransportRoute> TransportRoutes => Set<TransportRoute>();
        public DbSet<Schedule> Schedules => Set<Schedule>();
        public DbSet<TourPackage> TourPackages => Set<TourPackage>();
        public DbSet<TourItinerary> TourItineraries => Set<TourItinerary>();
        public DbSet<TourSpot> TourSpots => Set<TourSpot>();
        public DbSet<TourIncludedService> TourIncludedServices => Set<TourIncludedService>();
        public DbSet<TourDeparture> TourDepartures => Set<TourDeparture>();
        public DbSet<Promotion> Promotions => Set<Promotion>();
        public DbSet<PromotionTarget> PromotionTargets => Set<PromotionTarget>();
        public DbSet<Booking> Bookings => Set<Booking>();
        public DbSet<BookingDetail> BookingDetails => Set<BookingDetail>();
        public DbSet<Payment> Payments => Set<Payment>();
        public DbSet<Notification> Notifications => Set<Notification>();
        public DbSet<EmailLog> EmailLogs => Set<EmailLog>();
        public DbSet<Feedback> Feedbacks => Set<Feedback>();
        public DbSet<Contact> Contacts => Set<Contact>();
        public DbSet<SystemLog> SystemLogs => Set<SystemLog>();
        public DbSet<TourEffectivePrice> TourEffectivePrices => Set<TourEffectivePrice>();
        public DbSet<UserExperienceView> UserExperienceViews => Set<UserExperienceView>();

        protected override void OnModelCreating(ModelBuilder modelBuilder)
        {
            base.OnModelCreating(modelBuilder);

            // 1. Users
            modelBuilder.Entity<User>(entity =>
            {
                entity.HasIndex(u => u.Username).IsUnique();
                entity.HasIndex(u => u.Email).IsUnique();
            });

            // 2. TransportRoutes
            modelBuilder.Entity<TransportRoute>(entity =>
            {
                entity.HasOne(r => r.DepartureLocation)
                    .WithMany()
                    .HasForeignKey(r => r.DepartureLocationId)
                    .OnDelete(DeleteBehavior.Restrict);

                entity.HasOne(r => r.DestinationLocation)
                    .WithMany()
                    .HasForeignKey(r => r.DestinationLocationId)
                    .OnDelete(DeleteBehavior.Restrict);
            });

            // 3. TourPackages
            modelBuilder.Entity<TourPackage>(entity =>
            {
                entity.HasIndex(t => t.TourCode).IsUnique();

                entity.HasOne(t => t.DepartureLocation)
                    .WithMany()
                    .HasForeignKey(t => t.DepartureLocationId)
                    .OnDelete(DeleteBehavior.Restrict);

                entity.HasOne(t => t.DestinationLocation)
                    .WithMany()
                    .HasForeignKey(t => t.DestinationLocationId)
                    .OnDelete(DeleteBehavior.Restrict);
            });

            // 4. Bookings
            modelBuilder.Entity<Booking>(entity =>
            {
                entity.HasIndex(b => b.BookingCode).IsUnique();
                entity.HasIndex(b => new { b.BookingStatus, b.PaymentStatus, b.HoldExpiresAt })
                    .HasDatabaseName("IX_Bookings_HoldExpires");
                entity.HasIndex(b => new { b.BookingStatus, b.PaymentStatus, b.ServiceStartDate, b.ReminderSent })
                    .HasDatabaseName("IX_Bookings_Reminder");

                entity.HasOne(b => b.User)
                    .WithMany(u => u.Bookings)
                    .HasForeignKey(b => b.UserId)
                    .OnDelete(DeleteBehavior.SetNull);

                entity.HasOne(b => b.Promotion)
                    .WithMany(p => p.Bookings)
                    .HasForeignKey(b => b.PromotionId)
                    .OnDelete(DeleteBehavior.SetNull);
            });

            // 5. BookingDetails
            modelBuilder.Entity<BookingDetail>(entity =>
            {
                entity.HasOne(bd => bd.Booking)
                    .WithMany(b => b.BookingDetails)
                    .HasForeignKey(bd => bd.BookingId)
                    .OnDelete(DeleteBehavior.Cascade);

                entity.HasOne(bd => bd.Departure)
                    .WithMany(d => d.BookingDetails)
                    .HasForeignKey(bd => bd.DepartureId)
                    .OnDelete(DeleteBehavior.Restrict);

                entity.HasOne(bd => bd.Schedule)
                    .WithMany(s => s.BookingDetails)
                    .HasForeignKey(bd => bd.ScheduleId)
                    .OnDelete(DeleteBehavior.Restrict);

                entity.HasOne(bd => bd.ServiceItem)
                    .WithMany()
                    .HasForeignKey(bd => bd.ServiceItemId)
                    .OnDelete(DeleteBehavior.Restrict);
            });

            // 6. Payments
            modelBuilder.Entity<Payment>(entity =>
            {
                entity.HasOne(p => p.Booking)
                    .WithMany(b => b.Payments)
                    .HasForeignKey(p => p.BookingId)
                    .OnDelete(DeleteBehavior.Cascade);
            });

            // 7. MediaGalleries
            modelBuilder.Entity<MediaGallery>(entity =>
            {
                entity.HasIndex(m => new { m.EntityType, m.EntityId })
                    .HasDatabaseName("IX_MediaGalleries_Entity");
            });

            // 8. EmailLogs
            modelBuilder.Entity<EmailLog>(entity =>
            {
                entity.HasIndex(e => new { e.SendStatus, e.CreatedAt })
                    .HasDatabaseName("IX_EmailLogs_Pending");

                entity.HasOne(e => e.Booking)
                    .WithMany(b => b.EmailLogs)
                    .HasForeignKey(e => e.BookingId)
                    .OnDelete(DeleteBehavior.SetNull);

                entity.HasOne(e => e.User)
                    .WithMany()
                    .HasForeignKey(e => e.UserId)
                    .OnDelete(DeleteBehavior.SetNull);
            });

            // 9. TouristSpots
            modelBuilder.Entity<TouristSpot>(entity =>
            {
                entity.HasOne(ts => ts.Location)
                    .WithMany(l => l.TouristSpots)
                    .HasForeignKey(ts => ts.LocationId)
                    .OnDelete(DeleteBehavior.Restrict);

                entity.HasOne(ts => ts.Category)
                    .WithMany(c => c.TouristSpots)
                    .HasForeignKey(ts => ts.CategoryId)
                    .OnDelete(DeleteBehavior.Restrict);
            });

            // 10. ServiceProviders & ServiceItems
            modelBuilder.Entity<ServiceProvider>(entity =>
            {
                entity.HasOne(sp => sp.Location)
                    .WithMany(l => l.ServiceProviders)
                    .HasForeignKey(sp => sp.LocationId)
                    .OnDelete(DeleteBehavior.Restrict);
            });

            modelBuilder.Entity<ServiceItem>(entity =>
            {
                entity.HasOne(si => si.Provider)
                    .WithMany(sp => sp.ServiceItems)
                    .HasForeignKey(si => si.ProviderId)
                    .OnDelete(DeleteBehavior.Cascade);
            });

            // 11. Tour Cascades
            modelBuilder.Entity<TourItinerary>()
                .HasOne(ti => ti.Tour)
                .WithMany(t => t.Itineraries)
                .HasForeignKey(ti => ti.TourId)
                .OnDelete(DeleteBehavior.Cascade);

            modelBuilder.Entity<TourSpot>()
                .HasOne(ts => ts.Tour)
                .WithMany(t => t.TourSpots)
                .HasForeignKey(ts => ts.TourId)
                .OnDelete(DeleteBehavior.Cascade);

            modelBuilder.Entity<TourIncludedService>()
                .HasOne(tis => tis.Tour)
                .WithMany(t => t.IncludedServicesList)
                .HasForeignKey(tis => tis.TourId)
                .OnDelete(DeleteBehavior.Cascade);

            modelBuilder.Entity<TourDeparture>()
                .HasOne(td => td.Tour)
                .WithMany(t => t.Departures)
                .HasForeignKey(td => td.TourId)
                .OnDelete(DeleteBehavior.Cascade);

            // 12. Promotion Targets
            modelBuilder.Entity<PromotionTarget>()
                .HasOne(pt => pt.Promotion)
                .WithMany(p => p.Targets)
                .HasForeignKey(pt => pt.PromotionId)
                .OnDelete(DeleteBehavior.Cascade);

            // 13. Notifications
            modelBuilder.Entity<Notification>()
                .HasOne(n => n.User)
                .WithMany(u => u.Notifications)
                .HasForeignKey(n => n.UserId)
                .OnDelete(DeleteBehavior.Cascade);

            // 14. Feedbacks & SystemLogs
            modelBuilder.Entity<Feedback>()
                .HasOne(f => f.User)
                .WithMany(u => u.Feedbacks)
                .HasForeignKey(f => f.UserId)
                .OnDelete(DeleteBehavior.SetNull);

            modelBuilder.Entity<SystemLog>()
                .HasOne(sl => sl.User)
                .WithMany()
                .HasForeignKey(sl => sl.UserId)
                .OnDelete(DeleteBehavior.SetNull);

            // 15. View
            modelBuilder.Entity<TourEffectivePrice>(entity =>
            {
                entity.ToView("vw_TourEffectivePrices");
            });

            // 16. UserExperienceViews (AI Recommendation Tracking)
            modelBuilder.Entity<UserExperienceView>(entity =>
            {
                entity.HasIndex(v => new { v.UserId, v.ViewedAt })
                    .HasDatabaseName("IX_UserExperienceViews_User_ViewedAt");
            });

            // Match init.sql: every created_at column defaults to GETDATE(), so raw SQL inserts
            // (e.g. KarnelTravelGuide_SeedData.sql) also work on a database made by EnsureCreated().
            foreach (var entityType in modelBuilder.Model.GetEntityTypes())
            {
                if (entityType.GetViewName() != null || entityType.GetTableName() == null) continue;
                var createdAt = entityType.FindProperty("CreatedAt");
                if (createdAt != null && (createdAt.ClrType == typeof(DateTime) || createdAt.ClrType == typeof(DateTime?)))
                {
                    createdAt.SetDefaultValueSql("GETDATE()");
                }
            }
        }
    }
}
