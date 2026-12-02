-- CreateEnum
CREATE TYPE "CategoriaMei" AS ENUM ('GERAL', 'CAMINHONEIRO');

-- CreateEnum
CREATE TYPE "TipoReceita" AS ENUM ('PRODUTO', 'SERVIÇO');

-- CreateEnum
CREATE TYPE "TipoNota" AS ENUM ('NFE', 'NFSE');

-- CreateEnum
CREATE TYPE "StatusNota" AS ENUM ('RASCUNHO', 'EM_PROCESSAMENTO', 'AUTORIZADA', 'REJEITADA', 'CANCELADA');

-- CreateEnum
CREATE TYPE "PapelEmpresa" AS ENUM ('TITULAR', 'COLABORADOR');

-- CreateTable
CREATE TABLE "empresas" (
    "id" UUID NOT NULL,
    "cnpj" VARCHAR(14) NOT NULL,
    "nome" TEXT NOT NULL,
    "uf" VARCHAR(2) NOT NULL,
    "inicioAtividade" DATE NOT NULL,
    "categoria" "CategoriaMei" NOT NULL,

    CONSTRAINT "empresas_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "usuarios" (
    "id" UUID NOT NULL,
    "email" TEXT NOT NULL,

    CONSTRAINT "usuarios_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "usuarios_empresas" (
    "empresaId" UUID NOT NULL,
    "usuarioId" UUID NOT NULL,
    "pepel" "PapelEmpresa" NOT NULL,

    CONSTRAINT "usuarios_empresas_pkey" PRIMARY KEY ("empresaId","usuarioId")
);

-- CreateTable
CREATE TABLE "receitas" (
    "id" UUID NOT NULL,
    "empresaId" UUID NOT NULL,
    "TipoNota" "TipoReceita" NOT NULL,
    "descricao" TEXT NOT NULL,
    "valor" INTEGER NOT NULL,
    "dataReferencia" DATE NOT NULL,

    CONSTRAINT "receitas_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "notas_fiscais" (
    "id" UUID NOT NULL,
    "empresaId" UUID NOT NULL,
    "receitaId" UUID,
    "tipo" "TipoNota" NOT NULL,
    "status" "StatusNota" NOT NULL DEFAULT 'RASCUNHO',
    "referencia" TEXT NOT NULL,

    CONSTRAINT "notas_fiscais_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "regras_limite_mei" (
    "ano" INTEGER NOT NULL,
    "categoria" "CategoriaMei" NOT NULL,
    "tetoAnual" INTEGER NOT NULL,
    "valorPorMesAtividade" INTEGER NOT NULL,

    CONSTRAINT "regras_limite_mei_pkey" PRIMARY KEY ("ano","categoria")
);

-- CreateIndex
CREATE UNIQUE INDEX "empresas_cnpj_key" ON "empresas"("cnpj");

-- CreateIndex
CREATE UNIQUE INDEX "usuarios_email_key" ON "usuarios"("email");

-- CreateIndex
CREATE INDEX "usuarios_empresas_usuarioId_idx" ON "usuarios_empresas"("usuarioId");

-- CreateIndex
CREATE INDEX "receitas_empresaId_dataReferencia_idx" ON "receitas"("empresaId", "dataReferencia");

-- CreateIndex
CREATE UNIQUE INDEX "receitas_empresaId_id_key" ON "receitas"("empresaId", "id");

-- CreateIndex
CREATE UNIQUE INDEX "notas_fiscais_referencia_key" ON "notas_fiscais"("referencia");

-- CreateIndex
CREATE INDEX "notas_fiscais_empresaId_receitaId_idx" ON "notas_fiscais"("empresaId", "receitaId");

-- AddForeignKey
ALTER TABLE "usuarios_empresas" ADD CONSTRAINT "usuarios_empresas_empresaId_fkey" FOREIGN KEY ("empresaId") REFERENCES "empresas"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "usuarios_empresas" ADD CONSTRAINT "usuarios_empresas_usuarioId_fkey" FOREIGN KEY ("usuarioId") REFERENCES "usuarios"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "receitas" ADD CONSTRAINT "receitas_empresaId_fkey" FOREIGN KEY ("empresaId") REFERENCES "empresas"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "notas_fiscais" ADD CONSTRAINT "notas_fiscais_empresaId_fkey" FOREIGN KEY ("empresaId") REFERENCES "empresas"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "notas_fiscais" ADD CONSTRAINT "notas_fiscais_empresaId_receitaId_fkey" FOREIGN KEY ("empresaId", "receitaId") REFERENCES "receitas"("empresaId", "id") ON DELETE RESTRICT ON UPDATE CASCADE;
