import Levine.BookPriceTransfer
import Levine.BookPairProjectedSound

/-! A single permutation of the sixteen available hat names can move an
entire numerical ticket. The same permutation has to carry every arrow,
and one map of the thirty-two joint frequencies must carry all its signs.
The averaging step includes every fresh hat used by either ticket. -/
namespace Levine.BookPair.TicketIsometry

open Anchor CutSpace FiniteGame SevenProduct Finset PriceSearch
open Books.EdgeSearch (PrefixEdge)
open scoped BigOperators
open private sizes from Levine.BookPairGroup
open private raw_coefficients from Levine.BookPriceTransfer

set_option maxHeartbeats 2200000

abbrev Hat := Fin 16

def atHat (j : ℕ) : Hat := Fin.ofNat 16 j

def paddedScore (D : Diagram) (ts : List PrefixEdge) (p : ℕ) (w : Word 16) (i : State) : ℤ :=
  96*(ts.map fun t =>
    (indicator (w (atHat t.head))-indicator (w (atHat t.tail)))*sign D.axis t.slot i).sum+
    (p:ℤ)*D.raw (fun v=>w (atHat v.val)) i

def paddedTop (D : Diagram) (ts : List PrefixEdge) (p : ℕ) (w : Word 16) : ℤ :=
  univ.sup' univ_nonempty (paddedScore D ts p w)

def Padded (D : Diagram) (ts : List PrefixEdge) (p : ℕ) (c : ℤ) : Prop :=
  2≤p ∧ unit*(5*(∑ w,paddedTop D ts p w)-1344*(p:ℤ)*inputCount 16)≤c*inputCount 16

private theorem measure (D : Diagram) (ts : List PrefixEdge) (p : ℕ) (hw : width D ts≤16) :
    (∑ w,paddedTop D ts p w)*(inputCount (width D ts):ℤ)=
      (∑ w,localSupport D ts p w)*(inputCount 16:ℤ) := by
  let e := Fin.castLEEmb hw
  have bit (a : ℕ) (lt : a<width D ts) : e (position D ts a)=atHat a := by
    apply Fin.ext
    change a%width D ts=a%16
    rw [Nat.mod_eq_of_lt lt,Nat.mod_eq_of_lt (lt.trans_le hw)]
  have old (a : Fin D.count) : e (core D ts a)=atHat a.val := by
    apply Fin.ext
    change a.val=a.val%16
    exact (Nat.mod_eq_of_lt (a.isLt.trans_le ((core_le D ts).trans hw))).symm
  have scores (w : Word 16) (i : State) : paddedScore D ts p w i=
      localScore D ts p (SevenProduct.restrict e w) i := by
    have cores : (fun v : Fin D.count=>w (atHat v.val))=
        SevenProduct.restrict (core D ts) (SevenProduct.restrict e w) := by
      funext v
      exact congrArg w (old v).symm
    unfold paddedScore localScore
    rw [cores]
    congr 3
    apply List.map_congr_left
    intro t ht
    obtain ⟨a,b⟩ := sizes (D:=D) ht
    simp only [SevenProduct.restrict,bit _ a,bit _ b]
  have top (w : Word 16) : paddedTop D ts p w=localSupport D ts p (SevenProduct.restrict e w) := by
    unfold paddedTop localSupport
    rw [funext (scores w)]
  simp only [top]
  exact sum_visible e false (localSupport D ts p)

theorem padded_iff (D : Diagram) (ts : List PrefixEdge) (p : ℕ) (c : ℤ) (hw : width D ts≤16) :
    Padded D ts p c ↔ Supported D ts p c := by
  have relation := measure D ts p hw
  have x : (0:ℤ) < inputCount (width D ts) := by unfold inputCount; positivity
  have y : (0:ℤ) < inputCount 16 := by decide
  constructor
  · rintro ⟨mass,budget⟩
    refine ⟨mass,le_of_mul_le_mul_right ?_ y⟩
    have scaled := mul_le_mul_of_nonneg_right budget x.le
    linear_combination scaled-5*unit*relation
  · rintro ⟨mass,budget⟩
    refine ⟨mass,le_of_mul_le_mul_right ?_ x⟩
    have scaled := mul_le_mul_of_nonneg_right budget y.le
    linear_combination scaled+5*unit*relation

