CREATE DATABASE KarnelTravelGuideDB;
GO

USE KarnelTravelGuideDB;
GO

-- ============================================================================
-- PART 1: CREATE 25 TABLES STRUCTURE (DDL)
-- ============================================================================

-- 1. Users Table: Admin & User accounts
CREATE TABLE Users (
    user_id INT IDENTITY(1,1) PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    full_name NVARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20) NULL,
    address NVARCHAR(255) NULL,
    role NVARCHAR(20) NOT NULL DEFAULT N'User' CHECK (role IN (N'Admin', N'User')),
    device_token VARCHAR(255) NULL,
    is_active BIT NOT NULL DEFAULT 1,
    created_at DATETIME NOT NULL DEFAULT GETDATE()
);

-- 2. Locations Table: Provinces / Cities & Regions catalog
CREATE TABLE Locations (
    location_id INT IDENTITY(1,1) PRIMARY KEY,
    location_name NVARCHAR(100) NOT NULL,
    region NVARCHAR(50) NOT NULL CHECK (region IN (N'North', N'Central', N'South')),
    thumbnail_url VARCHAR(500) NULL,
    description NVARCHAR(MAX) NULL
);

-- 3. CategoryTypes Table: Tourism categories
CREATE TABLE CategoryTypes (
    category_id INT IDENTITY(1,1) PRIMARY KEY,
    category_name NVARCHAR(100) NOT NULL,
    description NVARCHAR(500) NULL
);

-- 4. MediaGalleries Table: Shared detailed image gallery for Tours, Spots, Hotels, Vehicles
CREATE TABLE MediaGalleries (
    media_id INT IDENTITY(1,1) PRIMARY KEY,
    entity_type VARCHAR(30) NOT NULL CHECK (entity_type IN ('SPOT', 'TOUR', 'PROVIDER', 'VEHICLE')),
    entity_id INT NOT NULL,
    image_url VARCHAR(500) NOT NULL,
    caption NVARCHAR(255) NULL,
    sort_order INT NOT NULL DEFAULT 0
);

-- 5. TouristSpots Table: Tourist attractions
CREATE TABLE TouristSpots (
    spot_id INT IDENTITY(1,1) PRIMARY KEY,
    location_id INT NOT NULL FOREIGN KEY REFERENCES Locations(location_id),
    category_id INT NOT NULL FOREIGN KEY REFERENCES CategoryTypes(category_id),
    spot_name NVARCHAR(200) NOT NULL,
    thumbnail_url VARCHAR(500) NULL,
    short_summary NVARCHAR(500) NULL,
    detailed_article NVARCHAR(MAX) NULL,
    opening_hours NVARCHAR(100) NULL,
    ticket_price_info NVARCHAR(150) NULL,
    address_detail NVARCHAR(255) NULL,
    is_featured BIT NOT NULL DEFAULT 0,
    created_at DATETIME NOT NULL DEFAULT GETDATE()
);

-- 6. ServiceProviders Table: Accommodation & Dining providers (Hotel, Resort, Restaurant)
CREATE TABLE ServiceProviders (
    provider_id INT IDENTITY(1,1) PRIMARY KEY,
    location_id INT NOT NULL FOREIGN KEY REFERENCES Locations(location_id),
    service_type VARCHAR(20) NOT NULL CHECK (service_type IN ('Hotel', 'Resort', 'Restaurant')),
    provider_name NVARCHAR(200) NOT NULL,
    star_rating INT NULL CHECK (star_rating BETWEEN 1 AND 5),
    address NVARCHAR(255) NOT NULL,
    phone VARCHAR(20) NULL,
    website VARCHAR(255) NULL,
    min_price DECIMAL(10, 2) NULL, -- USD
    max_price DECIMAL(10, 2) NULL, -- USD
    short_intro NVARCHAR(500) NULL,
    detailed_description NVARCHAR(MAX) NULL,
    amenities NVARCHAR(MAX) NULL,
    check_in_out_policy NVARCHAR(500) NULL,
    thumbnail_url VARCHAR(500) NULL,
    is_active BIT NOT NULL DEFAULT 1,
    created_at DATETIME NOT NULL DEFAULT GETDATE()
);

