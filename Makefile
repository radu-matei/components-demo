build-python:
	cd python && componentize-py \
		--wit-path ../wit/component.wit \
		--world adder \
		componentize \
		app \
		-o add.wasm

run-python:
	wasmtime run --invoke 'add(1, 2)' python/add.wasm


build-rust:
	cd rust && cargo component build --release

run-rust:
	wasmtime run --invoke 'add(1, 2)' rust/target/wasm32-wasip1/release/rust.wasm

build-js:
	cd js && jco componentize \
    --wit ../wit/component.wit \
    --world-name adder \
    --out adder.wasm \
    --disable=all \
    adder.js

run-js:
	wasmtime run --invoke 'add(1, 2)' js/adder.wasm
