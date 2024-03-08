Mewlix has support for a select few features from object-oriented programming: namely, classes and inheritance.

In Mewlix, classes are called **clowders**. If you're wondering: [a clowder is a group of cats](https://www.merriam-webster.com/dictionary/clowder)!

We can define a new clowder with the `clowder` statement:
```mewlix
clowder Cat
  =^.x.^= wake(name)
    home.name = name
  meowmeow

  =^.x.^= introduction()
    bring "meow, i'm " .. home.name
  meowmeow
meowmeow
```

The `wake()` method is our clowder's **constructor**. When you create a new instance of a clowder with a `new` expression, the constructor is called on that instance.

The `home` keyword can be used inside methods to refer to the clowder instance that owns that method. A method is always bound to the clowder instance that owns it upon instantiation. To learn more, read [this section](#method-ownership).

The `outside` keyword can be used to refer to a clowder instance's parent clowder. Those two keywords are **only valid inside methods.**

## Inheritance
When defining a clowder, we can specify inheritance with the `is` keyword:
```mewlix
clowder Charlie is Cat
  =^.x.^= wake()
    outside("charlie")
  meowmeow
meowmeow
```

As you can see, you can call the parent clowder's constructor with `outside()`.
You can also override methods defined in a parent clowder by simply re-defining them in the child clowder.

In this example, if we instantiate `Charlie` and call the `introduction()` method, we receive the following input:
```mewlix
mew charlie = new Charlie()

meow charlie.introduction()
-- prints: meow, i'm charlie
```

## Instantiation
You can create a new instance of a clowder with the `new` expression, as previously stated. A deeper explanation of that expression can be found [in the documentation page for expressions](https://github.com/KBMackenzie/mewlix/wiki/Expressions).

## Method Ownership
A clowder's instance methods are always bound to the clowder instance that owns them. This means a method *always knows* what its owner is, and the `home` keyword in a method will **never** change meaning.

Thus, it's completely safe to alias methods or pass them as arguments to functions.
```mewlix
mew charlie = new Charlie()     -- Instantiate clowder.
mew hi = charlie.introduction   -- Create alias.

meow hi()                       -- Call method alias
-- prints: meow, i'm charlie
```

## Method Overriding
A clowder that inherits from another clowder can override its parent clowder's methods by simply re-defining them:
```mewlix
clowder Bob is Cat
  =^.x.^= wake()
    outside("bob")
  meowmeow

  -- Override 'introduction' method from the Cat clowder.
  =^.x.^= introduction()
    bring "bob does not like introducing himself."
  meowmeow
meowmeow

mew bob = new Bob()
```

## String Representation
All clowders have access to a built-in `.to_string()` method, which defines a string representation for them:
```mewlix
mew bob = new Bob()
meow bob
-- prints: =^-x-^= [ wake: <function>, to_string: <function>, name: "bob", introduction: <function> ]
```
The `.to_string()` method is also called when stringifying clowders with [std.purr](https://github.com/KBMackenzie/mewlix/wiki/std#stdpurr).

You can **override** this built-in method to define a custom string representation for a given clowder:
```mewlix
clowder Bob is Cat
  =^.x.^= wake()
    outside("bob")
  meowmeow

  =^.x.^= introduction()
    bring "bob does not like introducing himself."
  meowmeow

  -- Overriding built-in .to_string() method:
  =^.x.^= to_string()
    bring "bob does not need a string representation."
  meowmeow
meowmeow
```

After this, your custom definition will replace the default string representation for that clowder anywhere:
```mewlix
meow bob
-- prints: bob does not need a string representation
```
