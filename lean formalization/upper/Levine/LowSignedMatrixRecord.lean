import Levine.LowSignedMatrixRows
import Levine.LowSignedMatrixBudget

namespace Levine.LowSigned
open Anchor CutSpace FiniteGame GradientMixture Terminal Finset
open private mem_marked from Levine.LowSignedRecord
set_option maxRecDepth 65536
set_option maxHeartbeats 3600000

theorem Row.terminal_of_matrix (r : Row) (bank : ℕ → Profile) (prices : ℕ → MatrixProfile)
    (links : List (ℕ × ℕ)) (verified : r.matrixChecked bank prices links=true)
    (z : Fin 1024) {n : ℕ} {i j : Point → Fin n}
    (real : (Signature.mk z.val r.stars).Realizes i j) (f : Word n → Four →ₗ[Bit] Bit)
    (high : GraphRelabel.High i j f) : (r.number,z.val)∈links := by
  obtain ⟨early,terms⟩ := Bool.and_eq_true_iff.mp verified
  obtain ⟨first,individual⟩ := Bool.and_eq_true_iff.mp early
  obtain ⟨read,standard⟩ := Bool.and_eq_true_iff.mp first
  have reads : r.layout.Reads r.stars := of_decide_eq_true read
  by_cases hit : r.exception.testBit z.val=true
  · have member := mem_marked (r.special.map Prod.fst ++ r.terminal) z hit
    rcases List.mem_append.mp member with extra | finalCase
    · obtain ⟨⟨v,k⟩,item,eq⟩ := List.mem_map.mp extra
      change v=z at eq
      subst v
      have test : (prices k).raw.fits r.layout z=true := List.all_eq_true.mp individual (z,k) item
      have proof := (prices k).raw.paid_sound (prices k).checked r.layout z test
      exact (r.layout.rejects_signature (field (prices k).raw.weights) z proof.1 proof.2
        r.stars reads real f high).elim
    · exact of_decide_eq_true (List.all_eq_true.mp terms z finalCase)
  · have pay := r.layout.uniform_paid bank r.tags r.exception standard z (Bool.eq_false_iff.mpr hit)
    exact (r.layout.rejects_signature (fun _ => 1) z ⟨0,by decide⟩ pay r.stars reads real f high).elim

end Levine.LowSigned
