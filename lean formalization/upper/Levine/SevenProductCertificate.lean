import Levine.SevenProductEquivariant

/-! An individual normalized price ledger gives a certificate on either
physical chart through the identity correspondence. -/

namespace Levine.SevenProduct
open Anchor CutSpace FiniteGame

noncomputable def certificate_of_ledger {n : ℕ} {hn : 0<n} {g : Strategy n}
    {T : Three →ₗ[Bit] Observations n} {y z : Observations n}
    (A : Chart hn g T y) (B : Chart hn g T z) (hT : Maximizes (halfRange hn g) T)
    (k : Fin 30) (fit : (survivor k).Matches A B) (align : Aligned A.change B.change
      (survivor k).P (survivor k).Q) (L : Ledger) (verified : L.Verified k) :
    Nonempty (JointCertificate hn g T y z) :=
  certificate_of_congruent_ledger A B hT k fit align k (CostTransport.identity k) L verified

end Levine.SevenProduct
