import Levine.RankSevenData.GluePhysical

/-! A nonroot old hat contributes its coordinate vector. The root and
all unmarked hats contribute zero. Thus an exterior edge with two old
endpoints contributes the XOR of two distinct labels, and an edge with
one old endpoint contributes a single label. -/

namespace Levine.RankSeven.GlueLabels

open Anchor Quotient QuotientBridge GraphicMinor RankEight.Fourier SpaceCensus Finset
open scoped BigOperators Classical

def flag {n c : ℕ} (hat : Fin c ↪ Fin n) (a : Fin n) : Cube c :=
  fun j=>if a=hat j then 1 else 0

def label {n c : ℕ} (hat : Fin c ↪ Fin n) (a : Fin n) := encode (flag hat a)

def singles (c : ℕ) := 0::(List.range c).map (fun j=>2^j)

def pairs (c : ℕ) := (singles c).flatMap
  (fun a=>((singles c).filter (fun b=>decide (a<b))).map (fun b=>a ^^^ b))

def options (c : ℕ) : ℕ→List ℕ
  | 0 => [0]
  | 1 => singles c
  | _+2 => pairs c

theorem at_hat {n c : ℕ} (hat : Fin c ↪ Fin n) (j : Fin c) : label hat (hat j)=2^j.val := by
  have eq : flag hat (hat j)=coordinate j := by
    funext i
    simp [flag,coordinate,Pi.single_apply,hat.injective.eq_iff,eq_comm]
  change encode (flag hat (hat j))=_
  rw [eq]
  simpa only [←word_val] using congrArg Fin.val (Codes.word_coordinate j)

theorem absent {n c : ℕ} (hat : Fin c ↪ Fin n) (a : Fin n) (no : a∉Set.range hat) :
    label hat a=0 := by
  have eq : flag hat a=0 := by
    funext j
    have ne : a≠hat j := fun e=>no ⟨_,e.symm⟩
    simp [flag,ne]
  simp [label,eq,encode]

private theorem member {n c : ℕ} (hat : Fin c ↪ Fin n) (a : Fin n) : label hat a∈singles c := by
  by_cases h:a∈Set.range hat
  · obtain ⟨j,rfl⟩:=h
    apply List.mem_cons_of_mem
    rw [at_hat]
    exact List.mem_map.mpr ⟨j.val,List.mem_range.mpr j.isLt,rfl⟩
  · simp [singles,absent hat a h]

private theorem distinct_labels {n c : ℕ} (hat : Fin c ↪ Fin n) (root : Fin n)
    (root_ne : ∀ j,hat j≠root) {a b : Fin n} (ha : a∈GluePhysical.oldSet hat root)
    (hb : b∈GluePhysical.oldSet hat root) (different : a≠b) : label hat a≠label hat b := by
  intro eq
  have flags:=GlueProjected.encode_injective c eq
  have nz (j : Fin c) (z : Fin n) (hit : flag hat z j=1) : z=hat j := by
    by_contra no
    simp [flag,no] at hit
  have ka : a=root ∨ ∃ j,a=hat j := by
    simpa [GluePhysical.oldSet,eq_comm] using ha
  have kb : b=root ∨ ∃ j,b=hat j := by
    simpa [GluePhysical.oldSet,eq_comm] using hb
  rcases ka with rfl|⟨j,rfl⟩
  · rcases kb with rfl|⟨j,rfl⟩
    · exact different rfl
    · exact root_ne j (nz j _ (by rw [flags];simp [flag])).symm
  · exact different (nz j b (by rw [←flags];simp [flag])).symm

theorem legal {n c t : ℕ} (hat : Fin c ↪ Fin n) (root : Fin n) (root_ne : ∀ j,hat j≠root)
    (p q : Fin t→Fin n) (different : ∀ j,p j≠q j) (j : Fin t) :
    label hat (p j) ^^^ label hat (q j) ∈ options c (GlueParity.oldCount p q (GluePhysical.oldSet hat root) j) := by
  let O:=GluePhysical.oldSet hat root
  have outside (a : Fin n) (no : a∉O) : label hat a=0 := absent _ _ ((GluePhysical.outside_iff hat root a).mp no).2
  by_cases p0:p j∈O <;> by_cases q0:q j∈O
  · have ne:=distinct_labels hat root root_ne p0 q0 (different j)
    change _ ∈ options c ((if p j∈O then 1 else 0)+(if q j∈O then 1 else 0))
    rw [if_pos p0,if_pos q0]
    apply List.mem_flatMap.mpr
    rcases lt_or_gt_of_ne ne with smaller|larger
    · exact ⟨_,member hat _,List.mem_map.mpr ⟨_,List.mem_filter.mpr ⟨member hat _,decide_eq_true smaller⟩,rfl⟩⟩
    · exact ⟨_,member hat _,List.mem_map.mpr ⟨_,List.mem_filter.mpr ⟨member hat _,decide_eq_true larger⟩,Nat.xor_comm _ _⟩⟩
  · change _ ∈ options c ((if p j∈O then 1 else 0)+(if q j∈O then 1 else 0))
    simpa only [if_pos p0,if_neg q0,add_zero,options,outside _ q0,Nat.xor_zero] using member hat (p j)
  · change _ ∈ options c ((if p j∈O then 1 else 0)+(if q j∈O then 1 else 0))
    simpa only [if_neg p0,if_pos q0,zero_add,options,outside _ p0,Nat.zero_xor] using member hat (q j)
  · change _ ∈ options c ((if p j∈O then 1 else 0)+(if q j∈O then 1 else 0))
    simp [p0,q0,options,outside _ p0,outside _ q0]

theorem boundary {n c t : ℕ} (hat : Fin c ↪ Fin n) (p q : Fin t→Fin n) (u : Cube t) :
    (fun i=>dot (GlueParity.star p q (hat i)) u)=
    ∑ j,u j • (flag hat (p j)+flag hat (q j)) := by
  funext i
  simp only [dot,GlueParity.star,Finset.sum_apply,Pi.smul_apply,Pi.add_apply,flag,smul_eq_mul]
  apply sum_congr rfl
  intro j _
  rw [mul_comm]
  simp only [eq_comm]

end Levine.RankSeven.GlueLabels
