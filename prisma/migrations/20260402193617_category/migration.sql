/*
  Warnings:

  - Changed the type of `condition` on the `Stuff` table. No cast exists, the column would be dropped and recreated, which cannot be done if there is data, since the column is required.

*/
-- CreateEnum
CREATE TYPE "Category" AS ENUM ('Food', 'Sporting_Goods', 'Electronics', 'Other');

-- AlterTable
ALTER TABLE "Stuff" ADD COLUMN     "category" "Category" NOT NULL DEFAULT 'Other',
DROP COLUMN "condition",
ADD COLUMN     "condition" TEXT NOT NULL;

-- DropEnum
DROP TYPE "Condition";
