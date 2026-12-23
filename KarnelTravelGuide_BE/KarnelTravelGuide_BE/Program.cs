using System.Text;
using Microsoft.AspNetCore.Authentication.JwtBearer;
using Microsoft.AspNetCore.Identity;
using Microsoft.EntityFrameworkCore;
using Microsoft.IdentityModel.Tokens;
using Microsoft.OpenApi;
using KarnelTravelGuide_BE.AI;
using KarnelTravelGuide_BE.Assistant;
using KarnelTravelGuide_BE.Data;
using KarnelTravelGuide_BE.Entities;
using KarnelTravelGuide_BE.Mappings;
using KarnelTravelGuide_BE.Messaging;
using KarnelTravelGuide_BE.Options;
using KarnelTravelGuide_BE.Recommendations;
using KarnelTravelGuide_BE.Repositories;
using KarnelTravelGuide_BE.Repositories.Impl;
using KarnelTravelGuide_BE.Services;
using KarnelTravelGuide_BE.Services.Impl;
using KarnelTravelGuide_BE.Storages;
using KarnelTravelGuide_BE.Storages.Impl;

var builder = WebApplication.CreateBuilder(args);

// 1. Controllers & JSON Options
builder.Services.AddControllers();

// 2. CORS (Cho phép Frontend Vite / React / Mobile gọi API)
builder.Services.AddCors(options =>
{
    options.AddPolicy("AllowFrontend", policy =>
    {
        policy.WithOrigins(
                "http://localhost:5173",
                "http://127.0.0.1:5173",
                "http://localhost:3000",
                "http://127.0.0.1:3000"
            )
            .AllowAnyHeader()
            .AllowAnyMethod()
            .AllowCredentials();
    });
});

// 3. Database Context
var connectionString = builder.Configuration.GetConnectionString("DefaultConnection")
    ?? throw new InvalidOperationException("Please make sure DefaultConnection is configured in appsettings.json.");

builder.Services.AddDbContext<KarnelTravelGuideDbContext>(options =>
{
    options.UseSqlServer(connectionString);
});

// 4. HTTP Client (PayPal REST API)
builder.Services.AddHttpClient("PayPal", client =>
{
    client.Timeout = TimeSpan.FromSeconds(30);
});

// 5. Repositories
builder.Services.AddScoped<IUserRepository, UserRepository>();
builder.Services.AddScoped<ILocationRepository, LocationRepository>();
builder.Services.AddScoped<ITouristSpotRepository, TouristSpotRepository>();
builder.Services.AddScoped<IServiceProviderRepository, ServiceProviderRepository>();
builder.Services.AddScoped<IVehicleRepository, VehicleRepository>();
builder.Services.AddScoped<ITransportRepository, TransportRepository>();
builder.Services.AddScoped<ITourPackageRepository, TourPackageRepository>();
builder.Services.AddScoped<IPromotionRepository, PromotionRepository>();
builder.Services.AddScoped<IBookingRepository, BookingRepository>();
builder.Services.AddScoped<IPaymentRepository, PaymentRepository>();
builder.Services.AddScoped<INotificationRepository, NotificationRepository>();
builder.Services.AddScoped<IEmailLogRepository, EmailLogRepository>();
builder.Services.AddScoped<IFeedbackRepository, FeedbackRepository>();
builder.Services.AddScoped<IContactRepository, ContactRepository>();
builder.Services.AddScoped<ISystemLogRepository, SystemLogRepository>();

// 6. Business Services
builder.Services.AddScoped<ITokenService, TokenService>();
builder.Services.AddScoped<IAuthService, AuthService>();
builder.Services.AddScoped<ILocationService, LocationService>();
builder.Services.AddScoped<ICategoryTypeService, CategoryTypeService>();
builder.Services.AddScoped<ITouristSpotService, TouristSpotService>();
builder.Services.AddScoped<IServiceProviderService, ServiceProviderService>();
builder.Services.AddScoped<IVehicleService, VehicleService>();
builder.Services.AddScoped<ITransportService, TransportService>();
builder.Services.AddScoped<ITourService, TourService>();
builder.Services.AddScoped<IPromotionService, PromotionService>();
builder.Services.AddScoped<IBookingService, BookingService>();
builder.Services.AddScoped<IPaypalService, PaypalService>();
builder.Services.AddScoped<IEmailService, EmailService>();
builder.Services.AddScoped<INotificationService, NotificationService>();
builder.Services.AddScoped<IFeedbackService, FeedbackService>();
builder.Services.AddScoped<IContactService, ContactService>();
builder.Services.AddScoped<ISystemLogService, SystemLogService>();
builder.Services.AddScoped<IBackupService, BackupService>();
builder.Services.AddScoped<IFileService, FileService>();

