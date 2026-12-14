import {
  pgTable,
  serial,
  integer,
  varchar,
  text,
  timestamp,
  uniqueIndex,
} from "drizzle-orm/pg-core";

import { universities } from "./universities.js";
import { universityMembers } from "./university_members.js";

export const teams = pgTable(
  "teams",
  {
    id: serial("id").primaryKey(),

    universityId: integer("university_id")
      .notNull()
      .references(() => universities.id),

    teamName: varchar("team_name", { length: 150 }).notNull(),

    description: text("description"),

    professorId: integer("professor_id")
      .notNull()
      .references(() => universityMembers.id),

    createdAt: timestamp("created_at").defaultNow().notNull(),
  },
  (table) => [
    uniqueIndex("teams_college_name_unique").on(
      table.universityId,
      table.teamName,
    ),
  ],
);