-- 7. ServiceItems Table: Room types / dining tables details & total physical quantity
CREATE TABLE ServiceItems (
    item_id INT IDENTITY(1,1) PRIMARY KEY,
    provider_id INT NOT NULL FOREIGN KEY REFERENCES ServiceProviders(provider_id) ON DELETE CASCADE,
    item_name NVARCHAR(150) NOT NULL,
    description NVARCHAR(500) NULL,
    capacity INT NOT NULL DEFAULT 2,
    base_price DECIMAL(10, 2) NOT NULL CHECK (base_price >= 0), -- USD / night or / table
    total_quantity INT NOT NULL DEFAULT 1 CHECK (total_quantity >= 0),
    image_url VARCHAR(500) NULL,
    is_active BIT NOT NULL DEFAULT 1
);

-- 8. Vehicles Table: Tourist transport fleet
CREATE TABLE Vehicles (
    vehicle_id INT IDENTITY(1,1) PRIMARY KEY,
    vehicle_name NVARCHAR(100) NOT NULL,
    vehicle_type NVARCHAR(50) NOT NULL CHECK (vehicle_type IN ('Limousine', 'SleeperBus', 'TouristCar')),
    license_plate VARCHAR(30) NULL,
    total_seats INT NOT NULL CHECK (total_seats > 0),
    amenities NVARCHAR(500) NULL,
    description NVARCHAR(MAX) NULL,
    thumbnail_url VARCHAR(500) NULL,
    is_active BIT NOT NULL DEFAULT 1
);

-- 9. TransportRoutes Table: Inter-provincial transport routes
CREATE TABLE TransportRoutes (
    route_id INT IDENTITY(1,1) PRIMARY KEY,
    departure_location_id INT NOT NULL FOREIGN KEY REFERENCES Locations(location_id),
    destination_location_id INT NOT NULL FOREIGN KEY REFERENCES Locations(location_id),
    distance_km DECIMAL(6, 2) NULL,
    estimated_duration NVARCHAR(50) NULL,
    route_description NVARCHAR(500) NULL,
    CONSTRAINT CK_DifferentLocations CHECK (departure_location_id <> destination_location_id)
);

-- 10. Schedules Table: Daily vehicle schedules & available seat tracking
CREATE TABLE Schedules (
    schedule_id INT IDENTITY(1,1) PRIMARY KEY,
    route_id INT NOT NULL FOREIGN KEY REFERENCES TransportRoutes(route_id),
    vehicle_id INT NOT NULL FOREIGN KEY REFERENCES Vehicles(vehicle_id),
    departure_date DATE NOT NULL,
    departure_time TIME NOT NULL,
    arrival_time TIME NULL,
    pickup_point NVARCHAR(255) NOT NULL,
    dropoff_point NVARCHAR(255) NOT NULL,
    ticket_price DECIMAL(10, 2) NOT NULL CHECK (ticket_price >= 0), -- USD / seat
    available_seats INT NOT NULL CHECK (available_seats >= 0),
    status NVARCHAR(50) NOT NULL DEFAULT N'Available' CHECK (status IN (N'Available', N'Sold Out', N'Suspended'))
);

-- 11. TourPackages Table: All-inclusive tour packages (multi-duration, departure & destination)
CREATE TABLE TourPackages (
    tour_id INT IDENTITY(1,1) PRIMARY KEY,
    tour_code VARCHAR(30) NOT NULL UNIQUE,
    tour_name NVARCHAR(255) NOT NULL,
    departure_location_id INT NOT NULL FOREIGN KEY REFERENCES Locations(location_id),
    destination_location_id INT NOT NULL FOREIGN KEY REFERENCES Locations(location_id),
    duration_days INT NOT NULL CHECK (duration_days >= 1),
    duration_nights INT NOT NULL CHECK (duration_nights >= 0),
    duration_label NVARCHAR(30) NOT NULL, -- e.g., '2D1N', '3D2N', '4D3N'
    short_intro NVARCHAR(600) NULL,
    overview_description NVARCHAR(MAX) NULL,
    included_services NVARCHAR(MAX) NULL,
    excluded_services NVARCHAR(MAX) NULL,
    tour_policy NVARCHAR(MAX) NULL,
    standard_price DECIMAL(10, 2) NOT NULL CHECK (standard_price >= 0), -- Base price (USD / guest)
    thumbnail_url VARCHAR(500) NULL,
    is_featured BIT NOT NULL DEFAULT 0,
    is_active BIT NOT NULL DEFAULT 1,
    created_at DATETIME NOT NULL DEFAULT GETDATE()
);

