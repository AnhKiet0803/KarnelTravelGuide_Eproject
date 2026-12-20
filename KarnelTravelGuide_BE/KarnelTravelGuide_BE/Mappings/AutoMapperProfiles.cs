using AutoMapper;
using KarnelTravelGuide_BE.DTOs.Auth;
using KarnelTravelGuide_BE.DTOs.Booking;
using KarnelTravelGuide_BE.DTOs.Category;
using KarnelTravelGuide_BE.DTOs.Contact;
using KarnelTravelGuide_BE.DTOs.EmailLog;
using KarnelTravelGuide_BE.DTOs.Feedback;
using KarnelTravelGuide_BE.DTOs.Location;
using KarnelTravelGuide_BE.DTOs.Notification;
using KarnelTravelGuide_BE.DTOs.Payment;
using KarnelTravelGuide_BE.DTOs.Promotion;
using KarnelTravelGuide_BE.DTOs.ServiceProvider;
using KarnelTravelGuide_BE.DTOs.SystemLog;
using KarnelTravelGuide_BE.DTOs.Tour;
using KarnelTravelGuide_BE.DTOs.TouristSpot;
using KarnelTravelGuide_BE.DTOs.Transport;
using KarnelTravelGuide_BE.DTOs.Vehicle;
using KarnelTravelGuide_BE.Entities;
using ServiceProvider = KarnelTravelGuide_BE.Entities.ServiceProvider;

