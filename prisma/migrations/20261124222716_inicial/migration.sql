-- CreateTable
CREATE TABLE "Local" (
    "id" SERIAL NOT NULL,
    "nombre" TEXT NOT NULL,
    "ubicacion" TEXT NOT NULL,
    "horario" TEXT NOT NULL,
    "preparacion" TEXT NOT NULL,
    "calificacion" DOUBLE PRECISION NOT NULL,
    "cantidadCalificaciones" INTEGER NOT NULL DEFAULT 0,
    "abierto" BOOLEAN NOT NULL DEFAULT true,
    "imagen" TEXT NOT NULL,

    CONSTRAINT "Local_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Producto" (
    "id" SERIAL NOT NULL,
    "nombre" TEXT NOT NULL,
    "precio" DECIMAL(10,2) NOT NULL,
    "categoria" TEXT NOT NULL,
    "descripcion" TEXT NOT NULL,
    "imagen" TEXT NOT NULL,
    "tiempoPreparacion" INTEGER NOT NULL,
    "disponible" BOOLEAN NOT NULL DEFAULT true,
    "localId" INTEGER NOT NULL,

    CONSTRAINT "Producto_pkey" PRIMARY KEY ("id")
);

-- AddForeignKey
ALTER TABLE "Producto" ADD CONSTRAINT "Producto_localId_fkey" FOREIGN KEY ("localId") REFERENCES "Local"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
