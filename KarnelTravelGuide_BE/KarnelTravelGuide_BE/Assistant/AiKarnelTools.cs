using GenAI = Google.GenAI.Types;

namespace KarnelTravelGuide_BE.Assistant;

public static class AiKarnelTools
{
    public static readonly GenAI.Tool All = new()
    {
        FunctionDeclarations =
        [
            // 1. Search Tour Packages
            new GenAI.FunctionDeclaration
            {
                Name = "searchTours",
                Description = "Search active tour packages by tour name, destination, maximum price (USD), or desired departure date (YYYY-MM-DD). Returns only upcoming departure dates.",
                Parameters = new GenAI.Schema
                {
                    Type = GenAI.Type.Object,
                    Properties = new Dictionary<string, GenAI.Schema>
                    {
                        ["keyword"] = new()
                        {
                            Type = GenAI.Type.String,
                            Description = "Keyword for tour name or activity (e.g., 'Cruise', 'Trekking', 'Heritage', 'Island'). Leave empty if none."
                        },
                        ["destination"] = new()
                        {
                            Type = GenAI.Type.String,
                            Description = "Province/city name or destination (e.g., 'Ha Long', 'Sa Pa', 'Da Nang', 'Hoi An', 'Phu Quoc', 'Ninh Binh', 'Hue')."
                        },
                        ["maxPriceUsd"] = new()
                        {
                            Type = GenAI.Type.Number,
                            Description = "Maximum price in USD. Leave empty if the customer has no budget limit."
                        },
                        ["departureDate"] = new()
                        {
                            Type = GenAI.Type.String,
                            Description = "Optional desired departure date in YYYY-MM-DD format (e.g., '2026-12-25'). Leave empty to see all upcoming departures."
                        }
                    }
                }
            },

            // 2. Search Hotels / Resorts / Restaurants
            new GenAI.FunctionDeclaration
            {
                Name = "searchStaysAndDining",
                Description = "Search for hotels (Hotel), resorts (Resort), or restaurants (Restaurant) by location, service type, star rating, or maximum room/table price (USD).",
                Parameters = new GenAI.Schema
                {
                    Type = GenAI.Type.Object,
                    Properties = new Dictionary<string, GenAI.Schema>
                    {
                        ["location"] = new()
                        {
                            Type = GenAI.Type.String,
                            Description = "Province/city or area (e.g., 'Da Nang', 'Phu Quoc', 'Hanoi', 'Ho Chi Minh', 'Nha Trang')."
                        },
                        ["serviceType"] = new()
                        {
                            Type = GenAI.Type.String,
                            Description = "Service type: 'Hotel', 'Resort', or 'Restaurant'. Leave empty to search all."
                        },
                        ["maxPriceUsd"] = new()
                        {
                            Type = GenAI.Type.Number,
                            Description = "Maximum room/table price in USD."
                        },
                        ["minStarRating"] = new()
                        {
                            Type = GenAI.Type.Integer,
                            Description = "Minimum star rating from 1 to 5."
                        }
                    }
                }
            },

            // 3. Search Transport Routes / Schedules
            new GenAI.FunctionDeclaration
            {
                Name = "searchTransportSchedules",
                Description = "Look up upcoming transport schedules (Limousine, Sleeper Bus, Tourist Car) between origin and destination, optionally filtered by departure date (YYYY-MM-DD). Returns departure date, time, pickup/dropoff points, ticket price (USD), and available seats.",
                Parameters = new GenAI.Schema
                {
                    Type = GenAI.Type.Object,
                    Properties = new Dictionary<string, GenAI.Schema>
                    {
                        ["fromLocation"] = new()
                        {
                            Type = GenAI.Type.String,
                            Description = "Departure point (e.g., 'Hanoi', 'Da Nang', 'Ho Chi Minh', 'Rach Gia')."
                        },
                        ["toLocation"] = new()
                        {
                            Type = GenAI.Type.String,
                            Description = "Destination point (e.g., 'Ha Long', 'Sa Pa', 'Hoi An', 'Phu Quoc', 'Da Lat')."
                        },
                        ["departureDate"] = new()
                        {
                            Type = GenAI.Type.String,
                            Description = "Optional travel date in YYYY-MM-DD format (e.g., '2026-12-25'). Leave empty to show upcoming schedules."
                        }
                    }
                }
            },

            // 4. Search Tourist Spots
            new GenAI.FunctionDeclaration
            {
                Name = "searchTouristSpots",
                Description = "Search for tourist attractions and scenic spots by location or keyword, including the ideal time to visit and reference ticket prices.",
                Parameters = new GenAI.Schema
                {
                    Type = GenAI.Type.Object,
                    Properties = new Dictionary<string, GenAI.Schema>
                    {
                        ["location"] = new()
                        {
                            Type = GenAI.Type.String,
                            Description = "Province/city or region name (e.g., 'Quang Ninh', 'Da Nang', 'Hue', 'Kien Giang')."
                        },
                        ["keyword"] = new()
                        {
                            Type = GenAI.Type.String,
                            Description = "Keyword for the attraction name (e.g., 'Bay', 'Cave', 'Beach', 'Pagoda', 'Mountain')."
                        }
                    }
                }
            },

            // 5. View Active Promotions
            new GenAI.FunctionDeclaration
            {
                Name = "getActivePromotions",
                Description = "Get the list of currently active promotions / discount codes from Karnel Travels.",
                Parameters = new GenAI.Schema
                {
                    Type = GenAI.Type.Object,
                    Properties = new Dictionary<string, GenAI.Schema>()
                }
            },

            // 6. View Logged-in Customer's Bookings (NO customerId parameter!)
            new GenAI.FunctionDeclaration
            {
                Name = "getMyBookings",
                Description = "Retrieve recent bookings of the currently logged-in traveler, including service start/departure date, return date, booked tour/hotel/transport details, and payment status.",
                Parameters = new GenAI.Schema
                {
                    Type = GenAI.Type.Object,
                    Properties = new Dictionary<string, GenAI.Schema>
                    {
                        ["days"] = new()
                        {
                            Type = GenAI.Type.Integer,
                            Description = "Number of recent days to look up (1 to 180, default 60)."
                        }
                    }
                }
            },

            // 7. Look Up Booking Details by Booking Code
            new GenAI.FunctionDeclaration
            {
                Name = "lookupBookingByCode",
                Description = "Look up full details of a specific booking by its Booking Code (e.g., 'BK261220-...'), including departure/service start date, return date, tour name and day-by-day itinerary, transport schedule/pickup/dropoff, hotel stay dates, and payment status.",
                Parameters = new GenAI.Schema
                {
                    Type = GenAI.Type.Object,
                    Properties = new Dictionary<string, GenAI.Schema>
                    {
                        ["bookingCode"] = new()
                        {
                            Type = GenAI.Type.String,
                            Description = "Booking code starting with BK."
                        }
                    },
                    Required = ["bookingCode"]
                }
            }
        ]
    };
}