namespace KarnelTravelGuide_BE.Mappings
{
    public class AutoMapperProfiles : Profile
    {
        public AutoMapperProfiles()
        {
            // User
            CreateMap<User, UserResponse>();
            CreateMap<RegisterRequest, User>();

            // Location
            CreateMap<Location, LocationDto>();
            CreateMap<CreateUpdateLocationDto, Location>();

            // Category
            CreateMap<CategoryType, CategoryTypeDto>();
            CreateMap<CreateUpdateCategoryTypeDto, CategoryType>();

            // TouristSpot
            CreateMap<TouristSpot, TouristSpotDto>()
                .ForMember(d => d.LocationName, opt => opt.MapFrom(s => s.Location != null ? s.Location.LocationName : null))
                .ForMember(d => d.CategoryName, opt => opt.MapFrom(s => s.Category != null ? s.Category.CategoryName : null));
            CreateMap<CreateUpdateTouristSpotDto, TouristSpot>();

            // ServiceProvider & ServiceItem
            CreateMap<ServiceProvider, ServiceProviderDto>()
                .ForMember(d => d.LocationName, opt => opt.MapFrom(s => s.Location != null ? s.Location.LocationName : null))
                .ForMember(d => d.ServiceItems, opt => opt.MapFrom(s => s.ServiceItems));
            CreateMap<CreateUpdateServiceProviderDto, ServiceProvider>();

            CreateMap<ServiceItem, ServiceItemDto>();
            CreateMap<CreateUpdateServiceItemDto, ServiceItem>();

            // Vehicle
            CreateMap<Vehicle, VehicleDto>();
            CreateMap<CreateUpdateVehicleDto, Vehicle>();

            // TransportRoute & Schedule
            CreateMap<TransportRoute, TransportRouteDto>()
                .ForMember(d => d.DepartureLocationName, opt => opt.MapFrom(s => s.DepartureLocation != null ? s.DepartureLocation.LocationName : null))
                .ForMember(d => d.DestinationLocationName, opt => opt.MapFrom(s => s.DestinationLocation != null ? s.DestinationLocation.LocationName : null));
            CreateMap<CreateUpdateTransportRouteDto, TransportRoute>();

            CreateMap<Schedule, ScheduleDto>()
                .ForMember(d => d.DepartureLocationName, opt => opt.MapFrom(s => s.Route != null && s.Route.DepartureLocation != null ? s.Route.DepartureLocation.LocationName : null))
                .ForMember(d => d.DestinationLocationName, opt => opt.MapFrom(s => s.Route != null && s.Route.DestinationLocation != null ? s.Route.DestinationLocation.LocationName : null))
                .ForMember(d => d.VehicleName, opt => opt.MapFrom(s => s.Vehicle != null ? s.Vehicle.VehicleName : null))
                .ForMember(d => d.VehicleType, opt => opt.MapFrom(s => s.Vehicle != null ? s.Vehicle.VehicleType : null));
            CreateMap<CreateUpdateScheduleDto, Schedule>();

            // TourPackage & Sub-entities
            CreateMap<TourPackage, TourPackageDto>()
                .ForMember(d => d.DepartureLocationName, opt => opt.MapFrom(s => s.DepartureLocation != null ? s.DepartureLocation.LocationName : null))
                .ForMember(d => d.DestinationLocationName, opt => opt.MapFrom(s => s.DestinationLocation != null ? s.DestinationLocation.LocationName : null))
                .ForMember(d => d.Itineraries, opt => opt.MapFrom(s => s.Itineraries))
                .ForMember(d => d.TourSpots, opt => opt.MapFrom(s => s.TourSpots))
                .ForMember(d => d.IncludedServicesList, opt => opt.MapFrom(s => s.IncludedServicesList))
                .ForMember(d => d.Departures, opt => opt.MapFrom(s => s.Departures));
            CreateMap<CreateUpdateTourPackageDto, TourPackage>();

            CreateMap<TourItinerary, TourItineraryDto>();
            CreateMap<TourItineraryDto, TourItinerary>();

            CreateMap<TourSpot, TourSpotDto>()
                .ForMember(d => d.SpotName, opt => opt.MapFrom(s => s.Spot != null ? s.Spot.SpotName : null))
                .ForMember(d => d.ThumbnailUrl, opt => opt.MapFrom(s => s.Spot != null ? s.Spot.ThumbnailUrl : null));

            CreateMap<TourIncludedService, TourIncludedServiceDto>()
                .ForMember(d => d.ProviderName, opt => opt.MapFrom(s => s.Provider != null ? s.Provider.ProviderName : null))
                .ForMember(d => d.VehicleName, opt => opt.MapFrom(s => s.Vehicle != null ? s.Vehicle.VehicleName : null));

            CreateMap<TourDeparture, TourDepartureDto>();
            CreateMap<CreateTourDepartureDto, TourDeparture>();

            CreateMap<TourEffectivePrice, TourEffectivePriceDto>();

            // Promotion
            CreateMap<Promotion, PromotionDto>()
                .ForMember(d => d.Targets, opt => opt.MapFrom(s => s.Targets));
            // Targets are managed explicitly by PromotionService (replace on update).
            CreateMap<CreateUpdatePromotionDto, Promotion>()
                .ForMember(d => d.Targets, o => o.Ignore());

            CreateMap<PromotionTarget, PromotionTargetDto>();
            CreateMap<PromotionTargetDto, PromotionTarget>();

            // Booking & BookingDetail
            CreateMap<Booking, BookingResponse>()
                .ForMember(d => d.Details, opt => opt.MapFrom(s => s.BookingDetails));

            CreateMap<BookingDetail, BookingDetailResponse>()
                .ForMember(d => d.TourId, opt => opt.MapFrom(s => s.Departure != null ? (int?)s.Departure.TourId : null))
                .ForMember(d => d.TourName, opt => opt.MapFrom(s => s.Departure != null && s.Departure.Tour != null ? s.Departure.Tour.TourName : null))
                .ForMember(d => d.DepartureDate, opt => opt.MapFrom(s => s.Departure != null ? (DateOnly?)s.Departure.DepartureDate : (s.Schedule != null ? (DateOnly?)s.Schedule.DepartureDate : null)))
                .ForMember(d => d.ReturnDate, opt => opt.MapFrom(s => s.Departure != null ? (DateOnly?)s.Departure.ReturnDate : null))
                .ForMember(d => d.RouteName, opt => opt.MapFrom(s => s.Schedule != null && s.Schedule.Route != null && s.Schedule.Route.DepartureLocation != null && s.Schedule.Route.DestinationLocation != null ? $"{s.Schedule.Route.DepartureLocation.LocationName} - {s.Schedule.Route.DestinationLocation.LocationName}" : null))
                .ForMember(d => d.ProviderId, opt => opt.MapFrom(s => s.ServiceItem != null ? (int?)s.ServiceItem.ProviderId : null))
                .ForMember(d => d.ProviderName, opt => opt.MapFrom(s => s.ServiceItem != null && s.ServiceItem.Provider != null ? s.ServiceItem.Provider.ProviderName : null))
                .ForMember(d => d.ItemName, opt => opt.MapFrom(s => s.ServiceItem != null ? s.ServiceItem.ItemName : null));

            // Payment
            CreateMap<Payment, PaymentDto>()
                .ForMember(d => d.BookingCode, opt => opt.MapFrom(s => s.Booking != null ? s.Booking.BookingCode : null));

            // Notification
            CreateMap<Notification, NotificationDto>();

            // EmailLog
            CreateMap<EmailLog, EmailLogDto>();

            // Feedback
            CreateMap<Feedback, FeedbackDto>();
            CreateMap<CreateFeedbackRequest, Feedback>();

            // Contact
            CreateMap<Contact, ContactDto>();
            CreateMap<CreateContactRequest, Contact>();

            // SystemLog
            CreateMap<SystemLog, SystemLogDto>()
                .ForMember(d => d.Username, opt => opt.MapFrom(s => s.User != null ? s.User.Username : null));
        }
    }
}
