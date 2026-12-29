use context starter2024

provide-types *

data LinkedList:
  | empty-list
  | linked-list(head, tail)
sharing:
  method count(self):
    raise("Please implement the count method")
  end,
  method push(self, value):
    raise("Please implement the push method")
  end,
  method peek(self):
    raise("Please implement the peek method")
  end,
  method pop(self):
    raise("Please implement the pop method")
  end,
  method reverse(self):
    raise("Please implement the reverse method")
  end,
  method to-list(self):
    raise("Please implement the to-list method")
  end
end
