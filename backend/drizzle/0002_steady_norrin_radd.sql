DROP INDEX "team_members_student_unique";--> statement-breakpoint
CREATE UNIQUE INDEX "team_members_student_unique" ON "team_members" USING btree ("team_id","student_id");