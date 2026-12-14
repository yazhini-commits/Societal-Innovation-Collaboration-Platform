CREATE TYPE "public"."user_role" AS ENUM('CITIZEN', 'GOVERNMENT', 'UNIVERSITY', 'STARTUP_ORGANISATION', 'ADMINISTRATOR');--> statement-breakpoint
CREATE TYPE "public"."university_status" AS ENUM('PENDING', 'APPROVED', 'REJECTED');--> statement-breakpoint
CREATE TABLE "users" (
	"id" serial PRIMARY KEY NOT NULL,
	"full_name" varchar(150) NOT NULL,
	"email" varchar(255) NOT NULL,
	"password_hash" varchar(255) NOT NULL,
	"mobile_number" varchar(20),
	"role" "user_role" NOT NULL,
	"is_active" varchar(10) DEFAULT 'ACTIVE' NOT NULL,
	"created_at" timestamp DEFAULT now() NOT NULL,
	"updated_at" timestamp DEFAULT now() NOT NULL,
	CONSTRAINT "users_email_unique" UNIQUE("email")
);
--> statement-breakpoint
CREATE TABLE "universities" (
	"id" serial PRIMARY KEY NOT NULL,
	"college_name" varchar(255) NOT NULL,
	"college_address" text NOT NULL,
	"affiliation_details" text NOT NULL,
	"poc_user_id" integer NOT NULL,
	"status" "university_status" DEFAULT 'PENDING' NOT NULL,
	"submitted_at" timestamp DEFAULT now() NOT NULL,
	"reviewed_at" timestamp,
	"reviewed_by" integer,
	"rejection_reason" text
);
--> statement-breakpoint
ALTER TABLE "universities" ADD CONSTRAINT "universities_poc_user_id_users_id_fk" FOREIGN KEY ("poc_user_id") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
ALTER TABLE "universities" ADD CONSTRAINT "universities_reviewed_by_users_id_fk" FOREIGN KEY ("reviewed_by") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;