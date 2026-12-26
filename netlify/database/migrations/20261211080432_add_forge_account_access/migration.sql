CREATE TABLE "forge_owner" (
	"key" text PRIMARY KEY,
	"identity_id" text NOT NULL
);
--> statement-breakpoint
ALTER TABLE "forge_staff" ADD COLUMN "role" text DEFAULT 'custom' NOT NULL;--> statement-breakpoint
ALTER TABLE "forge_staff" ADD COLUMN "write_pages" text[];--> statement-breakpoint
ALTER TABLE "forge_staff" ADD COLUMN "identity_id" text;--> statement-breakpoint
CREATE UNIQUE INDEX "forge_staff_identity_id" ON "forge_staff" ("identity_id");--> statement-breakpoint
INSERT INTO "forge_owner" ("key", "identity_id") VALUES ('workspace', '1e653f13-6afc-450f-a772-3a6187a9526c');
