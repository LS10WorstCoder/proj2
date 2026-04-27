# Double Number - Assembly Program

A x86_64 assembly program (GAS / AT&T syntax) that reads a number from stdin, doubles it, and prints the result.

## Files

- `double.s` — assembly source code
- `README.md` — this file

## Build

On gl-server (or any x86_64 Linux with GAS + ld):

```
as -o double.o double.s
ld -o double double.o
```

## Run

```
./double
```

The program will prompt:
```
Enter a number: 
```

Type a number, press Enter, and it will print:
```
The double is: <2 * input>
```

### Example

```
$ ./double
Enter a number: 21
The double is: 42
```

Handles positive integers, negative integers, and zero.

## Clean

```
rm double double.o
```
