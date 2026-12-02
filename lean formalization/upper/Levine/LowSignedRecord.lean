import Levine.LowSignedUniform
import Levine.LowSignedWeights

/-! Outside the recorded exceptional orientations the uniform price
applies. Each remaining orientation either has its own checked price
or occurs in the list sent to the terminal classification. -/
namespace Levine.LowSigned

open Anchor CutSpace FiniteGame GradientMixture Terminal Finset
open scoped BigOperators

set_option maxRecDepth 65536
set_option maxHeartbeats 3600000

def marked : List (Fin 1024) → ℕ
  | [] => 0
  | a::as => 2^a.val ||| marked as

private theorem mem_marked (xs : List (Fin 1024)) (z : Fin 1024)
    (on : (marked xs).testBit z.val=true) : z∈xs := by
  induction xs with
  | nil => simp [marked] at on
  | cons x xs ih =>
    rw [marked,Nat.testBit_or,Nat.testBit_two_pow] at on
    rcases Bool.or_eq_true_iff.mp on with eq | rest
    · have h := of_decide_eq_true eq
      exact List.mem_cons.mpr (Or.inl (Fin.ext (by omega)))
    · exact List.mem_cons.mpr (Or.inr (ih rest))

structure Row where
  number : ℕ
  stars : List ℕ
  layout : Layout
  tags : Array ℕ
  special : List (Fin 1024 × ℕ)
  terminal : List (Fin 1024)

def Row.exception (r : Row) := marked (r.special.map Prod.fst ++ r.terminal)

def Row.checked (r : Row) (bank : ℕ → Profile) (prices : ℕ → PriceProfile)
    (links : List (ℕ × ℕ)) : Bool :=
  decide (r.layout.Reads r.stars) &&
  r.layout.uniformOK bank r.tags r.exception &&
  r.special.all (fun v => (prices v.2).raw.paid r.layout v.1) &&
  r.terminal.all (fun z => decide ((r.number,z.val)∈links))

theorem Row.terminal_of_high (r : Row) (bank : ℕ → Profile) (prices : ℕ → PriceProfile)
    (links : List (ℕ × ℕ)) (verified : r.checked bank prices links=true)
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
      have test : (prices k).raw.paid r.layout z=true := List.all_eq_true.mp individual (z,k) item
      have proof := (prices k).raw.paid_sound (prices k).checked r.layout z test
      exact (r.layout.rejects_signature (field (prices k).raw.weights) z proof.1 proof.2
        r.stars reads real f high).elim
    · exact of_decide_eq_true (List.all_eq_true.mp terms z finalCase)
  · have pay := r.layout.uniform_paid bank r.tags r.exception standard z (Bool.eq_false_iff.mpr hit)
    exact (r.layout.rejects_signature (fun _ => 1) z ⟨0,by decide⟩ pay r.stars reads real f high).elim

end Levine.LowSigned