-- 12. TourItineraries Table: Day-by-day tour itinerary details
CREATE TABLE TourItineraries (
    itinerary_id INT IDENTITY(1,1) PRIMARY KEY,
    tour_id INT NOT NULL FOREIGN KEY REFERENCES TourPackages(tour_id) ON DELETE CASCADE,
    day_number INT NOT NULL CHECK (day_number >= 1),
    title NVARCHAR(255) NOT NULL,
    description NVARCHAR(MAX) NOT NULL,
    meals_included NVARCHAR(100) NULL
);

-- 13. TourSpots Table: Tourist spots included in a Tour (Many-to-Many)
CREATE TABLE TourSpots (
    tour_spot_id INT IDENTITY(1,1) PRIMARY KEY,
    tour_id INT NOT NULL FOREIGN KEY REFERENCES TourPackages(tour_id) ON DELETE CASCADE,
    spot_id INT NOT NULL FOREIGN KEY REFERENCES TouristSpots(spot_id),
    visit_day INT NOT NULL DEFAULT 1,
    note NVARCHAR(255) NULL
);

-- 14. TourIncludedServices Table: Hotels & Vehicles pre-included in a Tour package
CREATE TABLE TourIncludedServices (
    tour_service_id INT IDENTITY(1,1) PRIMARY KEY,
    tour_id INT NOT NULL FOREIGN KEY REFERENCES TourPackages(tour_id) ON DELETE CASCADE,
    service_role VARCHAR(20) NOT NULL CHECK (service_role IN ('ACCOMMODATION', 'TRANSPORT')),
    provider_id INT NULL FOREIGN KEY REFERENCES ServiceProviders(provider_id),
    vehicle_id INT NULL FOREIGN KEY REFERENCES Vehicles(vehicle_id),
    note NVARCHAR(255) NULL
);

-- 15. TourDepartures Table: Departure dates & remaining slot tracking per Tour
CREATE TABLE TourDepartures (
    departure_id INT IDENTITY(1,1) PRIMARY KEY,
    tour_id INT NOT NULL FOREIGN KEY REFERENCES TourPackages(tour_id) ON DELETE CASCADE,
    departure_date DATE NOT NULL,
    return_date DATE NOT NULL,
    max_slots INT NOT NULL CHECK (max_slots > 0),
    booked_slots INT NOT NULL DEFAULT 0 CHECK (booked_slots >= 0),
    price_override DECIMAL(10, 2) NULL,
    status NVARCHAR(50) NOT NULL DEFAULT N'Available' CHECK (status IN (N'Available', N'Almost Full', N'Sold Out', N'Departed')),
    CONSTRAINT CK_TourSlots CHECK (booked_slots <= max_slots)
);

-- 16. Promotions Table: Time-limited & slot-limited promotions
CREATE TABLE Promotions (
    promotion_id INT IDENTITY(1,1) PRIMARY KEY,
    promo_code VARCHAR(50) NULL,
    title NVARCHAR(200) NOT NULL,
    description NVARCHAR(MAX) NULL,
    discount_type VARCHAR(20) NOT NULL CHECK (discount_type IN ('PERCENT', 'FIXED_AMOUNT')),
    discount_value DECIMAL(10, 2) NOT NULL CHECK (discount_value > 0), -- % or USD amount
    start_date DATETIME NOT NULL,
    end_date DATETIME NOT NULL,
    max_usage_slots INT NULL CHECK (max_usage_slots > 0),
    used_slots INT NOT NULL DEFAULT 0 CHECK (used_slots >= 0),
    is_active BIT NOT NULL DEFAULT 1,
    CONSTRAINT CK_PromoDates CHECK (end_date > start_date),
    CONSTRAINT CK_PromoSlots CHECK (max_usage_slots IS NULL OR used_slots <= max_usage_slots)
);

-- 17. PromotionTargets Table: Assign promotions to specific Tours / Hotels / Schedules
CREATE TABLE PromotionTargets (
    target_id INT IDENTITY(1,1) PRIMARY KEY,
    promotion_id INT NOT NULL FOREIGN KEY REFERENCES Promotions(promotion_id) ON DELETE CASCADE,
    target_type VARCHAR(20) NOT NULL CHECK (target_type IN ('TOUR', 'PROVIDER', 'SCHEDULE', 'ALL')),
    target_entity_id INT NULL
);

