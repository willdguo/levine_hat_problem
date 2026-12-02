import Levine.LowSignedMachine
import Levine.GradientMixture
import Levine.BookPairTransport
import Levine.SevenProductLinear

/-! The local cut calculation uses only the physical endpoints.
The decoder may see all the ambient hats. Pairing each ambient word
with its complement and then projecting to the listed hats gives the
sixteen-label oscillation on every local word. -/
namespace Levine.LowSigned

open Anchor CutSpace FiniteGame GradientDistance GradientMask GradientMixture
open QuotientBridge SevenProduct Terminal Finset
open private weighted weighted_high paired from Levine.WeightedCuts
open private hits_physical from Levine.GradientScreen
open private reversed decode from Levine.CensusOrientation
open scoped BigOperators

set_option maxRecDepth 8192
set_option maxHeartbeats 2400000

theorem bits_read {k : ℕ} (f : Fin k → Bool) (j : Fin k) : (bits f).testBit j.val=f j := by
  have eq : bits f=Quotient.encode (fun t => if f t then (1:Bit) else 0) := by
    simp only [bits,Quotient.encode,List.sum_ofFn]
    apply Finset.sum_congr rfl
    intro t _
    by_cases h : f t=true <;> simp [h]
  rw [eq,encode_testBit]
  cases f j <;> decide

theorem orientation_eq (z : Fin 1024) : orientation z.val=pack (CensusOrientation.bitRepresentative z) := by
  unfold orientation bits pack Quotient.encode
  rw [List.sum_ofFn]
  apply Finset.sum_congr rfl
  intro t _
  simp only [CensusOrientation.bitRepresentative,numbered.symm_apply_apply]
  change (if backward z.val t then 2^t.val else 0)=
    (if (if backward z.val t then (1:Bit) else 0)=1 then 2^t.val else 0)
  cases backward z.val t <;> simp

def Layout.Matches (L : Layout) (z : Fin 1024) {n : ℕ} (e : Fin L.count ↪ Fin n)
    (i j : Point → Fin n) : Prop :=
  ∀ u, (i (numbered u),j (numbered u))=
    if backward z.val u then (e (L.hat L.second u),e (L.hat L.first u))
    else (e (L.hat L.first u),e (L.hat L.second u))

def Layout.Reads (L : Layout) (stars : List ℕ) : Prop :=
  stars.length=L.count ∧ ∀ u : Fin 15,GraphRecord.ends 0 stars (u.val+1)=
    [(L.hat L.first u).val,(L.hat L.second u).val]

instance (L : Layout) (stars : List ℕ) : Decidable (L.Reads stars) := by
  unfold Layout.Reads
  infer_instance

private theorem ends_eq (stars : List ℕ) (z : Fin 1024) (u : Fin 15) :
    GraphRecord.ends z.val stars (u.val+1) =
      if backward z.val u then (GraphRecord.ends 0 stars (u.val+1)).reverse
      else GraphRecord.ends 0 stars (u.val+1) := by
  have zero : ∀ t : Fin 15,reversed 0 t=false := by decide +kernel
  simp only [decode,zero,Bool.false_eq_true,if_false]
  rfl

theorem Layout.matches_of_signature (L : Layout) (z : Fin 1024) (stars : List ℕ)
    (reads : L.Reads stars) {n : ℕ} {i j : Point → Fin n}
    (real : (Signature.mk z.val stars).Realizes i j) :
    ∃ e : Fin L.count ↪ Fin n,L.Matches z e i j := by
  obtain ⟨place,inj,ends⟩ := real
  let e : Fin L.count ↪ Fin n := ⟨fun t => place t.val,fun a b h => Fin.ext
    (inj (show a.val<stars.length by rw [reads.1];exact a.isLt)
         (show b.val<stars.length by rw [reads.1];exact b.isLt) h)⟩
  refine ⟨e,fun u => ?_⟩
  have h := ends u
  change (GraphRecord.ends z.val stars (u.val+1)).map place=[i (numbered u),j (numbered u)] at h
  rw [ends_eq,reads.2] at h
  cases s : backward z.val u <;> simp [s] at h ⊢ <;> exact ⟨h.1.symm,h.2.symm⟩

private theorem physical_cut (L : Layout) (z : Fin 1024) {n : ℕ} (e : Fin L.count ↪ Fin n)
    (i j : Point → Fin n) (matchEdges : L.Matches z e i j) (x : Word n) :
    GradientScreen.physical i j x=signedCut (cutBits (L.crossing (fun t => x (e t))))
      (signBits (orientation z.val ^^^ L.negative (fun t => x (e t)))) := by
  funext v
  obtain ⟨u,rfl⟩ := numbered.surjective v
  have h := matchEdges u
  simp only [signedCut,cutBits,signBits,numbered.symm_apply_apply,Layout.crossing,Layout.negative,
    orientation,Nat.testBit_xor,bits_read,GradientScreen.physical]
  cases s : backward z.val u <;>
    simp only [s,Bool.false_eq_true,if_false,if_true,Prod.mk.injEq] at h <;>
    rw [h.1,h.2] <;>
    cases x (e (L.hat L.first u)) <;> cases x (e (L.hat L.second u)) <;> decide

