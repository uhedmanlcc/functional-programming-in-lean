theorem twoPlusThree : 2 + 3 = 5 := rfl

theorem fifteenMinusEight : 15 - 8 = 7 := rfl

theorem helloWorld : "Hello, ".append "world" = "Hello, world" := rfl

-- theorem fiveSmallerEighteen : 5 < 18 := rfl
-- rfl solo prueba igualdades

theorem twoPlusThree' : 2 + 3 = 5 := by decide

theorem fifteenMinusEight' : 15 - 8 = 7 := by decide

-- Write a function that looks up the fifth entry in a list.
-- Pass the evidence that this lookup is safe as an argument to the function.

def fifth {α : Type} (l : List α) (ok : l.length >= 5) := l[4]
#eval fifth ["0","1","2","3","4"] (by decide)
