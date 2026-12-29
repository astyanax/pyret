use context starter2024

provide-types *

data LinkedList:
  | empty-list with:
    method foldl(self, f, acc): acc end,
  | linked-list(head, tail) with:
    method foldl(self, f, acc):
      self.tail.foldl(f, f(self.head, acc))
    end
sharing:
  method count(self):
    cases (LinkedList) self:
      | empty-list => 0
      | linked-list(_, tail) => 1 + tail.count()
    end
  end,
  method push(self, value):
    linked-list(value, self)
  end,
  method peek(self):
    cases (LinkedList) self:
      | empty-list => raise("list is empty")
      | linked-list(head, _) => head
    end
  end,
  method pop(self):
    cases (LinkedList) self:
      | empty-list => raise("list is empty")
      | linked-list(_, tail) => tail
    end
  end,
  method reverse(self):
    self.foldl(lam(elt, acc): acc.push(elt) end, empty-list)
  end,
  method to-list(self):
    cases (LinkedList) self:
      | empty-list => [list: ]
      | linked-list(head, tail) => tail.to-list().push(head)
    end
  end
end
