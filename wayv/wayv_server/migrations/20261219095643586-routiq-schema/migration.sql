BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "app_notification_record" (
    "id" bigserial PRIMARY KEY,
    "userKey" text NOT NULL,
    "iconKey" text NOT NULL,
    "title" text NOT NULL,
    "body" text NOT NULL,
    "read" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "app_notification_user_idx" ON "app_notification_record" USING btree ("userKey");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "community" (
    "id" bigserial PRIMARY KEY,
    "slug" text NOT NULL,
    "name" text NOT NULL,
    "allowedDomainsCsv" text NOT NULL,
    "monthlyRideGoal" bigint NOT NULL DEFAULT 2000,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "community__slug__unique_idx" ON "community" USING btree ("slug");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "community_announcement" (
    "id" bigserial PRIMARY KEY,
    "communitySlug" text NOT NULL,
    "title" text NOT NULL,
    "body" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "community_announcement_slug_idx" ON "community_announcement" USING btree ("communitySlug");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "commute_preference" (
    "id" bigserial PRIMARY KEY,
    "userKey" text NOT NULL,
    "pickupPlaceId" text NOT NULL,
    "dropPlaceId" text NOT NULL,
    "earliestMin" bigint NOT NULL,
    "latestMin" bigint NOT NULL,
    "recurringDaysCsv" text NOT NULL DEFAULT '1,2,3,4,5'::text,
    "vehicle" text NOT NULL DEFAULT 'car'::text,
    "maxWalkMeters" double precision NOT NULL DEFAULT 400.0,
    "womenOnly" boolean NOT NULL DEFAULT false,
    "updatedAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "commute_preference__userKey__unique_idx" ON "commute_preference" USING btree ("userKey");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "commuter_profile" (
    "id" bigserial PRIMARY KEY,
    "userKey" text NOT NULL,
    "name" text NOT NULL,
    "initials" text NOT NULL,
    "headline" text NOT NULL,
    "gender" text NOT NULL DEFAULT 'undisclosed'::text,
    "communitySlug" text,
    "communityEmail" text,
    "communityVerified" boolean NOT NULL DEFAULT false,
    "vehicle" text,
    "plate" text,
    "upiId" text,
    "kmPerLitre" double precision NOT NULL DEFAULT 16.0,
    "ratingSum" bigint NOT NULL DEFAULT 47,
    "ratingCount" bigint NOT NULL DEFAULT 10,
    "ridesShared" bigint NOT NULL DEFAULT 0,
    "points" bigint NOT NULL DEFAULT 0,
    "streakDays" bigint NOT NULL DEFAULT 0,
    "sharedKm" double precision NOT NULL DEFAULT 0.0,
    "savedRupees" bigint NOT NULL DEFAULT 0,
    "ridesThisWeek" bigint NOT NULL DEFAULT 0,
    "referralCode" text NOT NULL,
    "isAmbassador" boolean NOT NULL DEFAULT false,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE UNIQUE INDEX "commuter_profile__userKey__unique_idx" ON "commuter_profile" USING btree ("userKey");
CREATE INDEX "commuter_profile_community_idx" ON "commuter_profile" USING btree ("communitySlug");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "driver_offer_record" (
    "id" bigserial PRIMARY KEY,
    "offerKey" text NOT NULL,
    "driverUserKey" text NOT NULL,
    "driverName" text NOT NULL,
    "originLat" double precision NOT NULL,
    "originLng" double precision NOT NULL,
    "destLat" double precision NOT NULL,
    "destLng" double precision NOT NULL,
    "departureAt" timestamp without time zone NOT NULL,
    "seats" bigint NOT NULL,
    "vehicle" text NOT NULL DEFAULT 'car'::text,
    "maxDetourMin" bigint NOT NULL DEFAULT 10,
    "gender" text NOT NULL DEFAULT 'undisclosed'::text,
    "womenOnly" boolean NOT NULL DEFAULT false,
    "recurringDaysCsv" text NOT NULL DEFAULT '1,2,3,4,5'::text,
    "kmPerLitre" double precision NOT NULL DEFAULT 16.0,
    "communitySlug" text,
    "active" boolean NOT NULL DEFAULT true
);

-- Indexes
CREATE UNIQUE INDEX "driver_offer_record__offerKey__unique_idx" ON "driver_offer_record" USING btree ("offerKey");
CREATE INDEX "driver_offer_driver_idx" ON "driver_offer_record" USING btree ("driverUserKey");
CREATE INDEX "driver_offer_active_idx" ON "driver_offer_record" USING btree ("active");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "payment_record" (
    "id" bigserial PRIMARY KEY,
    "rideGroupId" bigint,
    "payerUserKey" text NOT NULL,
    "payeeUserKey" text NOT NULL,
    "payeeName" text NOT NULL,
    "payeeUpiId" text,
    "rideLabel" text NOT NULL,
    "amount" bigint NOT NULL,
    "status" text NOT NULL DEFAULT 'pending'::text,
    "disputeReason" text,
    "adjustmentNote" text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "payment_payer_idx" ON "payment_record" USING btree ("payerUserKey");
CREATE INDEX "payment_group_idx" ON "payment_record" USING btree ("rideGroupId");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "referral_record" (
    "id" bigserial PRIMARY KEY,
    "referrerUserKey" text NOT NULL,
    "refereeUserKey" text NOT NULL,
    "code" text NOT NULL,
    "completedFirstRide" boolean NOT NULL DEFAULT false,
    "pointsAwarded" bigint NOT NULL DEFAULT 0,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "referral_referrer_idx" ON "referral_record" USING btree ("referrerUserKey");
CREATE INDEX "referral_referee_idx" ON "referral_record" USING btree ("refereeUserKey");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "reliability_event_record" (
    "id" bigserial PRIMARY KEY,
    "userKey" text NOT NULL,
    "rideGroupId" bigint,
    "eventType" text NOT NULL,
    "occurredAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE INDEX "reliability_user_idx" ON "reliability_event_record" USING btree ("userKey");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "reward_redemption_record" (
    "id" bigserial PRIMARY KEY,
    "userKey" text NOT NULL,
    "rewardTitle" text NOT NULL,
    "pointsSpent" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "reward_redemption_user_idx" ON "reward_redemption_record" USING btree ("userKey");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "ride_group_record" (
    "id" bigserial PRIMARY KEY,
    "offerKey" text NOT NULL,
    "driverUserKey" text NOT NULL,
    "stage" text NOT NULL DEFAULT 'confirmed'::text,
    "rideCode" text NOT NULL DEFAULT '4821'::text,
    "departureAt" timestamp without time zone NOT NULL,
    "originLat" double precision NOT NULL,
    "originLng" double precision NOT NULL,
    "destLat" double precision NOT NULL,
    "destLng" double precision NOT NULL,
    "tolls" double precision NOT NULL DEFAULT 0.0,
    "parking" double precision NOT NULL DEFAULT 30.0,
    "totalKm" double precision NOT NULL DEFAULT 0.0,
    "litres" double precision NOT NULL DEFAULT 0.0,
    "fuelRupees" bigint NOT NULL DEFAULT 0,
    "totalRupees" bigint NOT NULL DEFAULT 0,
    "driverShareRupees" bigint NOT NULL DEFAULT 0,
    "standbyCount" bigint NOT NULL DEFAULT 0,
    "recurringDaysCsv" text NOT NULL DEFAULT ''::text,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "ride_group_driver_idx" ON "ride_group_record" USING btree ("driverUserKey");
CREATE INDEX "ride_group_stage_idx" ON "ride_group_record" USING btree ("stage");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "ride_member_record" (
    "id" bigserial PRIMARY KEY,
    "rideGroupId" bigint NOT NULL,
    "riderUserKey" text NOT NULL,
    "riderName" text NOT NULL,
    "pickupLat" double precision NOT NULL,
    "pickupLng" double precision NOT NULL,
    "dropLat" double precision NOT NULL,
    "dropLng" double precision NOT NULL,
    "pickupEta" timestamp without time zone NOT NULL,
    "inCarKm" double precision NOT NULL DEFAULT 0.0,
    "sharedRupees" bigint NOT NULL DEFAULT 0,
    "detourRupees" bigint NOT NULL DEFAULT 0,
    "totalRupees" bigint NOT NULL DEFAULT 0,
    "committed" boolean NOT NULL DEFAULT false,
    "noShow" boolean NOT NULL DEFAULT false,
    "ratingGiven" bigint
);

-- Indexes
CREATE INDEX "ride_member_group_idx" ON "ride_member_record" USING btree ("rideGroupId");
CREATE INDEX "ride_member_rider_idx" ON "ride_member_record" USING btree ("riderUserKey");


--
-- MIGRATION VERSION FOR wayv
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('wayv', '20261219095643586-routiq-schema', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219095643586-routiq-schema', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
