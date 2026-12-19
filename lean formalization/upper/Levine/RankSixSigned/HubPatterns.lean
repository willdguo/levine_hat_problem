import Levine.RankSixSigned.HubData
import Levine.RankSixSigned.HubSigns
import Levine.PhysicalCutMaskStars
import Levine.PhysicalCutMaskCoordinates
import Levine.Quotient.CensusBoolean

/-! On the four specified cut spaces over chart 251, the two endpoints
of the central edge determine all other incident hats once every edge
touches one of those two endpoints.

Set the central cut bit to zero. The two hubs then have the same colour.
Each proposed leaf is itself a cut, and no cut with central bit zero
can separate two edges of the leaf. These two facts identify its entire
star. This argument also allows unused hats in the ambient word. -/
namespace Levine.RankSixSigned

open Anchor CutSpace GraphRankOne QuotientBridge SpaceCensus PhysicalCutMasks
open private stars_actual from Levine.PhysicalCutMaskStars

set_option maxHeartbeats 2200000
set_option maxRecDepth 65536
set_option exponentiation.threshold 16384
set_option Elab.async false

private def cuts251 (d : ℕ) := starWords (hubMask d) (field (r := 6) 251)

private def firstHub (w : ℕ) := w.testBit 1 && !w.testBit 14

private def leafOK (words : List ℕ) (w : ℕ) :=
  (!w.testBit 1 && (List.finRange 15).any (fun u => w.testBit u.val)) &&
    decide (w ∈ words) &&
    words.all fun z => z.testBit 1 || (z &&& w == 0) || (z &&& w == w)

private def valid (d : ℕ) :=
  let leaves := hubLeaves d
  let words := cuts251 d
  ((words.filter firstHub == hubChoices d) &&
    leaves.all (leafOK words)) &&
  (List.finRange 15).all (fun u => u == 1 || leaves.any (fun w => w.testBit u.val)) &&
  (hubChoices d).all fun a => decide ((a :: (a ^^^ 32765) :: leaves).Nodup)

set_option maxHeartbeats 0 in
private theorem valid0 : valid 0 = true := by kernel_check_true

set_option maxHeartbeats 0 in
private theorem valid36 : valid 36 = true := by kernel_check_true

set_option maxHeartbeats 0 in
private theorem valid52 : valid 52 = true := by kernel_check_true

set_option maxHeartbeats 0 in
private theorem valid136 : valid 136 = true := by kernel_check_true

private theorem verified (d : ℕ) (h : d ∈ [0,36,52,136]) : valid d = true := by
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl | rfl | rfl | rfl
  · exact valid0
  · exact valid36
  · exact valid52
  · exact valid136

variable {d n : ℕ} {i j : Point → Fin n}

private theorem small {z : ℕ} (h : z ∈ cuts251 d) : z < 2^15 := by
  obtain ⟨x,_,rfl⟩ := List.mem_map.mp h
  exact field_small _ _

private theorem colours (rep : Represents 6 251 (hubMask d) i j)
    {w : ℕ} (h : w ∈ cuts251 d) :
    ∃ X : Observations n, ∀ u : Fin 15,
      w.testBit u.val = true ↔ X (i (numbered u)) ≠ X (j (numbered u)) := by
  obtain ⟨x,hx,rfl⟩ := List.mem_map.mp h
  obtain ⟨X,e⟩ := (rep x).mp (List.mem_filter.mp hx).2
  rw [← field_read] at e
  refine ⟨X,fun u => ?_⟩
  have cut := congrFun e (numbered u)
  simp only [GradientMask.signBits,GradientMask.cutBits,numbered.symm_apply_apply] at cut
  exact (by decide : ∀ (a b : Bit) (x : Bool),
    a+b = (if x then 1 else 0) → (x = true ↔ a ≠ b)) _ _ _ cut

private theorem incident {k a b : Fin n} (ne : a ≠ b) :
    (decide (k = a) != decide (k = b)) = true ↔ k = a ∨ k = b := by
  by_cases ha : k = a <;> by_cases hb : k = b <;> simp_all

private def touchesBoth (i j : Point → Fin n) :=
  ∀ u : Fin 15, i (numbered u) = i hub ∨ i (numbered u) = j hub ∨
    j (numbered u) = i hub ∨ j (numbered u) = j hub

