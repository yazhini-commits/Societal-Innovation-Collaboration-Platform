import {
  pgTable,
  serial,
  varchar,
  text,
  integer,
  timestamp,
  pgEnum,
} from "drizzle-orm/pg-core";

import { users } from "./users.js";

export const universityStatusEnum = pgEnum("university_status", [
  "PENDING",
  "APPROVED",
  "REJECTED",
]);

export const universities = pgTable("universities", {
  id: serial("id").primaryKey(),

  collegeName: varchar("college_name", {
    length: 255,
  }).notNull(),

  collegeAddress: text("college_address").notNull(),

  affiliationDetails: text("affiliation_details").notNull(),

  pocUserId: integer("poc_user_id")
    .notNull()
    .references(() => users.id),

  status: universityStatusEnum("status").notNull().default("PENDING"),

  submittedAt: timestamp("submitted_at").defaultNow().notNull(),

  reviewedAt: timestamp("reviewed_at"),

  reviewedBy: integer("reviewed_by").references(() => users.id),

  rejectionReason: text("rejection_reason"),
});
