import Levine.BookPairSymmetryNotebook

/-! Binary dispatch on a proposed prefix tag. Both branches recheck the
chosen occurrence's ordered edges and dimension. A bad pivot merely
reduces the chance of reusing previous work. -/

namespace Levine.BookPair.PriceSearch.Symmetry.Notebook

def split {D : Diagram} {L : PriceLedger} {data : Array ℕ}
    (pivot : ℕ) (left right : Notebook D L data) : Notebook D L data where
  test s := if Program.tag s.edges < pivot then left.test s else right.test s
  sound ready s ok := by
    change (if Program.tag s.edges < pivot then left.test s else right.test s) = true at ok
    split at ok
    · exact left.sound ready s ok
    · exact right.sound ready s ok

end Levine.BookPair.PriceSearch.Symmetry.Notebook
