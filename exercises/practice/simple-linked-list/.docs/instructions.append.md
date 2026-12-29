# Instructions append

## The LinkedList data type

The tests expect a `LinkedList` data type in `simple-linked-list.arr` with two variants: `empty-list` and `linked-list(head, tail)`, where `head` is the front element and `tail` is the rest of the list.

The list is immutable: methods that change it return a new list. The tests use these methods:

- `count()` returns the number of elements in the list.
- `push(value)` returns a new list with `value` at the front.
- `peek()` returns the front element, or raises `"list is empty"` on `empty-list`.
- `pop()` returns the list without its front element, or raises `"list is empty"` on `empty-list`.
- `reverse()` returns a new list with the elements in reverse order.
- `to-list()` returns a Pyret list of the elements, starting from the front. This is a LIFO list: a list built by pushing `1`, then `2`, then `3` has `[list: 3, 2, 1]` as its `to-list()`.
