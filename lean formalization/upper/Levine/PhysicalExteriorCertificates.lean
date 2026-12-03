import Levine.PhysicalExteriorBounds
import Levine.PhysicalCutEdgeColumns

/-! An exterior record stores fifteen weights and a proposed parallel
upper bound for the cuts. The certificate checks positivity, the
sixteen character comparisons and the total on the physical mask. -/
namespace Levine.PhysicalCutMasks.Exterior
open Anchor CutSpace FiniteGame GradientMixture GradientMask QuotientBridge
open SevenProduct Finset RankSeven.Ambient SpaceCensus
open scoped BigOperators

structure Certificate where
  weights : ℕ
  upper : ℕ

def Certificate.weight (p : Certificate) (e : Fin 15) := (p.weights >>> (16*e.val))%65536

def Certificate.mass (p : Certificate) := (List.ofFn p.weight).sum

def Certificate.edge (p : Certificate) (j : Fin 15) : ℤ :=
  ((List.ofFn (fun a : Fin 15 => if (Quotient.simplexMask (a.val+1)).testBit j.val then p.weight a else 0)).sum:ℕ)

def Certificate.top {r : ℕ} (p : Certificate) (x : Cells r) : ℤ := Packed.digit p.upper x.val

def Certificate.gain {r : ℕ} (p : Certificate) (m : ℕ) : ℤ :=
  (List.ofFn (fun x : Cells r => if m.testBit x.val then 16*(p.mass:ℤ)-5*p.top x else 0)).sum

def Certificate.valid {r : ℕ} (p : Certificate) (m : ℕ) (columns : Fin 15 → ℤ) :=
  decide (0 < p.mass) && decide (15*p.mass<Packed.marker) && decide (p.upper<Packed.wordBase^(2^(r+4))) &&
    ((p.upper &&& Packed.guard (2^(r+4)))==0) && check (r:=r) p.edge columns p.upper && decide (0≤p.gain (r:=r) m)

private theorem edges (p : Certificate) (j : Fin 15) : p.edge j=GradientMixture.edge p.weight j := by
  simp only [Certificate.edge,GradientMixture.edge,List.sum_ofFn,Nat.cast_sum]
  apply sum_congr rfl
  intro a _
  by_cases h : (Quotient.simplexMask (a.val+1)).testBit j.val=true <;> simp [h]

private theorem limits (w : Weights) (c : ℕ) (a : Fin 16) :
    0≤score w a c ∧ score w a c≤15*(∑ j,(w j:ℤ)) := by
  let m := ∑ j,(w j:ℤ)
  have bound (e : Fin 15) : 0≤GradientMixture.edge w e ∧ GradientMixture.edge w e≤m := by
    constructor
    · apply sum_nonneg;intro j _;split <;> positivity
    · apply sum_le_sum;intro j _;split <;> simp [Int.natCast_nonneg]
  have individual (j : Fin 15) :
      0 ≤ GradientMixture.edge w j*indicator (c.testBit j.val && (Quotient.simplexMask a.val).testBit j.val) ∧
      GradientMixture.edge w j*indicator (c.testBit j.val && (Quotient.simplexMask a.val).testBit j.val)≤m := by
    obtain ⟨lo,hi⟩ := bound j
    cases flag : c.testBit j.val && (Quotient.simplexMask a.val).testBit j.val <;> simp [indicator,lo,hi,lo.trans hi]
  constructor
  · exact sum_nonneg (fun j _ => (individual j).1)
  · have h := sum_le_sum (s:=univ) (fun j _ => (individual j).2)
    simpa only [score,Finset.sum_const,Finset.card_univ,Fintype.card_fin,nsmul_eq_mul,m] using h

theorem Certificate.rejects {r k m n : ℕ} {i j : Point → Fin n} (rep : Represents r k m i j)
    (image : LinearMap.range (projected i j)=decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k))=r)
    (field : Cells r → ℕ) (fieldRead : ∀ x,signBits (field x)=packed r k (GraphicMinor.Codes.vector x))
    (columns : Fin 15 → ℤ) (read : ∀ e,columns e=Packed.vector (fun x => indicator ((field x).testBit e.val)))
    (p : Certificate) (passed : p.valid (r:=r) m columns=true)
    (f : Word n → Four →ₗ[Bit] Bit) : ¬GraphRelabel.High i j f := by
  simp only [Certificate.valid,Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq,and_assoc] at passed
  obtain ⟨positive,small,size,guarded,verified,gain⟩ := passed
  have mass : (p.mass:ℤ)=∑ e,(p.weight e:ℤ) := by simp only [Certificate.mass,List.sum_ofFn,Nat.cast_sum]
  have pos : ∃ e,0<p.weight e := by
    by_contra! no
    have z : ∀ e,p.weight e=0 := fun e => Nat.eq_zero_of_le_zero (no e)
    simp [Certificate.mass,z] at positive
  have fits (a : Fin 16) (x : Cells r) : -(Packed.marker:ℤ)<p.top x-score p.weight a (field x) ∧
      p.top x-score p.weight a (field x)<Packed.marker := by
    have e := limits p.weight (field x) a
    rw [←mass] at e
    have lower : 0≤p.top x := Int.natCast_nonneg _
    have upper : p.top x<(Packed.marker : ℤ) := by
      change (Packed.digit p.upper x.val : ℤ)<(Packed.marker:ℤ)
      exact_mod_cast Packed.digit_small _ p.upper guarded x
    have short : (15:ℤ)*p.mass<Packed.marker := by exact_mod_cast small
    omega
  apply Exterior.rejects rep image rank p.weight pos field fieldRead columns read p.edge (edges p) p.top p.upper
    (Packed.decode_vector _ _ size).symm fits verified _ f
  rw [←mass]
  simp only [Certificate.gain,List.sum_ofFn] at gain
  convert gain using 1
  apply sum_congr rfl
  intro x _
  cases h : m.testBit x.val <;> simp [switch,h]

end Levine.PhysicalCutMasks.Exterior