-- 18. Bookings Table: Service bookings (with 5-minute hold & departure reminder flag)
CREATE TABLE Bookings (
    booking_id INT IDENTITY(1,1) PRIMARY KEY,
    booking_code VARCHAR(30) NOT NULL UNIQUE,
    user_id INT NULL FOREIGN KEY REFERENCES Users(user_id),
    customer_name NVARCHAR(100) NOT NULL,
    customer_phone VARCHAR(20) NOT NULL,
    customer_email VARCHAR(100) NOT NULL,
    booking_type VARCHAR(20) NOT NULL CHECK (booking_type IN ('TOUR', 'HOTEL', 'TRANSPORT', 'MIXED')),
    promotion_id INT NULL FOREIGN KEY REFERENCES Promotions(promotion_id),
    subtotal_amount DECIMAL(10, 2) NOT NULL CHECK (subtotal_amount >= 0), -- USD
    discount_amount DECIMAL(10, 2) NOT NULL DEFAULT 0 CHECK (discount_amount >= 0), -- USD
    total_amount DECIMAL(10, 2) NOT NULL CHECK (total_amount >= 0), -- USD
    payment_method VARCHAR(30) NOT NULL DEFAULT 'PAYPAL' CHECK (payment_method IN ('PAYPAL', 'CREDIT_CARD', 'BANK_TRANSFER', 'CASH')),
    payment_status NVARCHAR(50) NOT NULL DEFAULT N'Pending Payment'
        CHECK (payment_status IN (N'Pending Payment', N'Paid', N'Payment Expired', N'Refunded')),
    booking_status NVARCHAR(50) NOT NULL DEFAULT N'Temporary Hold'
        CHECK (booking_status IN (N'Temporary Hold', N'Pending Approval', N'Confirmed', N'Completed', N'Cancelled')),
    hold_expires_at DATETIME NULL, -- Hold expiration time (created_at + 5 minutes)
    service_start_date DATE NOT NULL, -- Tour departure / Transport date / Hotel check-in date
    reminder_sent BIT NOT NULL DEFAULT 0, -- Flag to prevent duplicate 1-day pre-departure reminder emails (0: Not sent, 1: Queued)
    notes NVARCHAR(500) NULL,
    created_at DATETIME NOT NULL DEFAULT GETDATE()
);

-- 19. BookingDetails Table: Line items of booked services
CREATE TABLE BookingDetails (
    detail_id INT IDENTITY(1,1) PRIMARY KEY,
    booking_id INT NOT NULL FOREIGN KEY REFERENCES Bookings(booking_id) ON DELETE CASCADE,
    service_category VARCHAR(30) NOT NULL CHECK (service_category IN ('TOUR', 'HOTEL_ROOM', 'TRANSPORT_TICKET')),
    departure_id INT NULL FOREIGN KEY REFERENCES TourDepartures(departure_id),
    schedule_id INT NULL FOREIGN KEY REFERENCES Schedules(schedule_id),
    service_item_id INT NULL FOREIGN KEY REFERENCES ServiceItems(item_id),
    check_in_date DATE NULL,
    check_out_date DATE NULL,
    quantity INT NOT NULL DEFAULT 1 CHECK (quantity > 0),
    unit_price DECIMAL(10, 2) NOT NULL CHECK (unit_price >= 0), -- USD
    line_total DECIMAL(10, 2) NOT NULL CHECK (line_total >= 0) -- USD
);

-- 20. Payments Table: International payment transactions (USD - PayPal / Card / Bank Transfer)
CREATE TABLE Payments (
    payment_id INT IDENTITY(1,1) PRIMARY KEY,
    booking_id INT NOT NULL FOREIGN KEY REFERENCES Bookings(booking_id) ON DELETE CASCADE,
    payment_method VARCHAR(30) NOT NULL CHECK (payment_method IN ('PAYPAL', 'CREDIT_CARD', 'BANK_TRANSFER', 'CASH')),
    transaction_code VARCHAR(100) NULL, -- PayPal Order ID / Capture ID
    amount DECIMAL(10, 2) NOT NULL CHECK (amount >= 0), -- USD
    currency VARCHAR(10) NOT NULL DEFAULT 'USD',
    payment_status VARCHAR(30) NOT NULL DEFAULT 'PENDING'
        CHECK (payment_status IN ('PENDING', 'SUCCESS', 'FAILED', 'EXPIRED', 'REFUNDED')),
    expired_at DATETIME NOT NULL, -- Expires 5 minutes after transaction creation
    paid_at DATETIME NULL,
    gateway_response NVARCHAR(MAX) NULL,
    created_at DATETIME NOT NULL DEFAULT GETDATE()
);

