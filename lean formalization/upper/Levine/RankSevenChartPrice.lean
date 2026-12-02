import Levine.RankSevenMass
import Levine.RankSevenPrice
import Levine.RankSevenBitScores
import Levine.RankSevenSpectrum

/-! Returning a Walsh price to the actual ordered endpoints. The
distance screen and the spectrum use the same physical cut dimension
and the same four-bit annihilator image. -/

namespace Levine.RankSeven

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus Finset
open BitScores
open scoped Classical BigOperators
set_option maxHeartbeats 3200000

private def field (c : Point→Bool) (v : Point) : Bit := if c v then 1 else 0

private theorem field_bits (c : Point→Bit) : field (bits c)=c := by
  funext v
  exact (by decide : ∀ a : Bit, (if decide (a≠0) then (1:Bit) else 0)=a) _

theorem price_packed {n : ℕ} (d : Levine.Catalogue.Diagram n) (k : Fin 37) (m : Fin 16)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 k.val))
    (small : let T := Ambient.physicalSpace (r:=7) (k:=k.val) (LinearMap.range (cutMap d.first d.second))
      5*(∑ x:T,(Packed.value (planes k.val m) (encoded x.val):ℤ))≤threshold m*Fintype.card T) :
    VisibleCensus.priceCheck d (normals m) := by
  let S := LinearMap.range (cutMap d.first d.second)
  let T := Ambient.physicalSpace (r:=7) (k:=k.val) S
  let e := Spectrum.charts d.first d.second image (Ambient.seven_rank k)
  let g (x : T) : ℤ := Packed.value (planes k.val m) (encoded x.val)
  let cap (c : Point→Bool) : ℤ := if h:field c∈S then scale m * g (e.symm ⟨field c,h⟩) else 0
  have eval (u:S) : cap (bits u.val)=scale m*g (e.symm u) := by
    simp only [cap,field_bits,dif_pos u.property]
    rfl
  apply price_cut d (normals m) (normals_pos _) cap
  · intro x a b
    let obs := (physicalWord n).symm x
    let c : S := ⟨cutMap d.first d.second obs,LinearMap.mem_range_self _ _⟩
    let y := e.symm c
    have eq : Ambient.packed 7 k.val y.val=c.val :=
      (Spectrum.charts_apply d.first d.second image (Ambient.seven_rank k) y).symm.trans
        (congrArg Subtype.val (e.apply_symm_apply c))
    have real : bits c.val=active d.first d.second x := by
      change bits (cutMap d.first d.second ((physicalWord n).symm x))=_
      rw [bits_cutMap,Equiv.apply_symm_apply]
    have upper := signed_upper d.first d.second k.val m x y.val (by rw [eq,real]) a b
    rw [←real,eval]
    exact upper
  · have align (a b : Fintype S) :
        (∑ c∈@univ S a,cap (bits c.val))=(∑ c∈@univ S b,cap (bits c.val)) := by
      cases Subsingleton.elim a b;rfl
    have sum : rangeSum (cutMap d.first d.second) (fun c=>cap (bits c))=scale m*∑ y:T,g y := by
      rw [show rangeSum (cutMap d.first d.second) (fun c=>cap (bits c))=(∑ c:S,cap (bits c.val)) from align _ _]
      simp only [eval,←Finset.mul_sum]
      exact congrArg (scale m * ·) (Equiv.sum_comp e.symm.toEquiv g)
    rw [sum]
    have card : (Nat.card S : ℤ)=Fintype.card T := by
      rw [Nat.card_eq_fintype_card,Fintype.card_congr e.symm.toEquiv]
    change _≤16*(Nat.card S : ℤ)*(∑ t,(normals m t:ℤ))
    rw [card]
    calc 5*(scale m*∑ y:T,g y) = scale m*(5*∑ y:T,g y) := by ring
         _ ≤ scale m*(threshold m*Fintype.card T) := mul_le_mul_of_nonneg_left small (scale_pos m).le
         _ = 16*(Fintype.card T:ℤ)*(∑ t,(normals m t:ℤ)) := by
              rw [←mul_assoc,←threshold_eq];ring

end Levine.RankSeven
