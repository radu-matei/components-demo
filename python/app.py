from bindings.wit_world import exports

class Add(exports.Add):
    def add(self, x: int, y: int) -> int:
        print(f"Adding {x} and {y} in Python AGAIN.")
        return x + y