-- 21. Notifications Table: Push notifications for mobile app
CREATE TABLE Notifications (
    notification_id INT IDENTITY(1,1) PRIMARY KEY,
    user_id INT NOT NULL FOREIGN KEY REFERENCES Users(user_id) ON DELETE CASCADE,
    title NVARCHAR(200) NOT NULL,
    message NVARCHAR(MAX) NOT NULL,
    notification_type VARCHAR(50) NOT NULL DEFAULT 'BOOKING'
        CHECK (notification_type IN ('BOOKING', 'PAYMENT_SUCCESS', 'DEPARTURE_REMINDER', 'PROMOTION', 'SYSTEM')),
    reference_id VARCHAR(50) NULL,
    is_read BIT NOT NULL DEFAULT 0,
    created_at DATETIME NOT NULL DEFAULT GETDATE()
);

-- 22. EmailLogs Table: Automated email queue & logs (Payment confirmation & 1-day pre-departure reminder)
CREATE TABLE EmailLogs (
    email_log_id INT IDENTITY(1,1) PRIMARY KEY,
    booking_id INT NULL FOREIGN KEY REFERENCES Bookings(booking_id),
    user_id INT NULL FOREIGN KEY REFERENCES Users(user_id),
    email_type VARCHAR(40) NOT NULL DEFAULT 'GENERAL'
        CHECK (email_type IN ('PAYMENT_SUCCESS', 'DEPARTURE_REMINDER', 'BOOKING_EXPIRED', 'GENERAL')),
    recipient_email VARCHAR(100) NOT NULL,
    subject NVARCHAR(255) NOT NULL,
    body_content NVARCHAR(MAX) NOT NULL,
    send_status VARCHAR(30) NOT NULL DEFAULT 'PENDING' CHECK (send_status IN ('PENDING', 'SENT', 'FAILED')),
    error_message NVARCHAR(MAX) NULL,
    sent_at DATETIME NULL,
    created_at DATETIME NOT NULL DEFAULT GETDATE()
);

-- 23. Feedbacks Table: Customer reviews & feedback
CREATE TABLE Feedbacks (
    feedback_id INT IDENTITY(1,1) PRIMARY KEY,
    user_id INT NULL FOREIGN KEY REFERENCES Users(user_id),
    target_type VARCHAR(20) NOT NULL DEFAULT 'GENERAL' CHECK (target_type IN ('TOUR', 'PROVIDER', 'SPOT', 'GENERAL')),
    target_id INT NULL,
    full_name NVARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    rating INT NOT NULL CHECK (rating BETWEEN 1 AND 5),
    title NVARCHAR(200) NULL,
    content NVARCHAR(MAX) NOT NULL,
    is_approved BIT NOT NULL DEFAULT 0,
    created_at DATETIME NOT NULL DEFAULT GETDATE()
);

-- 24. Contacts Table: Contact inquiries & consultation requests
CREATE TABLE Contacts (
    contact_id INT IDENTITY(1,1) PRIMARY KEY,
    full_name NVARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NULL,
    subject NVARCHAR(200) NULL,
    message NVARCHAR(MAX) NOT NULL,
    is_responded BIT NOT NULL DEFAULT 0,
    created_at DATETIME NOT NULL DEFAULT GETDATE()
);

-- 25. SystemLogs Table: Admin activity & data backup logs
CREATE TABLE SystemLogs (
    log_id INT IDENTITY(1,1) PRIMARY KEY,
    user_id INT NULL FOREIGN KEY REFERENCES Users(user_id),
    action_type VARCHAR(50) NOT NULL,
    action_description NVARCHAR(MAX) NULL,
    created_at DATETIME NOT NULL DEFAULT GETDATE()
);
GO

-- ============================================================================
-- PART 2: INDEXES FOR QUERY & BACKGROUND WORKER PERFORMANCE
-- ============================================================================
CREATE INDEX IX_Bookings_HoldExpires ON Bookings(booking_status, payment_status, hold_expires_at);
CREATE INDEX IX_Bookings_Reminder ON Bookings(booking_status, payment_status, service_start_date, reminder_sent);
CREATE INDEX IX_EmailLogs_Pending ON EmailLogs(send_status, created_at);
CREATE INDEX IX_MediaGalleries_Entity ON MediaGalleries(entity_type, entity_id);
GO

-- ============================================================================
-- PART 3: VIEWS & STORED PROCEDURES FOR AUTOMATED BUSINESS LOGIC
-- ============================================================================

