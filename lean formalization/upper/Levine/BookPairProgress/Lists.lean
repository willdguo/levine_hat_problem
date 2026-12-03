import Levine.BookPairCatalogue
import Levine.BookPairPricing

namespace Levine.BookPair.Verified

def AllPriced : List (Fin 8371) → Prop
  | [] => True
  | j::js => (catalogue j).Priced ∧ AllPriced js

theorem AllPriced.append {xs ys : List (Fin 8371)} (hx : AllPriced xs) (hy : AllPriced ys) :
    AllPriced (xs++ys) := by
  induction xs with
  | nil => exact hy
  | cons x xs ih => exact ⟨hx.1,ih hx.2⟩

theorem AllPriced.atIndex {xs : List (Fin 8371)} (h : AllPriced xs) (j : Fin 8371) (mem : j∈xs) :
    (catalogue j).Priced := by
  induction xs with
  | nil => contradiction
  | cons x xs ih =>
    rcases List.mem_cons.mp mem with rfl|rest
    · exact h.1
    · exact ih h.2 rest

end Levine.BookPair.Verified
