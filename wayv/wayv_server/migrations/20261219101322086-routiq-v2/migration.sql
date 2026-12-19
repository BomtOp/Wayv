BEGIN;

--
-- ACTION ALTER TABLE
--
ALTER TABLE "commuter_profile" ADD COLUMN "hasStreakFreeze" boolean NOT NULL DEFAULT false;
--
-- ACTION CREATE TABLE
--
CREATE TABLE "ride_chat_message" (
    "id" bigserial PRIMARY KEY,
    "rideGroupId" bigint NOT NULL,
    "senderUserKey" text NOT NULL,
    "senderName" text NOT NULL,
    "text" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Indexes
CREATE INDEX "ride_chat_group_idx" ON "ride_chat_message" USING btree ("rideGroupId");

--
-- ACTION ALTER TABLE
--
ALTER TABLE "ride_group_record" ADD COLUMN "confirmDeadlineAt" timestamp without time zone;

--
-- MIGRATION VERSION FOR wayv
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('wayv', '20261219101322086-routiq-v2', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219101322086-routiq-v2', "timestamp" = now();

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
