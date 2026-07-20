CC      = gcc
CFLAGS  = -Wall -Wextra -std=c11
SRC     = src/main.c src/SB.c
HEADERS = src/SB.h
TARGET  = sbedit

$(TARGET): $(SRC) $(HEADERS)
	$(CC) $(CFLAGS) -o $(TARGET) $(SRC)

.PHONY: clean
clean:
	rm -f $(TARGET)
