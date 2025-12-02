# 🏨 Sistema de Gestão de Hospedagem

Sistema de banco de dados completo para gerenciamento de hospedagem (hostel/hotel) com controle de reservas, hóspedes, quartos, serviços e pagamentos.

## 📋 Índice

- [Estrutura do Projeto](#estrutura-do-projeto)
- [Estrutura do Banco de Dados](#estrutura-do-banco-de-dados)
- [Scripts SQL](#scripts-sql)
- [Como Executar](#como-executar)
- [Funcionalidades](#funcionalidades)

## 📁 Estrutura do Projeto

```
├── sql/
│   ├── 1.create_db.sql    # Criação da base de dados
│   ├── 2.initi_db.sql     # Criação das tabelas
│   ├── 3.inserts.sql      # Inserção de dados mock
│   ├── 4.selects.sql      # Consultas de análise
│   └── 5.alters.sql       # Updates e deletes
└── README.md
```

## 🗄️ Estrutura do Banco de Dados

### Tabelas Principais

#### 1. **guest** (Hóspedes)
Armazena informações dos hóspedes do estabelecimento.
- `id_guest` - Identificador único
- `name` - Nome completo
- `cpf` - CPF do hóspede
- `telephone` - Telefone de contato
- `email` - Email
- `birth_date` - Data de nascimento

#### 2. **employee** (Funcionários)
Registra os funcionários do estabelecimento.
- `id_employee` - Identificador único
- `name` - Nome completo
- `position` - Cargo (Recepcionista, Gerente, Camareira, etc.)

#### 3. **bedroom** (Quartos)
Cadastro dos quartos disponíveis.
- `id_bedroom` - Identificador único
- `type` - Tipo do quarto (Individual, Duplo, Suíte, Dormitório, etc.)
- `status` - Status atual (Disponível, Ocupado, Manutenção)

#### 4. **bed** (Camas)
Controle individual de cada cama dentro dos quartos.
- `id_bed` - Identificador único
- `id_bedroom` - Referência ao quarto
- `identification` - Identificação da cama (ex: Cama 101-A)
- `status` - Status (Disponível, Ocupada, Manutenção)

#### 5. **booking** (Reservas)
Gerenciamento de reservas dos hóspedes.
- `id_booking` - Identificador único
- `id_guest` - Referência ao hóspede
- `data_reserva` - Data e hora da reserva
- `status` - Status (Confirmada, Check-in realizado, Check-out realizado, Cancelada)

#### 6. **bed_booking** (Relação Cama-Reserva)
Vincula camas específicas às reservas.
- `id_bed_booking` - Identificador único
- `id_bed` - Referência à cama
- `id_booking` - Referência à reserva
- `diary_value` - Valor da diária
- `number_of_nights` - Número de noites

#### 7. **services** (Serviços)
Catálogo de serviços oferecidos.
- `id_service` - Identificador único
- `description` - Descrição do serviço
- `value` - Valor unitário

#### 8. **consume_service** (Consumo de Serviços)
Registro de serviços consumidos por reserva.
- `id_consume_service` - Identificador único
- `id_booking` - Referência à reserva
- `id_service` - Referência ao serviço
- `quantity` - Quantidade consumida
- `total_value` - Valor total

#### 9. **checkin** (Check-in)
Registro de check-ins realizados.
- `id_checkin` - Identificador único
- `id_employee` - Funcionário que realizou
- `id_booking` - Referência à reserva
- `date_time_checkin` - Data e hora do check-in

#### 10. **checkout** (Check-out)
Registro de check-outs realizados.
- `id_checkout` - Identificador único
- `id_employee` - Funcionário que realizou
- `id_booking` - Referência à reserva
- `date_time_checkout` - Data e hora do check-out

#### 11. **payment** (Pagamentos)
Controle de pagamentos das reservas.
- `id_payment` - Identificador único
- `id_booking` - Referência à reserva
- `total_value` - Valor total pago
- `method` - Método de pagamento (PIX, Cartão de crédito, Dinheiro, etc.)
- `payment_date` - Data e hora do pagamento

### Diagrama de Relacionamentos

```
guest (1) ─────< (N) booking (N) >───── (1) bed
                      │                    │
                      │                    │
                      ├─< consume_service >─ services
                      │
                      ├─< checkin >─ employee
                      │
                      ├─< checkout >─ employee
                      │
                      └─< payment
```

## 📜 Scripts SQL

### 1. `1.create_db.sql` - Criação da Base de Dados
Cria a base de dados `hospedagem` com encoding UTF-8 para suporte completo a caracteres especiais.

```sql
CREATE DATABASE IF NOT EXISTS hospedagem
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;
```

### 2. `2.initi_db.sql` - Criação das Tabelas
Define a estrutura completa do banco de dados com todas as tabelas e relacionamentos (foreign keys).

**Características:**
- 11 tabelas inter-relacionadas
- Chaves primárias com AUTO_INCREMENT
- Chaves estrangeiras para integridade referencial
- Tipos de dados apropriados (VARCHAR, INT, DECIMAL, DATE, DATETIME)

### 3. `3.inserts.sql` - Dados Mock
Popula o banco com dados de exemplo em português brasileiro.

**Dados incluídos:**
- 10 hóspedes com dados brasileiros (CPF, telefones, emails)
- 7 funcionários com diferentes cargos
- 10 quartos de diversos tipos
- 32 camas distribuídas nos quartos
- 10 reservas com diferentes status
- 12 serviços disponíveis
- Consumos, check-ins, check-outs e pagamentos

### 4. `4.selects.sql` - Consultas de Análise
Contém 5 consultas SELECT avançadas para análise de dados.

**Consultas disponíveis:**

1. **Top 5 Hóspedes que Mais Gastaram**
   - JOINs entre guest, booking e payment
   - Ordenação por valor total
   - Limitado a 5 resultados

2. **Relatório de Ocupação de Quartos**
   - Agregação com GROUP BY
   - Cálculo de percentual de ocupação
   - Estatísticas de camas ocupadas/disponíveis

3. **Ranking dos Serviços Mais Consumidos**
   - Análise de receita por serviço
   - Filtro com HAVING
   - Top 10 serviços

4. **Histórico Completo de Reservas**
   - Múltiplos JOINs (INNER e LEFT)
   - Informações de check-in/check-out
   - Dados de funcionários e pagamentos

5. **Análise de Desempenho dos Funcionários**
   - Contagem de atendimentos
   - Agregação por funcionário
   - Filtro por cargo

### 5. `5.alters.sql` - Updates e Deletes
Scripts de manutenção com condições de segurança.

**UPDATEs:**
1. Atualizar status de quartos após check-out
2. Cancelar reservas sem pagamento após 48h
3. Completar dados de hóspedes com informações faltantes

**DELETEs:**
1. Remover consumos de reservas canceladas
2. Limpar reservas antigas canceladas (>6 meses)
3. Eliminar hóspedes duplicados por CPF

**⚠️ Segurança:** Todos os comandos possuem múltiplas condições WHERE, NOT IN, NOT EXISTS para evitar alterações/exclusões acidentais.

## 🚀 Como Executar

### Pré-requisitos
- MySQL 5.7+ ou MariaDB 10.2+
- Cliente MySQL (mysql-cli, MySQL Workbench, phpMyAdmin, etc.)

### Execução dos Scripts

Execute os scripts na seguinte ordem:

```bash
# 1. Criar a base de dados
mysql -u root -p < sql/1.create_db.sql

# 2. Criar as tabelas
mysql -u root -p hospedagem < sql/2.initi_db.sql

# 3. Inserir dados mock
mysql -u root -p hospedagem < sql/3.inserts.sql

# 4. Executar consultas (opcional)
mysql -u root -p hospedagem < sql/4.selects.sql

# 5. Executar alterações (opcional - use com cuidado)
mysql -u root -p hospedagem < sql/5.alters.sql
```

### Execução via MySQL Workbench
1. Abra o MySQL Workbench
2. Conecte-se ao servidor MySQL
3. Abra cada arquivo SQL na ordem
4. Execute usando o botão "Execute" (⚡) ou Ctrl+Shift+Enter

## ✨ Funcionalidades

### Gestão de Hóspedes
- Cadastro completo com dados pessoais
- Histórico de reservas
- Controle de consumo de serviços

### Gestão de Quartos e Camas
- Controle individual de cada cama
- Status em tempo real (Disponível, Ocupado, Manutenção)
- Diferentes tipos de acomodação

### Gestão de Reservas
- Controle de status (Confirmada, Check-in, Check-out, Cancelada)
- Vinculação com camas específicas
- Cálculo automático de valores

### Gestão de Serviços
- Catálogo de serviços disponíveis
- Registro de consumo por reserva
- Controle de quantidade e valores

### Gestão de Pagamentos
- Múltiplos métodos de pagamento
- Registro de data e hora
- Vinculação com reservas

### Check-in/Check-out
- Registro de funcionário responsável
- Data e hora precisas
- Histórico completo

### Relatórios e Análises
- Ranking de hóspedes
- Ocupação de quartos
- Desempenho de funcionários
- Serviços mais consumidos
- Histórico completo de operações

## 📊 Exemplos de Uso

### Consultar Reservas Ativas
```sql
SELECT g.name, b.status, br.type
FROM booking b
JOIN guest g ON b.id_guest = g.id_guest
JOIN bed_booking bb ON b.id_booking = bb.id_booking
JOIN bed bd ON bb.id_bed = bd.id_bed
JOIN bedroom br ON bd.id_bedroom = br.id_bedroom
WHERE b.status = 'Check-in realizado';
```

### Calcular Receita Total
```sql
SELECT SUM(total_value) AS receita_total
FROM payment
WHERE DATE(payment_date) = CURDATE();
```

### Verificar Quartos Disponíveis
```sql
SELECT * FROM bedroom
WHERE status = 'Disponível';
```

## 🔒 Segurança

- Todas as operações de DELETE e UPDATE possuem condições restritivas
- Integridade referencial garantida por foreign keys
- Validações de status antes de alterações
- Verificação de dependências antes de exclusões

## 📝 Notas

- Todos os dados mock estão em português brasileiro
- Os valores monetários estão em formato DECIMAL(10,2)
- As datas seguem o formato DATETIME do MySQL
- O encoding UTF-8 (utf8mb4) suporta emojis e caracteres especiais

## 👨‍💻 Manutenção

Para manutenção do sistema:
1. Execute backups regulares da base de dados
2. Monitore o crescimento das tabelas
3. Execute o script de limpeza (5.alters.sql) periodicamente
4. Revise os índices para otimização de consultas

---

**Desenvolvido para gerenciamento eficiente de estabelecimentos de hospedagem** 🏨
