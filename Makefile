CC      := gcc
CFLAGS  := -Wall -Wextra -Wpedantic -std=c17 -g
TARGET  := hello_c
SRCDIR  := src
OBJDIR  := obj
BINDIR  := bin

SRCS    := $(wildcard $(SRCDIR)/*.c)
OBJS    := $(patsubst $(SRCDIR)/%.c, $(OBJDIR)/%.o, $(SRCS))

.PHONY: all clean run debug

all: $(BINDIR)/$(TARGET)

$(BINDIR)/$(TARGET): $(OBJS) | $(BINDIR)
	$(CC) $(CFLAGS) $^ -o $@

$(OBJDIR)/%.o: $(SRCDIR)/%.c | $(OBJDIR)
	$(CC) $(CFLAGS) -c $< -o $@

$(BINDIR) $(OBJDIR):
	if not exist $@ md $@

run: all
	./$(BINDIR)/$(TARGET)

debug: all
	gdb ./$(BINDIR)/$(TARGET)

clean:
	if exist $(OBJDIR) rd /s /q $(OBJDIR)
	if exist $(BINDIR) rd /s /q $(BINDIR)
