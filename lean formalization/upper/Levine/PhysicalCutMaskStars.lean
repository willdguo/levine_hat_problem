import Levine.PhysicalCutMaskPrice
import Levine.LowStarChart
import Levine.GradientMask

/-! Reconstruction can enumerate only the stars which belong to the
actual cut space. Isolated ambient hats are harmless because the chosen
labels include both endpoints of each of the fifteen edges. -/
namespace Levine.PhysicalCutMasks
open Anchor CutSpace QuotientBridge GraphReduction SpaceCensus RankSeven.Ambient

abbrev ChartWords (r : ℕ) := GraphicMinor.Codes.Code (r+4)

def starWords {r : ℕ} (m : ℕ) (field : ChartWords r → ℕ) :=
  ((List.finRange (2^(r+4))).filter fun x => m.testBit x.val).map field

private theorem stars_actual {r k m n : ℕ} {i j : Point → Fin n} (h : Represents r k m i j)
    (image : LinearMap.range (projected i j)=decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k))=r) (field : ChartWords r → ℕ)
    (read : ∀ x,GradientMask.signBits (field x)=packed r k (GraphicMinor.Codes.vector x)) (v : Fin n) :
    ∃ t∈starWords m field,∀ a : Fin 15,t.testBit a.val=(decide (v=i (numbered a)) != decide (v=j (numbered a))) := by
  let z := cutMap i j (vertex v)
  let q : LinearMap.range (cutMap i j) := ⟨z,LinearMap.mem_range_self _ _⟩
  let e := cuts h image rank
  let x := e.symm q
  have eq : packed r k (GraphicMinor.Codes.vector x.val)=z := congrArg Subtype.val (e.apply_symm_apply q)
  refine ⟨field x.val, List.mem_map.mpr ⟨x.val,List.mem_filter.mpr ⟨List.mem_finRange _,x.property⟩,rfl⟩,fun a => ?_⟩
  have bit := congrFun ((read x.val).trans eq) (numbered a)
  simp only [GradientMask.signBits,GradientMask.cutBits,numbered.symm_apply_apply,z,star_value] at bit
  cases ht : (field x.val).testBit a.val <;> by_cases hi : v=i (numbered a) <;> by_cases hj : v=j (numbered a) <;>
    simp_all

theorem reconstruct {r k m n : ℕ} {i j : Point → Fin n} (h : Represents r k m i j)
    (distinct : ∀ v,i v≠j v) (image : LinearMap.range (projected i j)=decode (Archive.basis r k))
    (rank : Module.finrank Bit (decode (Archive.basis r k))=r) (field : ChartWords r → ℕ)
    (read : ∀ x,GradientMask.signBits (field x)=packed r k (GraphicMinor.Codes.vector x))
    (small : ∀ x,field x<2^15) (bySlot : ℕ → List ℕ)
    (cover : ∀ t∈starWords m field,∀ a<15,t.testBit a=true → t &&& (2^a-1)=0 → t∈bySlot a)
    (accept : List ℕ → Bool) (roster : List (List ℕ))
    (pass : LowStarSearch.visit bySlot accept 30 0 0 15 0 []=true)
    (leaf : ∀ ys,accept ys=true → ∃ s∈roster,s.Perm ys) :
    ∃ s∈roster,Nonempty (LowStarChart.Pattern i j s) := by
  choose tag member reads using stars_actual h image rank field read
  obtain ⟨hats,nd,mem,ends⟩ := StarSearch.order_physical i j distinct tag reads (starWords m field) roster
    (fun v _ => member v) (fun t ht => by obtain ⟨x,_,rfl⟩ := List.mem_map.mp ht; exact small x) (by
      intro xs len tags sz nz count
      obtain ⟨ys,good,perm⟩ := LowStarSearch.complete bySlot accept pass xs len
        (fun t ht => cover t (tags t ht)) sz nz count
      obtain ⟨s,hs,hp⟩ := leaf ys good
      exact ⟨s,hs,hp.trans perm⟩)
  exact ⟨hats.map tag,mem,⟨hats,tag,nd,rfl,reads,ends⟩⟩

end Levine.PhysicalCutMasks
