locals {
  # O projeto pode ser informado por ID (sem lookup) ou resolvido pelo nome.
  # Quando o projeto é criado no mesmo apply, passe depends_on no bloco module
  # para que o data source só seja lido depois da criação.
  project_id = var.project_id != null ? var.project_id : one(data.tfe_project.this[*].id)
}