-- 3.1. VIEW: Calculate effective tour price (automatically reverts to standard_price when slots run out or promo expires)
CREATE VIEW vw_TourEffectivePrices AS
SELECT
    t.tour_id,
    t.tour_code,
    t.tour_name,
    dep.location_name AS departure_city,
    dest.location_name AS destination_city,
    t.duration_label,
    t.standard_price,
    p.promotion_id,
    p.title AS promotion_title,
    p.max_usage_slots,
    p.used_slots,
    CASE
        WHEN p.promotion_id IS NOT NULL AND p.max_usage_slots IS NOT NULL
            THEN (p.max_usage_slots - p.used_slots)
        ELSE NULL
    END AS remaining_promo_slots,
    CASE
        WHEN p.promotion_id IS NOT NULL AND p.discount_type = 'PERCENT'
            THEN CAST(ROUND(t.standard_price * (1 - p.discount_value / 100.0), 2) AS DECIMAL(10, 2))
        WHEN p.promotion_id IS NOT NULL AND p.discount_type = 'FIXED_AMOUNT'
            THEN CAST(CASE WHEN t.standard_price - p.discount_value < 0 THEN 0 ELSE t.standard_price - p.discount_value END AS DECIMAL(10, 2))
        ELSE t.standard_price
    END AS effective_price,
    CASE WHEN p.promotion_id IS NOT NULL THEN 1 ELSE 0 END AS is_on_sale,
    p.end_date AS promo_end_date
FROM TourPackages t
INNER JOIN Locations dep ON t.departure_location_id = dep.location_id
INNER JOIN Locations dest ON t.destination_location_id = dest.location_id
OUTER APPLY (
    SELECT TOP 1 pr.*
    FROM Promotions pr
    INNER JOIN PromotionTargets pt ON pr.promotion_id = pt.promotion_id
    WHERE pr.is_active = 1
      AND GETDATE() BETWEEN pr.start_date AND pr.end_date
      AND (pr.max_usage_slots IS NULL OR pr.used_slots < pr.max_usage_slots)
      AND (
            (pt.target_type = 'TOUR' AND pt.target_entity_id = t.tour_id)
            OR pt.target_type = 'ALL'
          )
    ORDER BY pr.discount_value DESC
) p
WHERE t.is_active = 1;
GO

-- 3.2. STORED PROCEDURE: Automatically release unpaid bookings held for over 5 minutes
CREATE PROCEDURE sp_ReleaseExpiredBookings
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        BEGIN TRANSACTION;

        DECLARE @ExpiredBookings TABLE (
            booking_id INT,
            promotion_id INT
        );

        INSERT INTO @ExpiredBookings (booking_id, promotion_id)
        SELECT booking_id, promotion_id
        FROM Bookings WITH (UPDLOCK, ROWLOCK)
        WHERE booking_status = N'Temporary Hold'
          AND payment_status = N'Pending Payment'
          AND hold_expires_at IS NOT NULL
          AND hold_expires_at < GETDATE();

        IF EXISTS (SELECT 1 FROM @ExpiredBookings)
        BEGIN
            -- 1. Release held Tour slots
            UPDATE td
            SET td.booked_slots = td.booked_slots - bd.total_qty,
                td.status = CASE WHEN (td.booked_slots - bd.total_qty) < td.max_slots THEN N'Available' ELSE td.status END
            FROM TourDepartures td
            INNER JOIN (
                SELECT departure_id, SUM(quantity) AS total_qty
                FROM BookingDetails
                WHERE booking_id IN (SELECT booking_id FROM @ExpiredBookings)
                  AND service_category = 'TOUR'
                  AND departure_id IS NOT NULL
                GROUP BY departure_id
            ) bd ON td.departure_id = bd.departure_id;

            -- 2. Release held standalone Transport seats
            UPDATE s
            SET s.available_seats = s.available_seats + bd.total_qty,
                s.status = N'Available'
            FROM Schedules s
            INNER JOIN (
                SELECT schedule_id, SUM(quantity) AS total_qty
                FROM BookingDetails
                WHERE booking_id IN (SELECT booking_id FROM @ExpiredBookings)
                  AND service_category = 'TRANSPORT_TICKET'
                  AND schedule_id IS NOT NULL
                GROUP BY schedule_id
            ) bd ON s.schedule_id = bd.schedule_id;

            -- 3. Release held Promotion usage slots
            UPDATE pr
            SET pr.used_slots = CASE WHEN pr.used_slots - eb.promo_count < 0 THEN 0 ELSE pr.used_slots - eb.promo_count END
            FROM Promotions pr
            INNER JOIN (
                SELECT promotion_id, COUNT(*) AS promo_count
                FROM @ExpiredBookings
                WHERE promotion_id IS NOT NULL
                GROUP BY promotion_id
            ) eb ON pr.promotion_id = eb.promotion_id;

            -- 4. Update Payments status to EXPIRED
            UPDATE Payments
            SET payment_status = 'EXPIRED'
            WHERE booking_id IN (SELECT booking_id FROM @ExpiredBookings)
              AND payment_status = 'PENDING';

            -- 5. Update Bookings status to Cancelled / Payment Expired
            UPDATE Bookings
            SET booking_status = N'Cancelled',
                payment_status = N'Payment Expired'
            WHERE booking_id IN (SELECT booking_id FROM @ExpiredBookings);
        END

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END;
GO

