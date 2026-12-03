import Levine.LowUnsignedNormalized
import Levine.LowUnsignedPriceChecked
import Levine.LowUnsignedCutChecked
import Levine.LowUnsignedBudgetChecked
import Levine.LowUnsignedPriceSound

/-! All eligible unsigned graphs and their proposed representatives are
read from the checked tables. A positive payment is valid for every
orientation, every placement of the hats, and every ambient decoder. -/
namespace Levine.LowUnsigned

open Anchor CutSpace FiniteGame GraphRankOne QuotientBridge Terminal

private theorem all_prices (w : Fin 45) : (price w).valid=true := by
  simpa only [priceAt,Nat.mod_eq_of_lt w.isLt] using
    priceAt_all w.val (Nat.zero_le _) (by simpa using w.isLt)

private theorem all_cuts (w : Fin 3616) : (cutBound w).valid=true := by
  simpa only [cutAt,Nat.mod_eq_of_lt w.isLt] using
    cutAt_all w.val (Nat.zero_le _) (by simpa using w.isLt)

private theorem all_budgets (r : Fin 5732) : rowOK r=true := by
  simpa only [rowAt,Nat.mod_eq_of_lt r.isLt] using
    rowAt_all r.val (Nat.zero_le _) (by simpa using r.isLt)

/-- A paid representative excludes every physically realized signed
orientation, including decoders depending on any number of hidden hats. -/
theorem rejects_paid (r : Fin 5732) (used : paid r=true) (z : Fin 1024)
    {n : ℕ} {i j : Point → Fin n} (real : (Signature.mk z.val (canonical r)).Realizes i j)
    (f : Word n → Four →ₗ[Bit] Bit) : ¬GraphRelabel.High i j f :=
  rejects_of_checks r used z (all_prices _) (canonical_shape r) all_cuts (all_budgets r) real f

end Levine.LowUnsigned
