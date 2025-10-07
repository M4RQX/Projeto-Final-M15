# Projeto-Final-M1
#Informações do Aluno
Nome: Emanuel

Turma: 3ºPTGPSI

Ano Letivo: 2025-2026

Professor: Ana Almeida

#Cenário Escolhido
Agência de Viagens

#Descrição do Projeto
Sistema de gestão para uma agência de viagens que permite gerir clientes, reservas, voos, hotéis, destinos e pagamentos.

#Estrutura da Base de Dados
Entidades Principais:
Cliente

Reserva

Pagamento

Voo

Hotel

Destino

Pacote

#Relacionamentos:
Cliente (1) → (N) Reserva

Reserva (1) → (1) Pagamento

Reserva (1) → (N) Voo (através de Reserva_Voo)

Reserva (1) → (N) Hotel (através de Reserva_Hotel)

#Ficheiros do Projeto
DER - Diagrama Entidade-Relacionamento

Normalizacao - Processo de normalização até 3FN

Prints - Execução no MySQL
