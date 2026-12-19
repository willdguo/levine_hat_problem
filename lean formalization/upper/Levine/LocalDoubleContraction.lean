import Levine.LocalDoubleFullGraph
import Levine.LocalDoubleFullRoster

/-! Contract any list of q edges before applying the four-coordinate
graphic test. The kernel of the q edge evaluations has dimension at
least four. Every word in this kernel must be captured by the proposed
four-coordinate description. The resulting graph can have loops. -/

namespace Levine.LocalDoubleCut.Contraction

open Anchor CutSpace QuotientBridge RankEight.Fourier GraphicMinor GraphReduction
open Quotient (Cube)
open GraphicMinor.Codes (word)
open scoped BigOperators Classical

set_option maxHeartbeats 1200000

private def Labels (c : Fin 15 → Cube 4) :=
  ∃ L : Finset (Cube 4), 0 ∈ L ∧ L.card ≤ 5 ∧
    ∀ e, ∃ u ∈ L, ∃ v ∈ L, u + v = c e

variable {n : ℕ} {i j : Point → Fin n} {c : Fin 15 → Cube 4}

private theorem labels (rank : Module.finrank Bit (LinearMap.range (cutMap i j)) = 4)
    (fits : ∀ X, ∃ y, ∀ e, cutMap i j X (numbered e) = pairing (c e) y) :
    Labels c := by
  let F : Cube 4 →ₗ[Bit] (Point → Bit) := LinearMap.pi fun v => pairing (c (numbered.symm v))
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
  have size : Fintype.card B = 4 := by rw [Fintype.card_coe,card,←all,rank]
  have inj : Function.Injective hat := by
    intro a b he
    exact Subtype.ext ((read a).symm.trans
      ((congrArg (fun h => cutMap i j (vertex h)) he).trans (read b)))
  have gen (u : Fin 4) : ∃ f : B → Bit, ∀ e,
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
  let L : Finset (Cube 4) := insert 0 (Finset.univ.image fun a : B => fun u => f u a)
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

private theorem covers (support : Labels c) :
    ∃ m ∈ Full.Roster.masks, ∀ j, m.testBit (word (c j)).val = true := by
  obtain ⟨L,zero,size,hit⟩ := support
  let S := L.erase 0

  have small : Fintype.card S ≤ Fintype.card (Fin 4) := by
    rw [Fintype.card_coe,Fintype.card_fin]
    unfold S
    rw [Finset.card_erase_of_mem zero]
    omega
  obtain ⟨put⟩ := Function.Embedding.nonempty_of_card_le small
  let b := Function.extend put (fun a : S => a.val) (fun _ => 0)
  have fits (x : Cube 4) (hx : x ∈ L) : atom b x := by
    by_cases h : x = 0
    · exact Or.inl h
    let a : S := ⟨x,Finset.mem_erase.mpr ⟨h,hx⟩⟩
    exact Or.inr ⟨put a,(put.injective.extend_apply (fun x : S => x.val) (fun _ => 0) a).symm⟩
  obtain ⟨m,hm,contains⟩ := Full.Roster.covers (word (b 0)) (word (b 1)) (word (b 2)) (word (b 3))
  refine ⟨m,hm,fun j => ?_⟩
  obtain ⟨a,ha,x,hx,re⟩ := hit j
  have good := Dual.mask_pair b (c j)
    ⟨_,_,fits a ha,fits x hx,re⟩
  have ok := congrArg (fun q : ℕ => q.testBit (word (c j)).val) contains
  dsimp only at ok
  rw [Nat.testBit_and,good,Bool.true_and] at ok
  exact ok

