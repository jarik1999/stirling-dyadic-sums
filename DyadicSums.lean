import proofs.«mo-474865»

/-! Check the exact upstream type and report the axioms of both theorems. -/

example : type_of% @_root_.OMA.S_mo_474865.main := _root_.OMA.solution

#print axioms OMA.solution
#print axioms DyadicStirling.recurrence_unique
