all:
	bison -d parser.y
	flex lexer.l
	gcc y.tab.c lex.yy.c symbol_table.c -o compiler