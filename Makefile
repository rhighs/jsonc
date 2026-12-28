CC ?= cc
CFLAGS ?= -std=c99 -Wall -Wextra -Werror

.PHONY: check sanitize clean

check: test/test
	./test/test

test/test: test/test.c json.c json.h
	$(CC) $(CFLAGS) -o $@ test/test.c json.c

sanitize: test/test.c json.c json.h
	$(CC) $(CFLAGS) -g -fsanitize=address,undefined -o test/test test/test.c json.c
	./test/test

clean:
	rm -f test/test
