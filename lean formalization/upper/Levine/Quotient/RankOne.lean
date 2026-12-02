import Levine.Quotient.OrbitData
import Levine.Quotient.Symmetry
import Mathlib.FieldTheory.Finiteness

/-! Every nonzero quotient vector with leader distance less than seven is
equivalent, under a four-coordinate change of basis, to one of twelve
specified vectors. These twelve orbits are pairwise distinct. On a
one-dimensional binary space the mean distance is half the distance of
its unique nonzero member. -/

namespace Levine.QuotientRankOne

open Anchor QuotientBridge QuotientOrbitData QuotientSymmetry Finset
open scoped BigOperators

def unpack (w : ℕ) : Coordinates := fun j ↦ if w.testBit j.val then 1 else 0

private theorem unpack_encode (q : Coordinates) : unpack (Quotient.encode q) = q := by
  funext j
  unfold unpack
  rw [encode_testBit]
  exact (by decide : ∀ b : Bit, (if decide (b ≠ 0) then (1:Bit) else 0) = b) _

private theorem encode_lt {d : ℕ} (q : Quotient.Cube d) : Quotient.encode q < 2^d := by
  induction d with
  | zero => simp [Quotient.encode]
  | succ d ih =>
    have he := Quotient.encode_cons (q 0) (Fin.tail q)
    rw [Fin.cons_self_tail] at he
    rw [he, pow_succ]
    have h := ih (Fin.tail q)
    split <;> omega

private def changeBasis (g : G) (v : Four) : Four :=
  match g.val with
  | 0 => (![v.1 1, v.1 0, v.1 2], v.2)
  | 1 => (![v.1 0, v.1 2, v.1 1], v.2)
  | 2 => (![v.1 0, v.1 1, v.2], v.1 2)
  | _ => (![v.1 0 + v.1 1, v.1 1, v.1 2], v.2)

def generator (g : G) : Four ≃ₗ[Bit] Four where
  toFun := changeBasis g
  invFun := changeBasis g
  left_inv := (by decide : ∀ g v, changeBasis g (changeBasis g v) = v) g
  right_inv := (by decide : ∀ g v, changeBasis g (changeBasis g v) = v) g
  map_add' := (by decide : ∀ g v u, changeBasis g (v+u) = changeBasis g v + changeBasis g u) g
  map_smul' := (by decide : ∀ (g : G) (k : Bit) v, changeBasis g (k • v) = k • changeBasis g v) g

private def single (j : Fin 11) : Coordinates := fun i ↦ if j=i then 1 else 0

private theorem column_correct : ∀ (g : G) (j : Fin 11),
    action (generator g) (single j) = unpack (column g j.val) := by decide

private theorem unpack_zero : unpack 0 = 0 := by funext j; simp [unpack]

private theorem unpack_xor (w u : ℕ) : unpack (w ^^^ u) = unpack w + unpack u := by
  funext j
  simp only [unpack, Nat.testBit_xor, Pi.add_apply]
  generalize w.testBit j.val = b
  generalize u.testBit j.val = c
  cases b <;> cases c <;> decide

private theorem unpack_aux (g : G) (w n : ℕ) :
    unpack (stepAux g w n) = ∑ j : Fin n, if w.testBit j.val then unpack (column g j.val) else 0 := by
  induction n with
  | zero => simp [stepAux, unpack_zero]
  | succ n ih =>
    rw [Fin.sum_univ_castSucc]
    simp only [Fin.coe_castSucc, Fin.val_last, stepAux]
    split <;> simp_all only [unpack_xor, add_zero]

theorem step_spec (g : G) (w : ℕ) : action (generator g) (unpack w) = unpack (step g w) := by
  have hd : (∑ j, (unpack w j) • single j) = unpack w := by
    funext k
    simp [Finset.sum_apply, single, smul_eq_mul, mul_ite]
  rw [← hd, map_sum, step, unpack_aux]
  apply sum_congr rfl
  intro j _
  rw [map_smul, column_correct]
  unfold unpack
  split <;> simp_all

private theorem coverWord (w : ℕ) (hw : w < 2048) (h0 : w ≠ 0) (hb : w ≠ 1207) :
    ∃ r ∈ representatives, ∃ e : Four ≃ₗ[Bit] Four, action e (unpack r) = unpack w := by
  by_cases hr : w ∈ representatives
  · exact ⟨w,hr,LinearEquiv.refl Bit Four, action_refl _⟩
  · let p := step (pick w) w
    obtain ⟨hp,hp0,hpb,hlt⟩ := descending_step w hw h0 hb hr
    obtain ⟨r,hr',e,he⟩ := coverWord p hp hp0 hpb
    refine ⟨r,hr',(generator (pick w)).symm.trans e,?_⟩
    rw [← action_comp, he]
    change action (generator (pick w)).symm (unpack (step (pick w) w)) = _
    rw [← step_spec, action_inverse]
termination_by height w

theorem cover (q : Coordinates) (hq : q ≠ 0) (hl : Quotient.leader q < 7) :
    ∃ r ∈ representatives, ∃ e : Four ≃ₗ[Bit] Four, action e (unpack r) = q := by
  let w := Quotient.encode q
  have he : unpack w = q := unpack_encode q
  have hw : w < 2048 := encode_lt q
  have h0 : w ≠ 0 := by intro h; exact hq (he.symm.trans (h ▸ unpack_zero))
  have hb : w ≠ 1207 := by
    intro h
    have hd : Quotient.leader (unpack 1207) = 7 := by decide
    rw [← he, h, hd] at hl
    omega
  simpa only [he] using coverWord w hw h0 hb