structure Motion (D : Diagram) where
  hats : Hat ≃ Hat
  old : Fin D.count ≃ Fin D.count
  slot : Fin 8 → Fin 8
  reverse : Fin 8 → Bool
  frequency : State → State
  oldHats : ∀ j,hats (atHat j.val)=atHat (old j).val
  coefficient : ∀ i j,D.coefficient i j=D.coefficient (frequency i) (old j)
  phase : ∀ u i,sign D.axis u i=
    if reverse u then -sign D.axis (slot u) (frequency i) else sign D.axis (slot u) (frequency i)

def Motion.move {D : Diagram} (M : Motion D) (t : PrefixEdge) : PrefixEdge :=
  let a := (M.hats (atHat t.head)).val
  let b := (M.hats (atHat t.tail)).val
  if M.reverse t.slot then ⟨M.slot t.slot,b,a⟩ else ⟨M.slot t.slot,a,b⟩

private theorem equalScore {D : Diagram} (M : Motion D) (ts : List PrefixEdge) (p : ℕ)
    (w : Word 16) (i : State) :
    paddedScore D ts p (fun v=>w (M.hats v)) i=
      paddedScore D (ts.map M.move) p w (M.frequency i) := by
  have raw : D.raw (fun v=>w (M.hats (atHat v.val))) i=
      D.raw (fun v=>w (atHat v.val)) (M.frequency i) := by
    rw [raw_coefficients,raw_coefficients]
    conv_rhs => rw [←M.old.sum_comp]
    apply Finset.sum_congr rfl
    intro j _
    rw [M.coefficient,M.oldHats]
  unfold paddedScore
  rw [raw,List.map_map]
  congr 3
  apply List.map_congr_left
  intro t _
  have read (v : Hat) : atHat v.val=v := Fin.ext (Nat.mod_eq_of_lt v.isLt)
  cases h : M.reverse t.slot <;> simp [Motion.move,Function.comp_apply,M.phase t.slot i,h,read] <;> ring

/-- An isometric ticket with a smaller certified ceiling pays the given
ticket. The old and new physical hat sets may be named in different orders. -/
theorem supported_of_motion {D : Diagram} (M : Motion D) (ts us : List PrefixEdge) (p : ℕ)
    (c b : ℤ) (hs : width D ts≤16) (hu : width D us≤16)
    (perm : (ts.map M.move).Perm us) (cost : b≤c) (paid : Supported D us p b) :
    Supported D ts p c := by
  obtain ⟨mass,budget⟩ := (padded_iff D us p b hu).mpr paid
  apply (padded_iff D ts p c hs).mp
  refine ⟨mass,?_⟩
  have point (w : Word 16) : paddedTop D ts p (fun v=>w (M.hats v))≤paddedTop D us p w := by
    apply Finset.sup'_le
    intro i _
    rw [equalScore]
    have eq : paddedScore D (ts.map M.move) p w (M.frequency i)=paddedScore D us p w (M.frequency i) := by
      unfold paddedScore
      rw [(perm.map _).sum_eq]
    exact eq ▸ Finset.le_sup' (f:=paddedScore D us p w) (Finset.mem_univ _)
  let swap : Word 16 ≃ Word 16 := Equiv.arrowCongr M.hats.symm (Equiv.refl Bool)
  have summed := Finset.sum_le_sum (s:=univ) (fun w _=>point w)
  have change : (∑ w : Word 16,paddedTop D ts p (fun j=>w (M.hats j)))=
      ∑ w,paddedTop D ts p w := swap.sum_comp (paddedTop D ts p)
  rw [change] at summed
  have scaled := mul_le_mul_of_nonneg_right cost (Int.natCast_nonneg (inputCount 16))
  unfold unit at budget ⊢
  linarith

end Levine.BookPair.TicketIsometry
