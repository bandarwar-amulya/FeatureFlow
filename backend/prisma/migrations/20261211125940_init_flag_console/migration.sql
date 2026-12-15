-- CreateEnum
CREATE TYPE "FlagType" AS ENUM ('BOOLEAN', 'MULTIVARIATE');

-- CreateEnum
CREATE TYPE "RuleOperator" AS ENUM ('EQUALS', 'CONTAINS', 'IN');

-- CreateEnum
CREATE TYPE "AuditAction" AS ENUM ('FLAG_CREATED', 'FLAG_UPDATED', 'FLAG_DELETED', 'CONFIG_UPDATED', 'FLAG_TOGGLED', 'RULE_CREATED', 'RULE_UPDATED', 'RULE_DELETED', 'OVERRIDE_CREATED', 'OVERRIDE_DELETED');

-- CreateTable
CREATE TABLE "Flag" (
    "id" TEXT NOT NULL,
    "key" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "description" TEXT NOT NULL DEFAULT '',
    "type" "FlagType" NOT NULL DEFAULT 'BOOLEAN',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Flag_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Environment" (
    "id" TEXT NOT NULL,
    "name" TEXT NOT NULL,

    CONSTRAINT "Environment_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "FlagConfig" (
    "id" TEXT NOT NULL,
    "flagId" TEXT NOT NULL,
    "environmentId" TEXT NOT NULL,
    "isEnabled" BOOLEAN NOT NULL DEFAULT false,
    "rolloutPct" INTEGER NOT NULL DEFAULT 0,

    CONSTRAINT "FlagConfig_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Rule" (
    "id" TEXT NOT NULL,
    "flagConfigId" TEXT NOT NULL,
    "attribute" TEXT NOT NULL,
    "operator" "RuleOperator" NOT NULL,
    "value" TEXT NOT NULL,

    CONSTRAINT "Rule_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Override" (
    "id" TEXT NOT NULL,
    "flagConfigId" TEXT NOT NULL,
    "identifier" TEXT NOT NULL,
    "variant" TEXT NOT NULL,

    CONSTRAINT "Override_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "AuditEvent" (
    "id" TEXT NOT NULL,
    "flagId" TEXT,
    "actorEmail" TEXT NOT NULL,
    "action" "AuditAction" NOT NULL,
    "diffJson" JSONB NOT NULL,
    "timestamp" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "AuditEvent_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "Flag_key_key" ON "Flag"("key");

-- CreateIndex
CREATE INDEX "Flag_createdAt_idx" ON "Flag"("createdAt");

-- CreateIndex
CREATE UNIQUE INDEX "Environment_name_key" ON "Environment"("name");

-- CreateIndex
CREATE INDEX "FlagConfig_flagId_idx" ON "FlagConfig"("flagId");

-- CreateIndex
CREATE INDEX "FlagConfig_environmentId_idx" ON "FlagConfig"("environmentId");

-- CreateIndex
CREATE UNIQUE INDEX "FlagConfig_flagId_environmentId_key" ON "FlagConfig"("flagId", "environmentId");

-- CreateIndex
CREATE INDEX "Rule_flagConfigId_idx" ON "Rule"("flagConfigId");

-- CreateIndex
CREATE INDEX "Override_flagConfigId_idx" ON "Override"("flagConfigId");

-- CreateIndex
CREATE UNIQUE INDEX "Override_flagConfigId_identifier_key" ON "Override"("flagConfigId", "identifier");

-- CreateIndex
CREATE INDEX "AuditEvent_flagId_timestamp_idx" ON "AuditEvent"("flagId", "timestamp");

-- CreateIndex
CREATE INDEX "AuditEvent_timestamp_idx" ON "AuditEvent"("timestamp");

-- AddForeignKey
ALTER TABLE "FlagConfig" ADD CONSTRAINT "FlagConfig_flagId_fkey" FOREIGN KEY ("flagId") REFERENCES "Flag"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "FlagConfig" ADD CONSTRAINT "FlagConfig_environmentId_fkey" FOREIGN KEY ("environmentId") REFERENCES "Environment"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Rule" ADD CONSTRAINT "Rule_flagConfigId_fkey" FOREIGN KEY ("flagConfigId") REFERENCES "FlagConfig"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Override" ADD CONSTRAINT "Override_flagConfigId_fkey" FOREIGN KEY ("flagConfigId") REFERENCES "FlagConfig"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AuditEvent" ADD CONSTRAINT "AuditEvent_flagId_fkey" FOREIGN KEY ("flagId") REFERENCES "Flag"("id") ON DELETE SET NULL ON UPDATE CASCADE;
