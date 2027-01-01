
# Experimental YASCL

Experimental fork of YASCL to test out features.
Code quality not guaranteed.

## Contribution
Ideas and suggestions are welcome in the issues tab.

## Features
List of currently implemented features. `u` for "implemented in upstream", `d` for "discarded" and `i` for implement in experimental.
- `u` Function pointers. `@<function name>` to obtain a function pointer and `@<variable name>(...)` to call a function pointer stored in a variable.
- `u` Float literals by `F` or `#` prefix. Minus symbol after to make a negative float literal.
- `u` Unary minus on leaf expressions.
- `d` Relocatable backend (fancy! but also essential for external linking)
- `d` External functions using the `?` prefix. Call an external function will switch the compiler into object file mode. It will emit an ET_REL elf file and strip the program header.
- `i` Conditional execution using the `cond <expr> { <block> }` syntax.