def Layout.oscillation (L : Layout) (w : Weights) (z : Fin 1024) (x : Word L.count) : ℤ :=
  spreadBound w (L.crossing x) (orientation z.val ^^^ L.negative x)

def Layout.Paid (L : Layout) (w : Weights) (z : Fin 1024) : Prop :=
  5*(∑ r : Fin (2^L.count),spreadBound w (L.cutAt r.val) (orientation z.val ^^^ L.negAt r.val))
    ≤ 16*((2^L.count:ℕ):ℤ)*(∑ u,(w u:ℤ))

/-- This price excludes arbitrary ambient decoders on the realized
ordered graph, including decoders that depend on hats outside its stars. -/
theorem Layout.rejects (L : Layout) (w : Weights) (z : Fin 1024)
    (pos : ∃ u,0<w u) (paid : L.Paid w z) {n : ℕ} (e : Fin L.count ↪ Fin n)
    (i j : Point → Fin n) (matchEdges : L.Matches z e i j)
    (f : Word n → Four →ₗ[Bit] Bit) : ¬ GraphRelabel.High i j f := by
  intro high
  let W := physicalWeights w
  let localCap := L.oscillation w z
  let cap (x : Word n) := localCap (fun t => x (e t))
  have upper (x : Word n) (a b : Four) :
      WeightedCuts.hitsAt W i j x a-WeightedCuts.hitsAt W i j x b≤cap x := by
    simp only [hits_physical,physical_cut L z e i j matchEdges]
    change _≤spreadBound w _ _
    rw [←GradientMixture.spread_eq]
    exact sub_le_sub (Finset.le_sup' _ (mem_univ a)) (Finset.inf'_le _ (mem_univ b))
  have each (x : Word n) : weighted W i j f x+weighted W i j f (flip x)≤2*cap x := by
    obtain ⟨a,b,eq⟩ := paired W i j f x
    rw [eq]
    exact mul_le_mul_of_nonneg_left (upper x a b) (by decide)
  have together := Finset.sum_le_sum (s:=univ) (fun x _ => each x)
  rw [Finset.sum_add_distrib,sum_flip,←Finset.mul_sum] at together
  obtain ⟨u,hu⟩ := pos
  have lower := weighted_high W ⟨numbered u,by simpa only [W,physicalWeights,numbered.symm_apply_apply] using hu⟩ i j f high
  have weights : (∑ v,(W v:ℤ))=∑ u,(w u:ℤ) := by
    simpa only [W,physicalWeights,numbered.symm_apply_apply] using
      (numbered.sum_comp (fun v => (W v:ℤ))).symm
  rw [weights] at lower
  have positive : 0<(inputCount L.count:ℤ) := by unfold inputCount; positivity
  have bound : 16*(wordCount n:ℤ)*(∑ u,(w u:ℤ))<5*∑ x,cap x := by linarith only [together,lower]
  have bound' := mul_lt_mul_of_pos_right bound positive
  have mean := BookPair.sum_visible e false localCap
  change (∑ x,cap x)*(inputCount L.count:ℤ)=(∑ y,localCap y)*(inputCount n:ℤ) at mean
  have reindex := (uniformWords L.count).sum_comp localCap
  change (∑ r : Fin (2^L.count),spreadBound w (L.cutAt r.val) (orientation z.val ^^^ L.negAt r.val))=∑ y,localCap y at reindex
  change 5*_≤16*(inputCount L.count:ℤ)*(∑ u,(w u:ℤ)) at paid
  rw [reindex] at paid
  have nonneg : (0 : ℤ) ≤ inputCount n := Int.natCast_nonneg _
  have allowed := mul_le_mul_of_nonneg_right paid nonneg
  rw [mul_assoc (5:ℤ),mean] at bound'
  change 16*(Fintype.card (Word n):ℤ)*(∑ u,(w u:ℤ))*(inputCount L.count:ℤ)<_ at bound'
  rw [card_words] at bound'
  linarith only [allowed,bound']

theorem Layout.rejects_signature (L : Layout) (w : Weights) (z : Fin 1024)
    (pos : ∃ u,0<w u) (paid : L.Paid w z) (stars : List ℕ) (reads : L.Reads stars)
    {n : ℕ} {i j : Point → Fin n} (real : (Signature.mk z.val stars).Realizes i j)
    (f : Word n → Four →ₗ[Bit] Bit) : ¬ GraphRelabel.High i j f := by
  obtain ⟨e,matchEdges⟩ := L.matches_of_signature z stars reads real
  exact L.rejects w z pos paid e i j matchEdges f

end Levine.LowSigned
