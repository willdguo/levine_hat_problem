import Levine.BookPairPackedMachine
import Levine.BookPairFastTransfer

/-! Prove that accepted integer checks for joint tickets imply the same
physical ticket bounds as the full symmetry checker. -/
namespace Levine.BookPair.PriceSearch.Symmetry.Fast
open SevenProduct Packed Projected.Cached
open private force_eq from Levine.BookPairProjectedCache

private theorem read_eq (f : ℕ → ℕ) (k z : ℕ) :
    Packed.read f k z = digits f k z := by
  induction k generalizing z with
  | zero => rfl
  | succ k ih => simp only [Packed.read,digits,force_eq,ih]

private theorem cells_eq (g x y : ℕ) : Packed.cells g x y = matchCells g x y := by
  simp only [Packed.cells,matchCells,read_eq]
  rfl

variable {D : Diagram} {P : Plan D} {L : PriceLedger}
    {words : PacketTree} {bound : ℕ} {base : ℤ} {lo hi : ℕ}

theorem pack (dict : valid P words bound = true)
    (approved : Packed.Route.Approved
      ⟨D.count,D.axis,base,L,words,P.routes,bound⟩ lo hi) :
    P.Approved base L lo hi := by
  intro j lower upper
  have ok := approved j lower upper
  by_cases h : j < 8*L.singleWidth
  · simp only [Packed.Route.test,if_pos h,Bool.false_eq_true] at ok
  apply inspect_ok dict
  simp only [Packed.Route.test,Packed.Route.key,Packed.Route.word,if_neg h,force_eq,cells_eq] at ok
  simp only [inspect,Plan.route,Plan.direct,word,if_neg h,force_eq]
  exact ok

end Levine.BookPair.PriceSearch.Symmetry.Fast
