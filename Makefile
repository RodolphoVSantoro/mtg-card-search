COMPILER=gcc

DEV_OUT=mtg-card-search-dev
DEBUG_OUT=mtg-card-search-debug
PROFILE_OUT=mtg-card-search-profile
RELEASE_OUT=mtg-card-search

SOURCE_FILES=src/main.c src/collections.c src/mtg_cards.c src/mtg_imgs.c src/clay_renderer_SDL2.c src/mtg_card_search_layout.c
DEPENDENCY_SOURCE_FILES=src/dependencies/libraries/sqlite3.c src/dependencies/libraries/libavif.a
SYSTEM_LIBS=-lSDL2_ttf -lSDL2_image -lSDL2 -lm -lyuv -ldav1d
INCLUDES=-I./src/dependencies/headers -L./src/dependencies/libraries -Wl,-rpath,./src/dependencies/libraries
PROJECT_FILES=$(SOURCE_FILES) $(DEPENDENCY_SOURCE_FILES) $(INCLUDES) $(SYSTEM_LIBS)

DEBUG_MEM_FLAGS=-fsanitize=address
DEBUG_FLAGS=-g
PROFILING_FLAGS=-pg
RELEASE_FLAGS=-Ofast
WARN_FLAGS=-Wall -Wextra -Werror -pedantic -fsyntax-only

STD_C=-std=c23

default:
	$(COMPILER) -o $(DEV_OUT) $(STD_C) $(DEBUG_FLAGS) ${PROJECT_FILES}

debug:
	$(COMPILER) -o $(DEBUG_OUT) $(STD_C) $(DEBUG_MEM_FLAGS) $(DEBUG_FLAGS) ${PROJECT_FILES}

warn:
	$(COMPILER) -o $(DEBUG_OUT) $(STD_C) $(WARN_FLAGS) $(DEBUG_FLAGS) ${PROJECT_FILES}

release:
	$(COMPILER) -o $(RELEASE_OUT) $(STD_C) $(RELEASE_FLAGS) ${PROJECT_FILES}

run:
	./$(DEV_OUT)

run-debug:
	./$(DEBUG_OUT)

run-release:
	./$(RELEASE_OUT)

profile:
	$(COMPILER) -o $(PROFILE_OUT) $(STD_C) $(PROFILING_FLAGS) $(DEBUG_FLAGS) $(PROJECT_FILES)

run-profile:
	./$(PROFILE_OUT)
	gprof ./$(PROFILE_OUT) gmon.out | python3 gprof2dot.py | dot -Tsvg -o callgraph.svg