/-- A colour change on the leaf supplies a nonhub endpoint. Its star
cannot contain another edge, since that would force a colour change
there too. Indivisibility gives the reverse inclusion. -/
private theorem leaf_realized (rep : Represents 6 251 (hubMask d) i j)
    (touch : touchesBoth i j) (tag : Fin n → ℕ)
    (mem : ∀ k, tag k ∈ cuts251 d)
    (read : ∀ k (u : Fin 15), (tag k).testBit u.val = true ↔
        k = i (numbered u) ∨ k = j (numbered u))
    (w : ℕ) (ok : leafOK (cuts251 d) w = true) :
    ∃ k, tag k = w := by
  simp only [leafOK, Bool.and_eq_true, Bool.not_eq_true', decide_eq_true_eq] at ok
  obtain ⟨⟨⟨quiet,marked⟩,member⟩,whole⟩ := ok
  obtain ⟨X,hX⟩ := colours rep member
  have same : X (i hub) = X (j hub) := by
    by_contra h
    have t := (hX 1).mpr h
    exact Bool.false_ne_true (quiet.symm.trans t)
  obtain ⟨u,_,hit⟩ := List.any_eq_true.mp marked
  have neq := (hX u).mp hit
  have pick : ∃ k, (tag k).testBit u.val = true ∧ X k ≠ X (i hub) := by
    by_cases h : X (i (numbered u)) = X (i hub)
    · exact ⟨_, (read _ u).mpr (Or.inr rfl), fun z => neq (h.trans z.symm)⟩
    · exact ⟨_, (read _ u).mpr (Or.inl rfl), h⟩
  obtain ⟨k,here,diff⟩ := pick
  have off : (tag k).testBit 1 = false := by
    apply Bool.eq_false_iff.mpr
    intro h
    rcases (read k 1).mp h with eq | eq
    · exact diff (congrArg X eq)
    · exact diff ((congrArg X eq).trans same.symm)
  have inside : tag k &&& w = w := by
    have h := List.all_eq_true.mp whole (tag k) (mem k)
    simp only [off, Bool.false_or, Bool.or_eq_true, beq_iff_eq] at h
    exact h.resolve_left (fun e => by
      have bit := congrArg (fun t : ℕ => t.testBit u.val) e
      simp [here,hit] at bit)
  refine ⟨k, Nat.eq_of_testBit_eq fun t => ?_⟩
  by_cases ht : t < 15
  · let v : Fin 15 := ⟨t,ht⟩
    apply Bool.eq_iff_iff.mpr
    constructor
    · intro h
      apply (hX v).mpr
      have atHat := (read k v).mp h
      have meet : X (i (numbered v)) = X (i hub) ∨ X (j (numbered v)) = X (i hub) := by
        rcases touch v with h | h | h | h
        · exact Or.inl (congrArg X h)
        · exact Or.inl ((congrArg X h).trans same.symm)
        · exact Or.inr (congrArg X h)
        · exact Or.inr ((congrArg X h).trans same.symm)
      intro e
      apply diff
      rcases atHat with p | p <;> rw [p] <;> rcases meet with h | h
      · exact h
      · exact e.trans h
      · exact e.symm.trans h
      · exact h
    · intro h
      have eq := congrArg (fun z : ℕ => z.testBit t) inside
      simpa only [Nat.testBit_and,h,Bool.and_true] using eq
  · have bound : 2^15 ≤ (2:ℕ)^t := Nat.pow_le_pow_right (by decide) (by omega)
    rw [Nat.testBit_lt_two_pow ((small (mem k)).trans_le bound),
      Nat.testBit_lt_two_pow ((small member).trans_le bound)]

private theorem opposite {a b x y k : Fin n} (ne : a ≠ b)
    (outside : k ≠ a ∧ k ≠ b)
    (endpoint : k = x ∨ k = y) (touch : x = a ∨ x = b ∨ y = a ∨ y = b)
    (A B : Bool) (left : A = true ↔ a = x ∨ a = y)
    (right : B = true ↔ b = x ∨ b = y) :
    B = (A ^^ true) := by
  cases A <;> cases B <;> grind

private theorem carries_of_tags (tag : Fin n → ℕ)
    (read : ∀ k (u : Fin 15), (tag k).testBit u.val = true ↔
        k = i (numbered u) ∨ k = j (numbered u))
    (s : List ℕ) (nd : s.Nodup)
    (mem : ∀ w ∈ s, ∃ k, tag k = w) : Carries s i j := by
  choose e he using fun a : Fin s.length => mem _ (s.get_mem a)
  have injective : Function.Injective e := fun a b h =>
    nd.get_inj_iff.mp ((he a).symm.trans ((congrArg tag h).trans (he b)))
  refine ⟨⟨e,injective⟩,fun a v pass => (read (e a) v).mp ?_⟩
  rwa [he]

theorem hub_patterns (d : ℕ) (selected : d ∈ [0,36,52,136])
    (different : ∀ v, i v ≠ j v)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis 6 251))
    (rank : Module.finrank Bit (decode (Archive.basis 6 251)) = 6)
    (rep : Represents 6 251 (hubMask d) i j)
    (touch : ∀ u : Fin 15, i (numbered u) = i hub ∨ i (numbered u) = j hub ∨
      j (numbered u) = i hub ∨ j (numbered u) = j hub) :
    ∃ a ∈ hubChoices d, Carries (a :: (a ^^^ 32765) :: hubLeaves d) i j ∧
      ((∀ u : Fin 15, a.testBit u.val = true ↔ i hub = i (numbered u) ∨ i hub = j (numbered u)) ∨
       (∀ u : Fin 15, a.testBit u.val = true ↔ j hub = i (numbered u) ∨ j hub = j (numbered u))) := by
  have ok := verified d selected
  simp only [valid,Bool.and_eq_true,beq_iff_eq] at ok
  obtain ⟨⟨⟨choices,leaves⟩,cover⟩,nodup⟩ := ok
  choose tag mem reads using stars_actual rep chart rank (field (r := 6) 251) (field_read 251)
  have read (k : Fin n) (u : Fin 15) : (tag k).testBit u.val = true ↔
      k = i (numbered u) ∨ k = j (numbered u) := by
    rw [reads]
    exact incident (different _)
  have realize (w : ℕ) (hw : w ∈ hubLeaves d) : ∃ k, tag k = w :=
    leaf_realized rep touch tag mem read w (List.all_eq_true.mp leaves w hw)
  have l : (tag (i hub)).testBit 1 = true := (read _ 1).mpr (Or.inl rfl)
  have r : (tag (j hub)).testBit 1 = true := (read _ 1).mpr (Or.inr rfl)
  have complement (u : Fin 15) (other : u ≠ 1) :
      (tag (j hub)).testBit u.val = ((tag (i hub)).testBit u.val ^^ true) := by
    have hit := List.all_eq_true.mp cover u (List.mem_finRange _)
    rw [Bool.or_eq_true, beq_iff_eq] at hit
    obtain ⟨w,hw,seen⟩ := List.any_eq_true.mp (hit.resolve_left other)
    obtain ⟨k,hk⟩ := realize w hw
    have test := List.all_eq_true.mp leaves w hw
    simp only [leafOK,Bool.and_eq_true,Bool.not_eq_true'] at test
    have off : (tag k).testBit 1 = false := by
      rw [hk]
      exact test.1.1.1
    have distinct : k ≠ i hub ∧ k ≠ j hub := by
      constructor
      · intro eq
        rw [eq,l] at off
        contradiction
      · intro eq
        rw [eq,r] at off
        contradiction
    have present : (tag k).testBit u.val = true := by rwa [hk]
    exact opposite (different hub) distinct ((read k u).mp present)
      (touch u) _ _ (read _ u) (read _ u)
  have eq : tag (j hub) = tag (i hub) ^^^ 32765 := by
    apply Nat.eq_of_testBit_eq
    intro t
    by_cases ht : t < 15
    · let u : Fin 15 := ⟨t,ht⟩
      have all : ∀ x : Fin 15, (32765:ℕ).testBit x.val = decide (x ≠ 1) := by decide +kernel
      rw [Nat.testBit_xor,show (32765:ℕ).testBit t = decide (u ≠ 1) from all u]
      by_cases h : u = 1
      · have bit : t = 1 := congrArg Fin.val h
        rw [bit,l,r,decide_eq_false (not_not.mpr h)]
        rfl
      · rw [decide_eq_true h]
        exact complement u h
    · have bound : 2^15 ≤ (2:ℕ)^t := Nat.pow_le_pow_right (by decide) (by omega)
      have rhs := Nat.xor_lt_two_pow (small (mem (i hub))) (by decide : 32765 < 2^15)
      rw [Nat.testBit_lt_two_pow ((small (mem (j hub))).trans_le bound),
          Nat.testBit_lt_two_pow (rhs.trans_le bound)]
  have finish (u v : Fin n) (side : u = i hub ∨ u = j hub)
      (central : (tag u).testBit 1 = true)
      (last : (tag u).testBit 14 = false) (stars : tag v = tag u ^^^ 32765) :
      ∃ a ∈ hubChoices d, Carries (a :: (a ^^^ 32765) :: hubLeaves d) i j ∧
      ((∀ u : Fin 15, a.testBit u.val = true ↔ i hub = i (numbered u) ∨ i hub = j (numbered u)) ∨
       (∀ u : Fin 15, a.testBit u.val = true ↔ j hub = i (numbered u) ∨ j hub = j (numbered u))) := by
    have ha : tag u ∈ hubChoices d := by
      rw [← choices]
      exact List.mem_filter.mpr ⟨mem u, by simp [firstHub,central,last]⟩
    refine ⟨tag u,ha,carries_of_tags tag read _
      (of_decide_eq_true (List.all_eq_true.mp nodup _ ha)) ?_, ?_⟩
    swap
    · rcases side with h | h
      · subst u
        exact Or.inl (read _)
      · subst u
        exact Or.inr (read _)
    intro w hw
    rcases List.mem_cons.mp hw with h | rest
    · exact ⟨u,h.symm⟩
    rcases List.mem_cons.mp rest with h | rest
    · exact ⟨v,stars.trans h.symm⟩
    exact realize w rest
  cases h : (tag (i hub)).testBit 14 with
  | false => exact finish (i hub) (j hub) (.inl rfl) l h eq
  | true =>
    have last : (tag (j hub)).testBit 14 = false := by
      have inv := complement 14 (by decide)
      change (tag (j hub)).testBit 14 = ((tag (i hub)).testBit 14 ^^ true) at inv
      rw [inv,h]
      rfl
    apply finish (j hub) (i hub) (.inr rfl) r last
    rw [eq,Nat.xor_assoc,Nat.xor_self,Nat.xor_zero]

end Levine.RankSixSigned
