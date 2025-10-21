package pkg

import "io"

type Example interface {
	Foo() error
	Bar() error
	io.Closer
}
