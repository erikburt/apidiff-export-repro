# apidiff-export-repro

Shows a bug(?) in [apidiff](https://pkg.go.dev/golang.org/x/exp/cmd/apidiff) output.

## Reproduction 

Adding `io.Closer` to an interface leads to ambiguous output.

### Before

```go
type Example interface {
	Foo() error
}
```

### After

```go
type Example interface {
	Foo() error
    Bar() error
	io.Closer
}
```

### Generate Exports

Use `./run-apidiff-comparison.sh` or:

1. `git checkout HEAD^`
2. `apidiff -m -w old.export .`
3. `git checkout main`
4. `apidiff -m -w new.export .`
5. `apidiff -m old.export new.export`

#### Use pre-generated exports

`apidiff -m exports/old.export exports/new.export`

### Output

Why is `Bar` prefixed with the package and struct that was modified, but `io.Closer.Close` is not?

```
Incompatible changes:
- ./pkg.Example.Bar: added
- io.Closer.Close: added
```
