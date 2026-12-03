import Levine.RankSevenTetrahedralRows
import Levine.RankSevenSpectrum
import Levine.RankSevenTotalPrice

/-! In a genuine marked tetrahedron the orientation forces a split
on which two units are lost. The same already verified twelve-bit
score table bounds the physical total after composing two explicit
coordinate maps. The surrounding nine edges may meet any hats. -/

namespace Levine.RankSeven.TetrahedralRows

open Anchor Quotient CutSpace FiniteGame QuotientBridge QuotientSymmetry RankEightIdentification SpaceCensus Finset
open scoped BigOperators Classical
open private bits_write from Levine.RankEightPhysical

private theorem observation_mean {n : ℕ} (i j : Point→Fin n) (k : Fin 37)
    (image : LinearMap.range (projected i j)=decode (Archive.basis 7 k.val))
    (g : (Point→Bit)→ℤ)
    (small : let T:=Ambient.physicalSpace (r:=7) (k:=k.val) (LinearMap.range (cutMap i j))
      (∑ x:T,g (Ambient.packed 7 k.val x.val))≤6*(Fintype.card T:ℤ)) :
    (∑ x : Word n,g (cutMap i j ((physicalWord n).symm x)))≤6*(wordCount n:ℤ) := by
  let F := cutMap i j
  let S := LinearMap.range F
  let T := Ambient.physicalSpace (r:=7) (k:=k.val) S
  let e := Spectrum.charts i j image (Ambient.seven_rank k)
  have eq : (∑ x:T,g (Ambient.packed 7 k.val x.val))=∑ c:S,g c.val :=
    Equiv.sum_comp e.toEquiv (fun c:S=>g c.val)
  have move (a b : Fintype S) : (∑ c∈@univ S a,g c.val)=∑ c∈@univ S b,g c.val := by
    cases Subsingleton.elim a b;rfl
  have small' : rangeSum F g≤6*(Nat.card S:ℤ) := by
    rw [show rangeSum F g=(∑ c:S,g c.val) from move _ _,←eq,Nat.card_eq_fintype_card,
      Fintype.card_congr e.symm.toEquiv]
    exact small
  have count := uniform_image_sum F (fun _=>(1:ℤ))
  simp only [QuotientBridge.rangeSum,sum_const,card_univ,nsmul_eq_mul,mul_one,←Nat.card_eq_fintype_card] at count
  rw [Equiv.sum_comp (physicalWord n).symm (fun x=>g (F x))]
  calc
    (∑ x,g (F x)) = (Nat.card (LinearMap.ker F):ℤ)*rangeSum F g := uniform_image_sum F g
    _ ≤ (Nat.card (LinearMap.ker F):ℤ)*(6*Nat.card S) := mul_le_mul_of_nonneg_left small' (by positivity)
    _ = 6*((Nat.card (LinearMap.ker F):ℤ)*Nat.card (LinearMap.range F)) := by dsimp [S];ring
    _ = _ := by rw [←count,Nat.card_eq_fintype_card,observation_count]

def readGenuine (a : Fin 16) (s : Fin 3) : (Point→Bit)→ₗ[Bit] Cube 12 :=
  (RankEight.Packing.read .tetrahedron).comp ((reorder (RankEight.Reorder.change s)).comp (reorder (change (group a))))

def genuineMap (a : Fin 16) (s : Fin 3) : Q→ₗ[Bit] Cube 12 :=
  (readGenuine a s).comp (Ambient.packed 7 (row a).val)

def score (a : Fin 16) (s : Fin 3) (x : Q) := RankEight.score .tetrahedron (encode (genuineMap a s x))

theorem uniform_genuine {n : ℕ} (d : Levine.Catalogue.Diagram n) (a : Fin 16)
    (image : LinearMap.range (projected d.first d.second)=decode (Archive.basis 7 (row a).val))
    (placed : let L:=points (change (group a))
      RankEight.Packing.Placed .tetrahedron (d.first ∘ L) (d.second ∘ L))
    (small : let T:=Ambient.physicalSpace (r:=7) (k:=(row a).val) (LinearMap.range (cutMap d.first d.second))
      ∀ s : Fin 3,(∑ x:T,score a s x.val)≤6*(Fintype.card T:ℤ)) :
    VisibleCensus.priceCheck d (fun _=>1) := by
  apply price_of_total
  intro f
  let E := change (group a)
  let L := points E
  let i := d.first ∘ L
  let j := d.second ∘ L
  let f' (x : Word n) := (f x).comp E.toLinearMap
  obtain ⟨s,bound⟩ := Levine.Tetrahedron.uniform_total i j placed f'
  have perm (x : Word n) : (∑ v,value i j f' x v)=∑ v,value d.first d.second f x v :=
    L.sum_comp (fun v=>value d.first d.second f x v)
  simp only [perm] at bound
  apply bound.trans
  let I := i ∘ points (RankEight.Reorder.change s)
  let J := j ∘ points (RankEight.Reorder.change s)
  have shape : RankEight.Packing.Placed .tetrahedron I J := RankEight.Reorder.placed s i j placed
  let G (c : Point→Bit) := RankEight.score .tetrahedron (encode (readGenuine a s c))
  apply le_trans _ (observation_mean d.first d.second (row a) image G (small s))
  apply sum_le_sum
  intro x _
  apply (RankEight.Reorder.penalized s (active i j x)).trans
  have h := RankEight.Packing.penalized_bound (RankEight.Packing.packedMap .tetrahedron I J ((physicalWord n).symm x))
  rw [bits_write _ _ _ shape] at h
  exact h

end Levine.RankSeven.TetrahedralRows
