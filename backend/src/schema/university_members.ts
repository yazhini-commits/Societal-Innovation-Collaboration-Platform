import {
  pgTable,
  serial,
  integer,
  timestamp,
  pgEnum,
  uniqueIndex,
} from "drizzle-orm/pg-core";

import { users } from "./users.js";
import { universities } from "./universities.js";

// Designations within a registered college
export const universityMemberDesignationEnum = pgEnum(
  "university_member_designation",
  ["POINT_OF_CONTACT", "PROFESSOR", "STUDENT"],
);

export const universityMembers = pgTable(
  "university_members",
  {
    id: serial("id").primaryKey(),

    universityId: integer("university_id")
      .notNull()
      .references(() => universities.id),

    userId: integer("user_id")
      .notNull()
      .references(() => users.id),

    designation: universityMemberDesignationEnum("designation").notNull(),

    joinedAt: timestamp("joined_at").defaultNow().notNull(),
  },
  (table) => [uniqueIndex("university_members_user_unique").on(table.userId)],
);
