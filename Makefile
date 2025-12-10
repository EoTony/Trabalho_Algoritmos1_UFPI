# Compilador e flags
CC = gcc
CFLAGS = -Wall -Wextra -std=c11
INCLUDE = -Iinclude

# Diretórios
SRC_DIR = src
OBJ_DIR = obj
BIN_DIR = .

# Arquivos fonte e objeto
SOURCES = trabalhoAlgo1.c $(SRC_DIR)/abelha.c $(SRC_DIR)/sensor.c $(SRC_DIR)/utils.c $(SRC_DIR)/relatorios.c
OBJECTS = $(OBJ_DIR)/trabalhoAlgo1.o $(OBJ_DIR)/abelha.o $(OBJ_DIR)/sensor.o $(OBJ_DIR)/utils.o $(OBJ_DIR)/relatorios.o

# Nome do executável
TARGET = $(BIN_DIR)/beemonitor

# Regra padrão
all: $(TARGET)

# Compilar o executável
$(TARGET): $(OBJECTS)
	@echo "Linkando $(TARGET)..."
	$(CC) $(CFLAGS) -o $@ $^
	@echo "Compilacao concluida com sucesso!"

# Compilar trabalhoAlgo1.o (na raiz)
$(OBJ_DIR)/trabalhoAlgo1.o: trabalhoAlgo1.c | $(OBJ_DIR)
	@echo "Compilando trabalhoAlgo1.c..."
	$(CC) $(CFLAGS) $(INCLUDE) -c $< -o $@

# Compilar arquivos objeto do src/
$(OBJ_DIR)/%.o: $(SRC_DIR)/%.c | $(OBJ_DIR)
	@echo "Compilando $<..."
	$(CC) $(CFLAGS) $(INCLUDE) -c $< -o $@

# Criar diretório obj se não existir
$(OBJ_DIR):
	mkdir -p $(OBJ_DIR)

# Executar o programa
run: $(TARGET)
	@echo "Executando o programa..."
	@echo ""
	@$(TARGET)

# Limpar arquivos compilados
clean:
	@echo "Limpando arquivos compilados..."
	rm -rf $(OBJ_DIR) $(TARGET)
	@echo "Limpeza concluida!"

# Recompilar tudo do zero
rebuild: clean all

# Informações de ajuda
help:
	@echo "Comandos disponiveis:"
	@echo "  make          - Compila o projeto"
	@echo "  make run      - Compila e executa o projeto"
	@echo "  make clean    - Remove arquivos compilados"
	@echo "  make rebuild  - Recompila tudo do zero"
	@echo "  make help     - Mostra esta mensagem"

.PHONY: all run clean rebuild help
