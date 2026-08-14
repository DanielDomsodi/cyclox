-- CreateTable
CREATE TABLE "ActivityStream" (
    "id" SERIAL NOT NULL,
    "activityId" INTEGER NOT NULL,
    "type" TEXT NOT NULL,
    "data" BYTEA NOT NULL,
    "metadata" JSONB NOT NULL,
    "createdAt" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "ActivityStream_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ActivityZoneTime" (
    "id" SERIAL NOT NULL,
    "activityId" INTEGER NOT NULL,
    "type" TEXT NOT NULL,
    "zoneNumber" INTEGER NOT NULL,
    "seconds" INTEGER NOT NULL,
    "source" TEXT NOT NULL,

    CONSTRAINT "ActivityZoneTime_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ZoneSet" (
    "id" SERIAL NOT NULL,
    "userId" TEXT NOT NULL,
    "type" TEXT NOT NULL,
    "source" TEXT NOT NULL,
    "name" TEXT NOT NULL,
    "isDefault" BOOLEAN NOT NULL DEFAULT false,
    "createdAt" TIMESTAMPTZ(6) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMPTZ(6) NOT NULL,

    CONSTRAINT "ZoneSet_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Zone" (
    "id" SERIAL NOT NULL,
    "zoneSetId" INTEGER NOT NULL,
    "number" INTEGER NOT NULL,
    "min" INTEGER NOT NULL,
    "max" INTEGER NOT NULL,
    "color" TEXT,

    CONSTRAINT "Zone_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "ActivityStream_activityId_key" ON "ActivityStream"("activityId");

-- CreateIndex
CREATE INDEX "ActivityStream_activityId_type_idx" ON "ActivityStream"("activityId", "type");

-- CreateIndex
CREATE UNIQUE INDEX "ActivityZoneTime_activityId_type_zoneNumber_key" ON "ActivityZoneTime"("activityId", "type", "zoneNumber");

-- CreateIndex
CREATE UNIQUE INDEX "ZoneSet_userId_type_source_name_key" ON "ZoneSet"("userId", "type", "source", "name");

-- CreateIndex
CREATE UNIQUE INDEX "Zone_zoneSetId_number_key" ON "Zone"("zoneSetId", "number");

-- AddForeignKey
ALTER TABLE "ActivityStream" ADD CONSTRAINT "ActivityStream_activityId_fkey" FOREIGN KEY ("activityId") REFERENCES "Activity"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ActivityZoneTime" ADD CONSTRAINT "ActivityZoneTime_activityId_fkey" FOREIGN KEY ("activityId") REFERENCES "Activity"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "ZoneSet" ADD CONSTRAINT "ZoneSet_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Zone" ADD CONSTRAINT "Zone_zoneSetId_fkey" FOREIGN KEY ("zoneSetId") REFERENCES "ZoneSet"("id") ON DELETE CASCADE ON UPDATE CASCADE;
