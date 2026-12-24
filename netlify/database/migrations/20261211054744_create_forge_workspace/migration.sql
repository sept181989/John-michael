CREATE TABLE "forge_documents" (
	"key" text PRIMARY KEY,
	"raw" text,
	"revision" integer DEFAULT 1 NOT NULL
);
--> statement-breakpoint
CREATE TABLE "forge_records" (
	"collection" text,
	"id" text,
	"data" jsonb NOT NULL,
	"modified_at" timestamp with time zone DEFAULT now() NOT NULL,
	CONSTRAINT "forge_records_pkey" PRIMARY KEY("collection","id")
);
--> statement-breakpoint
CREATE TABLE "forge_staff" (
	"email" text PRIMARY KEY,
	"pages" text[] NOT NULL,
	"finance_role" text DEFAULT 'viewer' NOT NULL
);
