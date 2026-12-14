		CREATE TYPE "public"."university_member_designation" AS ENUM('POINT_OF_CONTACT', 'PROFESSOR', 'STUDENT');--> statement-breakpoint
		CREATE TABLE "university_members" (
			"id" serial PRIMARY KEY NOT NULL,
			"university_id" integer NOT NULL,
			"user_id" integer NOT NULL,
			"designation" "university_member_designation" NOT NULL,
			"joined_at" timestamp DEFAULT now() NOT NULL
		);
		--> statement-breakpoint
		CREATE TABLE "teams" (
			"id" serial PRIMARY KEY NOT NULL,
			"university_id" integer NOT NULL,
			"team_name" varchar(150) NOT NULL,
			"description" text,
			"professor_id" integer NOT NULL,
			"created_at" timestamp DEFAULT now() NOT NULL
		);
		--> statement-breakpoint
		CREATE TABLE "team_members" (
			"id" serial PRIMARY KEY NOT NULL,
			"team_id" integer NOT NULL,
			"student_id" integer NOT NULL,
			"joined_at" timestamp DEFAULT now() NOT NULL
		);
		--> statement-breakpoint
		ALTER TABLE "university_members" ADD CONSTRAINT "university_members_university_id_universities_id_fk" FOREIGN KEY ("university_id") REFERENCES "public"."universities"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
		ALTER TABLE "university_members" ADD CONSTRAINT "university_members_user_id_users_id_fk" FOREIGN KEY ("user_id") REFERENCES "public"."users"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
		ALTER TABLE "teams" ADD CONSTRAINT "teams_university_id_universities_id_fk" FOREIGN KEY ("university_id") REFERENCES "public"."universities"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
		ALTER TABLE "teams" ADD CONSTRAINT "teams_professor_id_university_members_id_fk" FOREIGN KEY ("professor_id") REFERENCES "public"."university_members"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
		ALTER TABLE "team_members" ADD CONSTRAINT "team_members_team_id_teams_id_fk" FOREIGN KEY ("team_id") REFERENCES "public"."teams"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
		ALTER TABLE "team_members" ADD CONSTRAINT "team_members_student_id_university_members_id_fk" FOREIGN KEY ("student_id") REFERENCES "public"."university_members"("id") ON DELETE no action ON UPDATE no action;--> statement-breakpoint
		CREATE UNIQUE INDEX "university_members_user_unique" ON "university_members" USING btree ("user_id");--> statement-breakpoint
		CREATE UNIQUE INDEX "teams_college_name_unique" ON "teams" USING btree ("university_id","team_name");--> statement-breakpoint
		CREATE UNIQUE INDEX "team_members_student_unique" ON "team_members" USING btree ("student_id");