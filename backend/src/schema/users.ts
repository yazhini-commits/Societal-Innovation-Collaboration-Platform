import {
  pgTable,
  serial,
  varchar,
  timestamp,
  pgEnum,
} from "drizzle-orm/pg-core";

export const userRoleEnum = pgEnum("user_role", [
  "CITIZEN",
  "GOVERNMENT",
  "UNIVERSITY",
  "STARTUP_ORGANISATION",
  "ADMINISTRATOR",
]);

export const users = pgTable("users", {
  id: serial("id").primaryKey(),

  fullName: varchar("full_name", { length: 150 }).notNull(),

  email: varchar("email", { length: 255 }).notNull().unique(),

  passwordHash: varchar("password_hash", { length: 255 }).notNull(),

  mobileNumber: varchar("mobile_number", { length: 20 }),

  role: userRoleEnum("role").notNull(),

  isActive: varchar("is_active", { length: 10 }).notNull().default("ACTIVE"),

  createdAt: timestamp("created_at").defaultNow().notNull(),

  updatedAt: timestamp("updated_at").defaultNow().notNull(),
});
