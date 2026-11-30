# ada-language-guide

Guide to the Ada programming language: small, self-contained example programs, one language feature per file. The [wiki](https://github.com/RobertBoettcherSF/ada-language-guide/wiki) has the guide pages.

## Examples

| File | What it shows |
| --- | --- |
| `hello.adb` | Hello, Ada! with `Ada.Text_IO` |
| `user_input.adb` | Reading a line into a fixed-length string with `Get_Line` |
| `arithmetic.adb` | Integer and float arithmetic on two numbers you type in |
| `control_structures.adb` | `if`/`else`, `case` and loops |
| `subprograms.adb` | Functions and procedures |
| `math_utils.ads`, `math_utils.adb`, `use_math_utils.adb` | A package with `Add` and `Subtract`, and a program that uses it |
| `generic_swap.adb` | A generic `Swap` procedure for any type |
| `string_examples.adb` | Fixed and unbounded strings (`Ada.Strings.Fixed`, `Ada.Strings.Unbounded`) |
| `vector_example.adb` | A vector of integers with `Ada.Containers.Vectors` |
| `calendar_example.adb` | The current date and time with `Ada.Calendar.Formatting` |

## Build and run

With GNAT and gprbuild installed, build one example into `bin/` and run it:

```sh
gprbuild -P ada_language_guide.gpr hello.adb
./bin/hello
```

Replace `hello.adb` with any other example file.

## License

MIT. See `LICENSE`.
