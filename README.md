# 📚 Sistema de Gestão Escolar - Professor Girafales

## 📋 Sobre o Projeto

O Professor Girafales se tornou o novo diretor da escola e precisa de informações importantes para a gestão:

- **Quantidade de horas comprometidas** de cada professor
- **Lista de salas com horários livres e ocupados**

Este projeto fornece consultas SQL para atender essas necessidades administrativas.

## 🗄️ Estrutura do Banco de Dados

O banco foi modelado com as seguintes entidades principais:

- **BUILDING** - Prédios da escola
- **CLASS** - Turmas/Classes oferecidas
- **CLASS_SCHEDULE** - Horários das aulas por turma
- **DEPARTMENT** - Departamentos acadêmicos
- **PROFESSOR** - Dados dos professores
- **ROOM** - Salas de aula distribuídas nos prédios
- **SUBJECT** - Disciplinas/Matérias oferecidas
- **SUBJECT_PREREQUISITE** - Pré-requisitos entre disciplinas
- **TITLE** - Títulos acadêmicos dos professores

## 📁 Arquivos do Projeto

```
├── desafio.sql                 # Script completo de criação e população
├── sql                         # Consultas principais (horas + salas)
├── docker-compose.yml          # Configuração MySQL + phpMyAdmin
└── README.md                   # Este arquivo
```

## 🚀 Como Executar

### 1. Subir o Ambiente Docker

```bash
# Iniciar MySQL e phpMyAdmin
docker-compose up -d

# Verificar se estão rodando
docker-compose ps
```

### 2. Acessar phpMyAdmin

- URL: http://localhost:8080
- Usuario: root
- Senha: (conforme docker-compose.yml)

### 3. Criar o Banco de Dados

- No phpMyAdmin, execute o arquivo `desafio.sql`
- Ou via linha de comando:

```bash
docker exec -i mysql_container mysql -uroot -p < desafio.sql
```

### 4. Executar as Consultas

- Execute o arquivo `consultas.sql` no phpMyAdmin
- Ou copie e cole as consultas individuais

## 📊 Resultados Esperados

### Consulta 1 - Horas dos Professores

Retorna para cada professor:

- ID do professor
- Total de horas comprometidas em aulas
- Ordenado por maior carga horária

### Consulta 2 - Salas e Horários

Retorna para cada sala:

- ID da sala
- Dia da semana
- Horário de início e fim
- Status (LIVRE/OCUPADO)

## 🎯 Tecnologias Utilizadas

- **SQL** - Linguagem de consulta
- **MySQL/PostgreSQL/SQLite** - Sistema de banco de dados
- **Modelo Relacional** - Estrutura de dados normalizada

## 👨‍🏫 Cenário

**Contexto:** Escola do Chaves  
**Diretor:** Professor Girafales  
**Objetivo:** Otimizar gestão de horários e carga docente

## 📝 Observações

- O banco contém dados fictícios baseados no universo do Chaves
- Horários de funcionamento: 7h às 22h
- Dias letivos: Segunda a Sábado
- Todas as consultas são otimizadas para performance

---

_Desenvolvido para auxiliar o Professor Girafales na gestão eficiente da escola! 🎓_