-- 3.3. STORED PROCEDURE: Confirm successful payment & queue confirmation email
CREATE PROCEDURE sp_ConfirmPaymentSuccess
    @booking_code VARCHAR(30),
    @transaction_code VARCHAR(100),
    @gateway_response NVARCHAR(MAX) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        BEGIN TRANSACTION;

        DECLARE @booking_id INT,
                @user_id INT,
                @customer_name NVARCHAR(100),
                @customer_email VARCHAR(100),
                @total_amount DECIMAL(10, 2),
                @service_start_date DATE,
                @hold_expires_at DATETIME,
                @booking_status NVARCHAR(50);

        SELECT @booking_id = booking_id,
               @user_id = user_id,
               @customer_name = customer_name,
               @customer_email = customer_email,
               @total_amount = total_amount,
               @service_start_date = service_start_date,
               @hold_expires_at = hold_expires_at,
               @booking_status = booking_status
        FROM Bookings WITH (UPDLOCK)
        WHERE booking_code = @booking_code;

        IF @booking_id IS NULL
            THROW 50001, N'Booking code not found.', 1;

        IF @booking_status <> N'Temporary Hold' OR (@hold_expires_at IS NOT NULL AND @hold_expires_at < GETDATE())
            THROW 50002, N'The 5-minute hold period for this booking has expired and it was automatically cancelled.', 1;

        -- 1. Update Bookings to Paid & Confirmed
        UPDATE Bookings
        SET payment_status = N'Paid',
            booking_status = N'Confirmed',
            hold_expires_at = NULL
        WHERE booking_id = @booking_id;

        -- 2. Update Payments to SUCCESS
        UPDATE Payments
        SET payment_status = 'SUCCESS',
            transaction_code = @transaction_code,
            paid_at = GETDATE(),
            gateway_response = @gateway_response
        WHERE booking_id = @booking_id AND payment_status = 'PENDING';

        -- 3. Queue payment confirmation email in EmailLogs
        INSERT INTO EmailLogs (booking_id, user_id, email_type, recipient_email, subject, body_content, send_status)
        VALUES (
            @booking_id,
            @user_id,
            'PAYMENT_SUCCESS',
            @customer_email,
            N'[Karnel Travel] Payment Confirmation - Booking ' + @booking_code,
            N'<p>Hello <b>' + @customer_name + N'</b>,</p>'
            + N'<p><b>Karnel Travel Guide</b> has received your payment of <b>$'
            + CAST(@total_amount AS NVARCHAR(20)) + N' USD</b> for booking <b>' + @booking_code + N'</b>.</p>'
            + N'<p>Transaction ID: <b>' + ISNULL(@transaction_code, N'N/A') + N'</b><br/>'
            + N'Departure / Service Start Date: <b>' + CONVERT(NVARCHAR(10), @service_start_date, 103) + N'</b></p>'
            + N'<p>Thank you for choosing Karnel Travel!</p>',
            'PENDING'
        );

        -- 4. Create Mobile App notification (if the customer has an account)
        IF @user_id IS NOT NULL
        BEGIN
            INSERT INTO Notifications (user_id, title, message, notification_type, reference_id)
            VALUES (
                @user_id,
                N'Payment Successful for Booking ' + @booking_code,
                N'Your booking totaling $' + CAST(@total_amount AS NVARCHAR(20)) + N' USD has been confirmed.',
                'PAYMENT_SUCCESS',
                @booking_code
            );
        END

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END;
GO

