-- CreateTable
CREATE TABLE "GrupoOpcion" (
    "id" SERIAL NOT NULL,
    "nombre" TEXT NOT NULL,
    "obligatorio" BOOLEAN NOT NULL,
    "multiple" BOOLEAN NOT NULL,
    "productoId" INTEGER NOT NULL,

    CONSTRAINT "GrupoOpcion_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Opcion" (
    "id" SERIAL NOT NULL,
    "nombre" TEXT NOT NULL,
    "precio" DECIMAL(10,2) NOT NULL,
    "grupoId" INTEGER NOT NULL,

    CONSTRAINT "Opcion_pkey" PRIMARY KEY ("id")
);

-- AddForeignKey
ALTER TABLE "GrupoOpcion" ADD CONSTRAINT "GrupoOpcion_productoId_fkey" FOREIGN KEY ("productoId") REFERENCES "Producto"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Opcion" ADD CONSTRAINT "Opcion_grupoId_fkey" FOREIGN KEY ("grupoId") REFERENCES "GrupoOpcion"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
