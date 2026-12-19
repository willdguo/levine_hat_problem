import Levine.LocalDoubleFullGraph
import Levine.LocalDoubleFullRoster

/-! Contract an edge in a graphic space of dimension five. In any
coordinates, every column is a difference between two of at most six
labels. Sending a nonzero column to zero identifies two of these labels,
leaving at most five. Parallel edges may become zero. -/

namespace Levine.LocalDoubleCut.Five

open Anchor CutSpace QuotientBridge RankEight.Fourier GraphicMinor GraphReduction
open Quotient (Cube)
open GraphicMinor.Codes (word)
open scoped BigOperators Classical

set_option maxHeartbeats 1000000

def Labels (c : Fin 15 → Cube 5) :=
  ∃ L : Finset (Cube 5), 0 ∈ L ∧ L.card ≤ 6 ∧
    ∀ e, ∃ u ∈ L, ∃ v ∈ L, u + v = c e

variable {n : ℕ} {i j : Point → Fin n} {c : Fin 15 → Cube 5}

theorem labels (rank : Module.finrank Bit (LinearMap.range (cutMap i j)) = 5)
    (fits : ∀ X, ∃ y, ∀ e, cutMap i j X (numbered e) = pairing (c e) y) :
    Labels c := by
  let F : Cube 5 →ₗ[Bit] (Point → Bit) := LinearMap.pi fun v => pairing (c (numbered.symm v))
  have sub : LinearMap.range (cutMap i j) ≤ LinearMap.range F := by
    rintro _ ⟨X,rfl⟩
    obtain ⟨y,hy⟩ := fits X
    refine ⟨y,?_⟩
    funext v
    change pairing (c (numbered.symm v)) y = _
    simpa only [Equiv.apply_symm_apply] using (hy (numbered.symm v)).symm
  have same : LinearMap.range (cutMap i j) = LinearMap.range F := by
    apply Submodule.eq_of_le_of_finrank_le sub
    simpa [rank,Cube] using F.finrank_range_le
  let A := Set.range (fun a => cutMap i j (vertex a))
  have all : LinearMap.range (cutMap i j) = Submodule.span Bit A := range_vertices _
  obtain ⟨B,inside,card,span,_⟩ := Submodule.exists_finset_span_eq_linearIndepOn Bit A
  choose hat read using fun b : B => inside b.property
  have size : Fintype.card B = 5 := by rw [Fintype.card_coe,card,←all,rank]
  have inj : Function.Injective hat := by
    intro a b he
    exact Subtype.ext ((read a).symm.trans
      ((congrArg (fun h => cutMap i j (vertex h)) he).trans (read b)))
  have gen (u : Fin 5) : ∃ f : B → Bit, ∀ e,
      c e u = ∑ a, f a * cutMap i j (vertex (hat a)) (numbered e) := by
    have mem : F (coordinate u) ∈ LinearMap.range
        (Fintype.linearCombination Bit (fun a : B => a.val)) := by
      have memB : Set.range (fun a : B => a.val) = (B : Set (Point → Bit)) := by
        ext z
        exact ⟨fun ⟨a,h⟩ => h ▸ a.property,fun h => ⟨⟨z,h⟩,rfl⟩⟩
      rw [Fintype.range_linearCombination,memB,span,←all,same]
      exact LinearMap.mem_range_self _ _
    obtain ⟨f,hf⟩ := mem
    refine ⟨f,fun e => ?_⟩
    have he := congrFun hf (numbered e)
    rw [Fintype.linearCombination_apply,Finset.sum_apply] at he
    change _ = pairing (c (numbered.symm (numbered e))) (coordinate u) at he
    rw [Equiv.symm_apply_apply,pairing_coordinate] at he
    simp only [read]
    exact he.symm
  choose f hf using gen
  let label := fun z : Fin n => fun u => ∑ a : B, f u a * (if hat a = z then 1 else 0)
  let L : Finset (Cube 5) := insert 0 (Finset.univ.image fun a : B => fun u => f u a)
  have mem (z : Fin n) : label z ∈ L := by
    by_cases h : ∃ a, hat a = z
    · obtain ⟨a,rfl⟩ := h
      refine Finset.mem_insert_of_mem (Finset.mem_image.mpr ⟨a,Finset.mem_univ _,?_⟩)
      funext u
      simp [label,inj.eq_iff]
    · push_neg at h
      have zero : label z = 0 := by funext u; simp [label,h]
      exact Finset.mem_insert.mpr (Or.inl zero)
  refine ⟨L,Finset.mem_insert_self _ _,?_,fun e =>
    ⟨_,mem (i (numbered e)),_,mem (j (numbered e)),?_⟩⟩
  · exact (Finset.card_insert_le _ _).trans (Nat.succ_le_succ
      (Finset.card_image_le.trans (by rw [Finset.card_univ,size])))
  · funext u
    simp only [Pi.add_apply,hf,star_value,mul_add,Finset.sum_add_distrib,label]

theorem contracted (support : Labels c) (e : Fin 15) (nz : c e ≠ 0)
    (f : Cube 5 →ₗ[Bit] Cube 4) (kill : f (c e) = 0) :
    ∃ m ∈ Full.Roster.masks, ∀ j, m.testBit (word (f (c j))).val = true := by
  obtain ⟨L,zero,size,hit⟩ := support
  obtain ⟨u,hu,v,hv,he⟩ := hit e
  have double {d : ℕ} (x : Cube d) : x + x = 0 := by
    funext j
    exact (by decide : ∀ a : Bit, a+a=0) (x j)
  have lt : (L.image f).card < L.card := by
    refine lt_of_le_of_ne Finset.card_image_le ?_
    intro eq
    have h : f u = f v := add_right_cancel
      (show f u + f v = f v + f v by rw [← map_add,he,kill,double])
    have uv := Finset.card_image_iff.mp eq hu hv h
    exact nz (he.symm.trans (by rw [uv,double]))
  let S := (L.image f).erase 0
  have z : (0 : Cube 4) ∈ L.image f := Finset.mem_image.mpr ⟨0,zero,map_zero _⟩
  have small : Fintype.card S ≤ Fintype.card (Fin 4) := by
    rw [Fintype.card_coe,Fintype.card_fin]
    unfold S
    rw [Finset.card_erase_of_mem z]
    omega
  obtain ⟨put⟩ := Function.Embedding.nonempty_of_card_le small
  let b := Function.extend put (fun a : S => a.val) (fun _ => 0)
  have fits (x : Cube 5) (hx : x ∈ L) : atom b (f x) := by
    by_cases h : f x = 0
    · exact Or.inl h
    let a : S := ⟨f x,Finset.mem_erase.mpr ⟨h,Finset.mem_image.mpr ⟨x,hx,rfl⟩⟩⟩
    exact Or.inr ⟨put a,(put.injective.extend_apply (fun x : S => x.val) (fun _ => 0) a).symm⟩
  obtain ⟨m,hm,contains⟩ := Full.Roster.covers (word (b 0)) (word (b 1)) (word (b 2)) (word (b 3))
  refine ⟨m,hm,fun j => ?_⟩
  obtain ⟨a,ha,x,hx,re⟩ := hit j
  have good := Dual.mask_pair b (f (c j))
    ⟨_,_,fits a ha,fits x hx,by rw [←map_add,re]⟩
  have ok := congrArg (fun q : ℕ => q.testBit (word (f (c j))).val) contains
  dsimp only at ok
  rw [Nat.testBit_and,good,Bool.true_and] at ok
  exact ok

end Levine.LocalDoubleCut.Five