/-- Identify vertices which no coloring constant on the pivot edges
can distinguish. The new cut space is the kernel of the pivot tests. -/
theorem graphic {q : ℕ} (piv : Fin q → Point)
    (rank : Module.finrank Bit (LinearMap.range (cutMap i j)) = 4+q)
    (fits : ∀ X, (∀ a, cutMap i j X (piv a) = 0) →
      ∃ y, ∀ e, cutMap i j X (numbered e) = pairing (c e) y) :
    ∃ m ∈ Full.Roster.masks, ∀ e, m.testBit (word (c e)).val = true := by
  letI : Nonempty (Fin n) := ⟨i (numbered 0)⟩
  let D := {X : Fin n → Bit // ∀ a, cutMap i j X (piv a) = 0}
  let key : Fin n → D → Bit := fun v X => X.val v
  let repr : Fin n → Fin n := fun v => Function.invFun key (key v)
  have same (v : Fin n) : key (repr v) = key v :=
    Function.invFun_eq ⟨v,rfl⟩
  have common (a : Fin q) : repr (i (piv a)) = repr (j (piv a)) := by
    apply congrArg (Function.invFun key)
    funext X
    have hx : X.val (i (piv a)) + X.val (j (piv a)) = 0 := X.property a
    exact (by decide : ∀ u v : Bit, u+v = 0 → u=v) _ _ hx
  let I := repr ∘ i
  let J := repr ∘ j
  have reads (X : Fin n → Bit) : ∃ y, ∀ e,
      cutMap I J X (numbered e) = pairing (c e) y := by
    apply fits (X ∘ repr)
    intro a
    change X (repr (i (piv a))) + X (repr (j (piv a))) = 0
    rw [common]
    exact (by decide : ∀ a : Bit, a+a=0) _
  let T := LinearMap.range (cutMap i j)
  let U := LinearMap.range (cutMap I J)
  let g : T →ₗ[Bit] (Fin q → Bit) := LinearMap.pi fun a =>
    (LinearMap.proj (piv a)).comp T.subtype
  let K := LinearMap.ker g
  have inc (z : K) : z.val.val ∈ U := by
    have van : g z.val = 0 := z.property
    obtain ⟨X,hX⟩ := z.val.property
    have good (a : Fin q) : cutMap i j X (piv a) = 0 := by
      rw [hX]
      exact congrFun van a
    have read (v : Fin n) : X (repr v) = X v := congrFun (same v) ⟨X,good⟩
    refine ⟨X,?_⟩
    rw [← hX]
    funext v
    change X (repr (i v)) + X (repr (j v)) = X (i v) + X (j v)
    rw [read,read]
  let embed : K →ₗ[Bit] U := (T.subtype.comp K.subtype).codRestrict U inc
  have inj : Function.Injective embed := by
    intro x y eq
    have same : x.val.val = y.val.val := congrArg (fun a : U => a.val) eq
    exact Subtype.ext (Subtype.ext same)
  have le : Module.finrank Bit K ≤ Module.finrank Bit U :=
    LinearMap.finrank_le_finrank_of_injective inj
  have drop := g.finrank_range_add_finrank_ker
  have maxDim : Module.finrank Bit (LinearMap.range g) ≤ q := by
    simpa using (LinearMap.range g).finrank_le
  let F : Cube 4 →ₗ[Bit] (Point → Bit) := LinearMap.pi fun v => pairing (c (numbered.symm v))
  have sub : U ≤ LinearMap.range F := by
    rintro _ ⟨X,rfl⟩
    obtain ⟨y,hy⟩ := reads X
    refine ⟨y,?_⟩
    funext v
    change pairing (c (numbered.symm v)) y = _
    simpa only [Equiv.apply_symm_apply] using (hy (numbered.symm v)).symm
  have upper : Module.finrank Bit U ≤ 4 :=
    (Submodule.finrank_mono sub).trans (by simpa [Cube] using F.finrank_range_le)
  change Module.finrank Bit T = 4+q at rank
  change Module.finrank Bit (LinearMap.range g) + Module.finrank Bit K =
    Module.finrank Bit T at drop
  have size : Module.finrank Bit U = 4 := by omega
  exact covers (labels size reads)

end Levine.LocalDoubleCut.Contraction