private theorem eligible_representatives : representatives.all
    (fun r ↦ decide (unpack r ≠ 0 ∧ Quotient.leader (unpack r) < 7)) = true := by decide

theorem eligible_iff (w : ℕ) (hw : w < 2048) :
    unpack w ≠ 0 ∧ Quotient.leader (unpack w) < 7 ↔ w ≠ 0 ∧ w ≠ 1207 := by
  constructor
  · rintro ⟨hn,hl⟩
    constructor
    · rintro rfl
      exact hn unpack_zero
    · rintro rfl
      exact (by decide : ¬ Quotient.leader (unpack 1207) < 7) hl
  · rintro ⟨hn,hb⟩
    obtain ⟨r,hr,e,he⟩ := coverWord w hw hn hb
    have hp := of_decide_eq_true (List.all_eq_true.mp eligible_representatives r hr)
    rw [← he, leader_action]
    refine ⟨?_,hp.2⟩
    intro hz
    exact hp.1 ((actionEquiv e).injective (hz.trans (actionEquiv e).map_zero.symm))

theorem eligible_count :
    ((univ : Finset (Fin 2048)).filter (fun w ↦ unpack w.val ≠ 0 ∧
      Quotient.leader (unpack w.val) < 7)).card = 2046 := by
  have hset : (univ : Finset (Fin 2048)).filter (fun w ↦ unpack w.val ≠ 0 ∧
      Quotient.leader (unpack w.val) < 7) = (univ.erase 0).erase 1207 := by
    ext w
    simp only [mem_filter, mem_univ, true_and, eligible_iff w.val w.isLt, mem_erase, and_true]
    simp only [← Fin.val_ne_iff]
    exact and_comm
  rw [hset, card_erase_of_mem (by simp), card_erase_of_mem (mem_univ _), card_univ,
    Fintype.card_fin]

theorem cover_space (W : Submodule Bit Coordinates) [Fintype W]
    (hd : Module.finrank Bit W = 1)
    (hm : 2 * (∑ q : W, Quotient.leader q.val) < 7 * (Fintype.card W : ℤ)) :
    ∃ r ∈ representatives, ∃ e : Four ≃ₗ[Bit] Four,
      ∀ q : Coordinates, q ∈ W ↔ q = 0 ∨ q = action e (unpack r) := by
  classical
  have hc : Fintype.card W = 2 := by
    have hh := Module.card_eq_pow_finrank (K := Bit) (V := W)
    simpa only [hd, pow_one, show Fintype.card Bit = 2 by decide] using hh
  letI : Nontrivial W := Fintype.one_lt_card_iff_nontrivial.mp (by omega)
  obtain ⟨v,hv⟩ := exists_ne (0:W)
  have hv' : v.val ≠ 0 := fun h ↦ hv (Subtype.ext h)
  have hu : (univ : Finset W) = {0,v} := by
    apply Eq.symm
    apply Finset.eq_of_subset_of_card_le (subset_univ _)
    rw [card_univ, hc, card_pair hv.symm]
  have hs : (∑ q : W, Quotient.leader q.val) = Quotient.leader v.val := by
    rw [hu, sum_insert (by simpa using hv.symm), sum_singleton]
    change Quotient.leader 0 + Quotient.leader v.val = _
    rw [show Quotient.leader 0 = 0 by decide, zero_add]
  rw [hs, hc] at hm
  obtain ⟨r,hr,e,he⟩ := cover v.val hv' (by omega)
  refine ⟨r,hr,e,?_⟩
  intro q
  rw [he]
  constructor
  · intro hq
    have hmem := mem_univ (⟨q,hq⟩ : W)
    rw [hu, mem_insert, mem_singleton] at hmem
    exact hmem.imp (congrArg Subtype.val) (congrArg Subtype.val)
  · rintro (rfl | rfl)
    · exact W.zero_mem
    · exact v.2

def representative : Fin 12 → ℕ := ![1,3,7,11,15,27,31,54,55,93,183,207]

private def moments : Fin 12 → ℕ :=
  ![833397844880, 6103884311440, 102820612991888, 34985888443280, 586696224484240, 8105926863760, 69020611832720, 582705946569616, 9905055671380880, 1185887284112, 168377882534423440, 12096204778384]

private theorem moment_values : ∀ i : Fin 12, fingerprint (unpack (representative i)) =
    moments i := by decide

theorem distinct {i j : Fin 12} (e : Four ≃ₗ[Bit] Four)
    (h : action e (unpack (representative i)) = unpack (representative j)) : i = j := by
  have he := fingerprint_action e (unpack (representative i))
  rw [h, moment_values, moment_values] at he
  exact (by decide : Function.Injective moments) he.symm

theorem unique_class (q : Coordinates) (hn : q ≠ 0) (hl : Quotient.leader q < 7) :
    ∃! i : Fin 12, ∃ e : Four ≃ₗ[Bit] Four, action e (unpack (representative i)) = q := by
  obtain ⟨r,hr,e,he⟩ := cover q hn hl
  have hlist : representatives.all (fun r ↦ decide (∃ i : Fin 12, representative i = r)) = true :=
    by decide
  obtain ⟨i,rfl⟩ := of_decide_eq_true (List.all_eq_true.mp hlist r hr)
  refine ⟨i,⟨e,he⟩,?_⟩
  rintro j ⟨f,hf⟩
  apply distinct (e.symm.trans f)
  rw [← action_comp, hf, ← he, action_inverse]

end Levine.QuotientRankOne
