-- Normalized array: preview_section_preview_kicker_paar_array.data
CREATE TABLE "cfbd"."link_preview_section_preview_kicker_paar_array_data" (
  "parent_row_id" BIGINT NOT NULL,
  "collection_position" INTEGER NOT NULL,
  "target_row_id" BIGINT NOT NULL,
  CONSTRAINT "pk_link_preview_section_preview_kicker_paar_array_data_0000055f" PRIMARY KEY ("parent_row_id", "collection_position")
);
