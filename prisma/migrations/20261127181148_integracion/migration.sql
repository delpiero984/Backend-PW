/*
  Warnings:

  - You are about to drop the `Local` table. If the table is not empty, all the data it contains will be lost.

*/
-- CreateEnum
CREATE TYPE "Sede" AS ENUM ('monterrico', 'surco');

-- DropForeignKey
ALTER TABLE "Carrito" DROP CONSTRAINT "Carrito_localId_fkey";

-- DropForeignKey
ALTER TABLE "Producto" DROP CONSTRAINT "Producto_localId_fkey";

-- DropTable
DROP TABLE "Local";

-- CreateTable
CREATE TABLE "usuarios" (
    "id" SERIAL NOT NULL,
    "nombres" VARCHAR(50) NOT NULL,
    "apellidos" VARCHAR(50) NOT NULL,
    "correo" VARCHAR(50) NOT NULL,
    "telefono" CHAR(9) NOT NULL,
    "contrasena" VARCHAR(255) NOT NULL,

    CONSTRAINT "usuarios_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "locales" (
    "id" SERIAL NOT NULL,
    "nombre" VARCHAR(50) NOT NULL,
    "ruc" CHAR(11) NOT NULL,
    "sede" "Sede" NOT NULL,
    "ubicacion" VARCHAR(200) NOT NULL,
    "correo" VARCHAR(150) NOT NULL,
    "telefono" CHAR(9) NOT NULL,
    "contrasena" VARCHAR(50) NOT NULL,
    "horario" TEXT NOT NULL DEFAULT '',
    "preparacion" TEXT NOT NULL DEFAULT '',
    "calificacion" DOUBLE PRECISION NOT NULL DEFAULT 0,
    "cantidadCalificaciones" INTEGER NOT NULL DEFAULT 0,
    "abierto" BOOLEAN NOT NULL DEFAULT false,
    "imagen" TEXT NOT NULL DEFAULT '',

    CONSTRAINT "locales_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "usuarios_correo_key" ON "usuarios"("correo");

-- CreateIndex
CREATE UNIQUE INDEX "usuarios_telefono_key" ON "usuarios"("telefono");

-- CreateIndex
CREATE UNIQUE INDEX "locales_nombre_key" ON "locales"("nombre");

-- CreateIndex
CREATE UNIQUE INDEX "locales_ruc_key" ON "locales"("ruc");

-- CreateIndex
CREATE UNIQUE INDEX "locales_correo_key" ON "locales"("correo");

-- AddForeignKey
ALTER TABLE "Producto" ADD CONSTRAINT "Producto_localId_fkey" FOREIGN KEY ("localId") REFERENCES "locales"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Carrito" ADD CONSTRAINT "Carrito_usuarioId_fkey" FOREIGN KEY ("usuarioId") REFERENCES "usuarios"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Carrito" ADD CONSTRAINT "Carrito_localId_fkey" FOREIGN KEY ("localId") REFERENCES "locales"("id") ON DELETE SET NULL ON UPDATE CASCADE;
