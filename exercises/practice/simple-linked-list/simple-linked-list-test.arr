use context starter2024

include file("simple-linked-list.arr")

check "count -> Empty list has length of zero":
  empty-list.count() is 0
end

check "count -> Singleton list has length of one":
  empty-list.push(1).count() is 1
end

check "count -> Non-empty list has correct length":
  empty-list.push(1).push(2).push(3).count() is 3
end

check "pop -> Pop from empty list is an error":
  empty-list.pop() raises "list is empty"
end

check "pop -> Can pop from singleton list":
  empty-list.push(1).peek() is 1
  empty-list.push(1).pop()
end

check "pop -> Can pop from non-empty list":
  empty-list.push(1).push(2).peek() is 2
  empty-list.push(1).push(2).pop()
end

check "pop -> Can pop multiple items":
  empty-list.push(1).push(2).peek() is 2
  list1 = empty-list.push(1).push(2).pop()
  list1.peek() is 1
  list1.pop()
end

check "pop -> Pop updates the count":
  empty-list.push(1).push(2).count() is 2
  empty-list.push(1).push(2).peek() is 2
  list1 = empty-list.push(1).push(2).pop()
  list1.count() is 1
  list1.peek() is 1
  list2 = list1.pop()
  list2.count() is 0
end

check "push -> Can push to an empty list":
  empty-list.push(1)
end

check "push -> Can push to a non-empty list":
  empty-list.push(1).push(2).push(3)
end

check "push -> Push updates count":
  empty-list.push(1).push(2).push(3).count() is 3
end

check "push -> Push and pop":
  empty-list.push(1).push(2).peek() is 2
  list1 = empty-list.push(1).push(2).pop()
  list1.push(3).count() is 2
  list1.push(3).peek() is 3
  list2 = list1.push(3).pop()
  list2.peek() is 1
  list3 = list2.pop()
  list3.count() is 0
end

check "peek -> Peek on empty list is an error":
  empty-list.peek() raises "list is empty"
end

check "peek -> Can peek on singleton list":
  empty-list.push(1).peek() is 1
end

check "peek -> Can peek on non-empty list":
  empty-list.push(1).push(2).peek() is 2
end

check "peek -> Peek does not change the count":
  empty-list.push(1).push(2).peek() is 2
  empty-list.push(1).push(2).count() is 2
end

check "peek -> Can peek after a pop and push":
  empty-list.push(1).push(2).peek() is 2
  empty-list.push(1).push(2).peek() is 2
  list1 = empty-list.push(1).push(2).pop()
  list1.peek() is 1
  list1.push(3).peek() is 3
end

check "toList LIFO -> Empty linked list to list is empty":
  empty-list.to-list() is [list: ]
end

check "toList LIFO -> To list with multiple values":
  empty-list.push(1).push(2).push(3).to-list() is [list: 3, 2, 1]
end

check "toList LIFO -> To list after a pop":
  empty-list.push(1).push(2).push(3).peek() is 3
  list1 = empty-list.push(1).push(2).push(3).pop()
  list1.push(4).to-list() is [list: 4, 2, 1]
end

check "reverse -> Reversed empty list has same values":
  empty-list.reverse().to-list() is [list: ]
end

check "reverse -> Reversed singleton list is same list":
  empty-list.push(1).reverse().to-list() is [list: 1]
end

check "reverse -> Reversed non-empty list is reversed":
  empty-list.push(1).push(2).push(3).reverse().count() is 3
  empty-list.push(1).push(2).push(3).reverse().peek() is 1
  list1 = empty-list.push(1).push(2).push(3).reverse().pop()
  list1.peek() is 2
  list2 = list1.pop()
  list2.peek() is 3
  list2.pop()
end

check "reverse -> Double reverse":
  empty-list.push(1).push(2).push(3).reverse().reverse().peek() is 3
  list1 = empty-list.push(1).push(2).push(3).reverse().reverse().pop()
  list1.peek() is 2
  list2 = list1.pop()
  list2.peek() is 1
  list2.pop()
end