-- 3.4. STORED PROCEDURE: Automatically queue 1-day pre-departure reminder emails & notifications
-- (Executed periodically daily/hourly by the system Background Job)
CREATE PROCEDURE sp_QueueDepartureReminderEmails
AS
BEGIN
    SET NOCOUNT ON;
    BEGIN TRY
        BEGIN TRANSACTION;

        DECLARE @Tomorrow DATE = DATEADD(DAY, 1, CAST(GETDATE() AS DATE));

        DECLARE @ReminderTargets TABLE (
            booking_id INT,
            booking_code VARCHAR(30),
            user_id INT,
            customer_name NVARCHAR(100),
            customer_email VARCHAR(100),
            service_start_date DATE
        );

        -- Fetch paid & confirmed bookings starting tomorrow that haven't received a reminder
        INSERT INTO @ReminderTargets (booking_id, booking_code, user_id, customer_name, customer_email, service_start_date)
        SELECT booking_id, booking_code, user_id, customer_name, customer_email, service_start_date
        FROM Bookings WITH (UPDLOCK, ROWLOCK)
        WHERE booking_status = N'Confirmed'
          AND payment_status = N'Paid'
          AND service_start_date = @Tomorrow
          AND reminder_sent = 0;

        IF EXISTS (SELECT 1 FROM @ReminderTargets)
        BEGIN
            -- 1. Queue departure reminder emails in EmailLogs
            INSERT INTO EmailLogs (booking_id, user_id, email_type, recipient_email, subject, body_content, send_status)
            SELECT
                booking_id,
                user_id,
                'DEPARTURE_REMINDER',
                customer_email,
                N'[Karnel Travel] Departure Reminder for Tomorrow - Booking ' + booking_code,
                N'<p>Hello <b>' + customer_name + N'</b>,</p>'
                + N'<p>There is only <b>1 day left</b> (on <b>' + CONVERT(NVARCHAR(10), service_start_date, 103)
                + N'</b>) until your trip under booking code <b>' + booking_code + N'</b> officially begins.</p>'
                + N'<p>Please prepare all necessary identification documents and arrive at the meeting point at least 30 minutes before departure.</p>'
                + N'<p>We wish you a wonderful and memorable journey!</p>',
                'PENDING'
            FROM @ReminderTargets;

            -- 2. Push reminder notifications to Mobile App for registered users
            INSERT INTO Notifications (user_id, title, message, notification_type, reference_id)
            SELECT
                user_id,
                N'Departure Reminder for Tomorrow (' + CONVERT(NVARCHAR(10), service_start_date, 103) + N')',
                N'Your trip for booking ' + booking_code + N' departs tomorrow. Please double-check your luggage and pickup point!',
                'DEPARTURE_REMINDER',
                booking_code
            FROM @ReminderTargets
            WHERE user_id IS NOT NULL;

            -- 3. Mark reminder as sent to prevent duplicate dispatches
            UPDATE Bookings
            SET reminder_sent = 1
            WHERE booking_id IN (SELECT booking_id FROM @ReminderTargets);
        END

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        THROW;
    END CATCH
END;
GO

-- 3.5. STORED PROCEDURE: Check available Hotel/Resort rooms for a given date range
CREATE PROCEDURE sp_GetAvailableRooms
    @provider_id INT,
    @check_in DATE,
    @check_out DATE
AS
BEGIN
    SET NOCOUNT ON;
    -- Release bookings expired over 5 minutes before calculating room availability
    EXEC sp_ReleaseExpiredBookings;

    SELECT
        si.item_id,
        si.item_name,
        si.description,
        si.capacity,
        si.base_price,
        si.total_quantity,
        ISNULL(booked.booked_rooms, 0) AS booked_rooms,
        (si.total_quantity - ISNULL(booked.booked_rooms, 0)) AS available_rooms
    FROM ServiceItems si
    LEFT JOIN (
        SELECT bd.service_item_id, SUM(bd.quantity) AS booked_rooms
        FROM BookingDetails bd
        INNER JOIN Bookings b ON bd.booking_id = b.booking_id
        WHERE bd.service_category = 'HOTEL_ROOM'
          AND b.booking_status NOT IN (N'Cancelled')
          AND bd.check_in_date < @check_out
          AND bd.check_out_date > @check_in
        GROUP BY bd.service_item_id
    ) booked ON si.item_id = booked.service_item_id
    WHERE si.provider_id = @provider_id
      AND si.is_active = 1;
END;
GO