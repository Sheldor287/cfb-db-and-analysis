-- Source: derived:SelectedOdds.providerId+provider
CREATE TABLE "cfbd"."provider" (
  "provider_id" INTEGER NOT NULL,
  "name" TEXT NOT NULL,
  CONSTRAINT "ck_provider_name_enum" CHECK ("name" IN ('DraftKings', 'Bovada')),
  CONSTRAINT "pk_provider_provider_id" PRIMARY KEY ("provider_id")
);
