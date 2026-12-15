type Greeting = { message: string; count: number };

function greet(name: string): Greeting {
  const count = 42;
  return { message: `Hello, ${name}!`, count };
}

greet("Jeju");