// File Storage Provider
builder.Services.AddScoped<IFileStorageProvider, LocalStorageProvider>();

// 6b. AI Recommendations, Smart Search & Gemini Function Calling Assistant
builder.Services.AddMemoryCache();
builder.Services.Configure<GeminiAiOptions>(
builder.Configuration.GetSection(GeminiAiOptions.SectionName));
builder.Services.AddSingleton<IAiService, GeminiAiService>();
builder.Services.AddScoped<AiTravelerProfileBuilder>();
builder.Services.AddScoped<AiRecommendationService>();
builder.Services.AddScoped<AiTravelSearchAssistant>();
builder.Services.AddScoped<AiKarnelFunctions>();
builder.Services.AddScoped<AiKarnelAssistantService>();

// 7. AutoMapper
builder.Services.AddAutoMapper(cfg => cfg.AddProfile<AutoMapperProfiles>());

// 8. Authentication & JWT Bearer
builder.Services.AddScoped<IPasswordHasher<User>, PasswordHasher<User>>();

var jwtKey = builder.Configuration["Jwt:Key"]
    ?? throw new InvalidOperationException("Jwt:Key is not set.");
var jwtIssuer = builder.Configuration["Jwt:Issuer"];
var jwtAudience = builder.Configuration["Jwt:Audience"];

builder.Services.AddAuthentication(JwtBearerDefaults.AuthenticationScheme)
    .AddJwtBearer(options =>
    {
        options.TokenValidationParameters = new TokenValidationParameters
        {
            ValidateIssuer = true,
            ValidateAudience = true,
            ValidateLifetime = true,
            ValidateIssuerSigningKey = true,
            ValidIssuer = jwtIssuer,
            ValidAudience = jwtAudience,
            IssuerSigningKey = new SymmetricSecurityKey(Encoding.UTF8.GetBytes(jwtKey)),
            ClockSkew = TimeSpan.Zero
        };
    });

builder.Services.AddAuthorization();

// 9. Background Hosted Services (Hold Releasing & Reminders)
builder.Services.AddHostedService<BookingExpirationWorker>();
builder.Services.AddHostedService<DepartureReminderWorker>();

// 10. Swagger / OpenAPI Documentation
builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen(options =>
{
    options.CustomSchemaIds(type => type.FullName);
    options.AddSecurityDefinition(
        "Bearer",
        new OpenApiSecurityScheme
        {
            Type = SecuritySchemeType.Http,
            Scheme = "bearer",
            BearerFormat = "JWT",
            Description = "Nhập token JWT theo định dạng: Bearer {token}"
        }
    );
});

var app = builder.Build();

// 11. Middleware Pipeline
if (app.Environment.IsDevelopment())
{
    app.UseSwagger();
    app.UseSwaggerUI(c =>
    {
        c.SwaggerEndpoint("/swagger/v1/swagger.json", "Karnel Travel Guide API v1");
        c.RoutePrefix = "swagger";
    });
}

//app.UseHttpsRedirection();
app.UseStaticFiles();

app.UseCors("AllowFrontend");

app.UseAuthentication();
app.UseAuthorization();

app.MapControllers();

// 12. Ensure Database & Seed Data
using (var scope = app.Services.CreateScope())
{
    try
    {
        var dbContext = scope.ServiceProvider.GetRequiredService<KarnelTravelGuideDbContext>();
        dbContext.Database.EnsureCreated();
        dbContext.Database.ExecuteSqlRaw("""
            IF OBJECT_ID('dbo.UserExperienceViews', 'U') IS NULL
            BEGIN
                CREATE TABLE dbo.UserExperienceViews (
                    view_id BIGINT IDENTITY(1,1) PRIMARY KEY,
                    user_id INT NOT NULL,
                    item_type VARCHAR(20) NOT NULL,
                    item_id INT NOT NULL,
                    viewed_at DATETIME NOT NULL DEFAULT GETDATE()
                );
                CREATE INDEX IX_UserExperienceViews_User_ViewedAt ON dbo.UserExperienceViews(user_id, viewed_at DESC);
            END
            """);
        // Seed sample accounts + catalog data into an empty local database (Development only).
        // Each step is skipped when its tables already contain data.
        if (app.Environment.IsDevelopment())
        {
            await DbSeeder.SeedAsync(scope.ServiceProvider);
        }
    }
    catch (Exception ex)
    {
        var logger = scope.ServiceProvider.GetRequiredService<ILogger<Program>>();
        logger.LogWarning("Không thể kết nối hoặc khởi tạo CSDL lúc khởi động: {Message}", ex.Message);
    }
}

app.Run();
