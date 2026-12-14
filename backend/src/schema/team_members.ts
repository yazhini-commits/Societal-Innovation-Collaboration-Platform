import {
  pgTable,
  serial,
  integer,
  timestamp,
  uniqueIndex,
} from "drizzle-orm/pg-core";

import { teams } from "./teams.js";
import { universityMembers } from "./university_members.js";

export const teamMembers = pgTable(
  "team_members",
  {
    id: serial("id").primaryKey(),

    teamId: integer("team_id")
      .notNull()
      .references(() => teams.id),

    studentId: integer("student_id")
      .notNull()
      .references(() => universityMembers.id),

    joinedAt: timestamp("joined_at").defaultNow().notNull(),
  },
  (table) => [
    uniqueIndex("team_members_student_unique").on(
      table.teamId,
      table.studentId,
    ),
  ],
);
