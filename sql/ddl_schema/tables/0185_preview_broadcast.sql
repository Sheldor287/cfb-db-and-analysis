-- Source: PreviewBroadcast
CREATE TABLE "cfbd"."preview_broadcast" (
  "cfbd_id" BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  "media_type" TEXT NOT NULL,
  "outlet" TEXT NOT NULL,
  CONSTRAINT "ck_preview_broadcast_media_type_enum" CHECK ("media_type" IN ('tv', 'radio', 'web', 'ppv', 'mobile'))
);
