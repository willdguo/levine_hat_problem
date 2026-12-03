import Levine.PhysicalCutMaskBatch
import Levine.GradientMixture

/-! For a fixed exterior price, put its cost at every cut of a
quotient chart in separate integer slots. Sixteen comparisons suffice
to bound the maximum cost at every cut. -/
namespace Levine.PhysicalCutMasks.Exterior
open Anchor CutSpace FiniteGame GradientMixture GradientMask QuotientBridge
open SevenProduct Finset RankSeven.Ambient
open scoped BigOperators

noncomputable def score (w : Weights) (a : Fin 16) (c : ℕ) : ℤ :=
  ∑ e : Fin 15,edge w e * indicator (c.testBit e.val && (Quotient.simplexMask a.val).testBit e.val)

private theorem cap {r k : ℕ} (w : Weights) (field : Cells r → ℕ)
    (read : ∀ x,signBits (field x)=packed r k (GraphicMinor.Codes.vector x)) (top : Cells r → ℤ)
    (bounds : ∀ a x,score w a (field x)≤top x) (x : Cells r) :
    WeightedCuts.unsigned (physicalWeights w) (bits (packed r k (GraphicMinor.Codes.vector x)))≤top x := by
  apply sup'_le
  intro t _
  let a := fourCode t
  have eq : pointOfNat a.val=t := point_code t
  have e (j : Fin 15) : bits (packed r k (GraphicMinor.Codes.vector x)) (numbered j)=(field x).testBit j.val := by
    rw [←read]
    cases h : (field x).testBit j.val <;> simp [bits,signBits,cutBits,numbered.symm_apply_apply,h]
  rw [←Equiv.sum_comp numbered]
  have h := bounds a x
  simpa only [score,edge_eq,simplex_bit,eq,e] using h

def term {r : ℕ} (edgeValues : Fin 15 → ℤ) (columns : Fin 15 → ℤ) (a : Fin 16) :=
  (List.ofFn (fun j : Fin 15 => if (Quotient.simplexMask a.val).testBit j.val then edgeValues j * columns j else 0)).sum

private theorem term_read {r : ℕ} (w : Weights) (field : Cells r → ℕ) (columns : Fin 15 → ℤ)
    (read : ∀ j,columns j = Packed.vector (fun x => indicator ((field x).testBit j.val)))
    (edgeValues : Fin 15 → ℤ) (prices : ∀ j,edgeValues j=edge w j) (a : Fin 16) :
    term (r:=r) edgeValues columns a=Packed.vector (fun x => score w a (field x)) := by
  rw [term,List.sum_ofFn]
  simp only [score,Packed.vector_sum]
  apply sum_congr rfl
  intro j _
  cases h : (Quotient.simplexMask a.val).testBit j.val
  · simp [h,indicator,Packed.vector_zero]
  · simp [h,read,prices,Packed.vector_mul]

def check {r : ℕ} (edges columns : Fin 15 → ℤ) (code : ℤ) :=
  (List.finRange 16).all (fun a => Packed.accepted (code-term (r:=r) edges columns a) (2^(r+4)))

theorem rejects {r k m n : ℕ} {i j : Point → Fin n} (rep : Represents r k m i j)
    (image : LinearMap.range (projected i j)=SpaceCensus.decode (SpaceCensus.Archive.basis r k))
    (rank : Module.finrank Bit (SpaceCensus.decode (SpaceCensus.Archive.basis r k))=r)
    (w : Weights) (pos : ∃ t,0<w t) (field : Cells r → ℕ)
    (fieldRead : ∀ x,signBits (field x)=packed r k (GraphicMinor.Codes.vector x)) (columns : Fin 15 → ℤ)
    (read : ∀ e,columns e=Packed.vector (fun x => indicator ((field x).testBit e.val)))
    (edges : Fin 15 → ℤ) (prices : ∀ e,edges e=edge w e) (top : Cells r → ℤ) (code : ℤ)
    (coded : code=Packed.vector top)
    (fits : ∀ a x,-(Packed.marker:ℤ)<top x-score w a (field x) ∧ top x-score w a (field x)<Packed.marker)
    (verified : check (r:=r) edges columns code=true)
    (paid : 0≤total m (fun x => 16*(∑ v,(w v:ℤ))-5*top x))
    (f : Word n → Four →ₗ[Bit] Bit) : ¬GraphRelabel.High i j f := by
  have bounds (a : Fin 16) := (List.all_eq_true.mp verified a (List.mem_finRange _))
  have every (a : Fin 16) (x : Cells r) : score w a (field x)≤top x := by
    apply Packed.vector_dominates top (fun x => score w a (field x)) (fits a) _ x
    simpa only [coded,term_read w field columns read edges prices] using bounds a
  obtain ⟨t,positive⟩ := pos
  have mass : (∑ v,(physicalWeights w v:ℤ))=∑ v,(w v:ℤ) := by
    simpa only [physicalWeights,numbered.symm_apply_apply] using (numbered.sum_comp (fun v => (physicalWeights w v : ℤ))).symm
  apply PhysicalCutMasks.rejects rep image rank (physicalWeights w) ⟨numbered t,by simpa [physicalWeights] using positive⟩ _ _ paid f
  intro x
  rw [mass]
  have less := cap w field fieldRead top every x
  omega

end Levine.PhysicalCutMasks.Exterior
