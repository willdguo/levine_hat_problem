import Levine.PhysicalWideMoves
import Levine.RankThreeLowTargetData

/-! A change of coordinates acts on every vertex by the same permutation of
the fifteen edge slots. Apply each generator once to the packed collection
of stars. The four-bit length field admits at most fifteen vertices. -/
namespace Levine.RankThreeLowData

open Anchor CutSpace GraphRankOne LowUnsigned QuotientBridge
open private switchData select_bit from Levine.LowUnsignedTransport

namespace PackedMoves

private def repeatMask (x : ℕ) := x * ((2^225-1)/32767)

private def step (g : Gen) (z : ℕ) :=
  let masks := switchData g
  shiftGroup z (repeatMask masks.1) (repeatMask masks.2.1)
    (repeatMask masks.2.2.1) masks.2.2.2

private def permute : List Gen → ℕ → ℕ
  | [], z => z
  | g :: gs, z => permute gs (step g z)

set_option maxRecDepth 65536 in
set_option maxHeartbeats 0 in
private theorem coordinates : ∀ (g : Gen) (j v : Fin 15),
    let i := 15*j.val+v.val
    let p := 15*j.val+(slotStep g v).val
    let m := switchData g
    let d := m.2.2.2
    let a := (repeatMask m.1).testBit i
    let b := decide (d ≤ i) && (repeatMask m.2.1).testBit (i-d)
    let c := (repeatMask m.2.2.1).testBit (d+i)
    (a || b || c)=true ∧ (a=true → i=p) ∧
      (b=true → i-d=p) ∧ (c=true → d+i=p) := by decide +kernel

private theorem step_bit (g : Gen) (z : ℕ) (j v : Fin 15) :
    (step g z).testBit (15*j.val+v.val) = z.testBit (15*j.val+(slotStep g v).val) := by
  let i := 15*j.val+v.val
  let m := switchData g
  let d := m.2.2.2
  let f := repeatMask m.1
  let l := repeatMask m.2.1
  let h := repeatMask m.2.2.1
  change (shiftGroup z f l h d).testBit i=_
  rw [shiftGroup,Nat.testBit_or,Nat.testBit_or,Nat.testBit_shiftLeft,Nat.testBit_shiftRight,
    Nat.testBit_and,Nat.testBit_and,Nat.testBit_and]
  calc
    _ = ((f.testBit i && z.testBit i) ||
      ((decide (d ≤ i) && l.testBit (i-d)) && z.testBit (i-d)) ||
      (h.testBit (d+i) && z.testBit (d+i))) := by ac_rfl
    _ = _ := select_bit z.testBit _ _ _ _ _ _ _ (coordinates g j v)

private theorem permute_bit (w : List Gen) (z : ℕ) (j v : Fin 15) :
    (permute w z).testBit (15*j.val+v.val) = z.testBit (15*j.val+(slotWord w v).val) := by
  induction w generalizing z with
  | nil => rfl
  | cons g gs ih => rw [permute, ih, step_bit]; rfl

private def lane (z j : ℕ) := (z >>> (15*j)) % 32768

private theorem lane_read (z j : ℕ) (v : Fin 15) :
    (lane z j).testBit v.val = z.testBit (15*j+v.val) := by
  change ((z >>> (15*j)) % 2^15).testBit v.val = _
  rw [Nat.testBit_mod_two_pow, decide_eq_true v.isLt, Bool.true_and, Nat.testBit_shiftRight]

private theorem star_read (z : ℕ) (a : Fin (unpackStars z).length) :
    (unpackStars z).get a = lane (z >>> 4) a.val := by
  simp [unpackStars, List.get_eq_getElem, lane, Nat.shiftRight_add]

private def name (r j : ℕ) := PhysicalWideMoves.position 4 (hats r) j

/-- Test the hat indices in one pass. Equal star masks can still have different indices. -/
private def injective (n : ℕ) : ℕ → List ℕ → Bool
  | _, [] => true
  | seen, x :: xs => decide (x < n) && !seen.testBit x &&
    injective n (seen ||| (1 <<< x)) xs

private theorem injective_spec (n seen : ℕ) (xs : List ℕ)
    (h : injective n seen xs = true) :
    xs.Nodup ∧ ∀ x ∈ xs, x < n ∧ seen.testBit x = false := by
  induction xs generalizing seen with
  | nil => simp
  | cons x xs ih =>
    simp only [injective, Bool.and_eq_true, decide_eq_true_eq, Bool.not_eq_true'] at h
    obtain ⟨nodup, valid⟩ := ih _ h.2
    have fresh (a) (ha : a ∈ xs) := (valid a ha).2
    simp only [Nat.testBit_or, Bool.or_eq_false_iff] at fresh
    refine ⟨List.nodup_cons.mpr ⟨?_, nodup⟩, ?_⟩
    · intro hx
      have no := (fresh x hx).2
      simp [Nat.testBit_shiftLeft] at no
    · intro a ha
      rcases List.mem_cons.mp ha with rfl | ha
      · exact h.1
      · exact ⟨(valid a ha).1, (fresh a ha).1⟩

private def moved (r q : ℕ) :=
  let names := (List.range (q%16)).map (name r)
  let output := permute (word r) (r >>> 4)
  injective (r%16) 0 names &&
    (List.range (q%16)).all (fun a => lane (q >>> 4) a == lane output (name r a))

def check (r q : ℕ) :=
  ((r%2^154 == q%2^154) && decide (q%16 ≤ 10)) || moved r q

private theorem same_stars {r q : ℕ} (eq : r%2^154 = q%2^154) (short : q%16 ≤ 10) :
    unpackStars r = unpackStars q := by
  have len := congrArg (fun z : ℕ => z % 16) eq
  simp only [Nat.mod_mod_of_dvd _ (by decide : 16 ∣ 2^154)] at len
  rw [unpackStars, unpackStars, len]
  apply List.map_congr_left
  intro i hi
  have lt := List.mem_range.mp hi
  apply Nat.eq_of_testBit_eq
  intro v
  change ((r >>> (4+15*i)) % 2^15).testBit v = ((q >>> (4+15*i)) % 2^15).testBit v
  rw [Nat.testBit_mod_two_pow, Nat.testBit_mod_two_pow,
    Nat.testBit_shiftRight, Nat.testBit_shiftRight]
  by_cases small : v < 15
  · have h := congrArg (fun z : ℕ => z.testBit (4+15*i+v)) eq
    have inside : 4+15*i+v < 154 := by omega
    simp only [Nat.testBit_mod_two_pow, decide_eq_true inside, Bool.true_and] at h
    rw [h]
  · simp [small]

private theorem identity (s : List ℕ) : Nonempty (Transport s s) := by
  refine ⟨⟨basisWord [], Function.Embedding.refl _, ?_⟩⟩
  intro a v h
  rw [← slot_word, Equiv.symm_apply_apply]
  exact h

private theorem length (z : ℕ) : (unpackStars z).length = z%16 := by simp [unpackStars]

theorem sound {r q : ℕ} (verified : check r q = true) :
    Nonempty (Transport (unpackStars r) (unpackStars q)) := by
  rcases Bool.or_eq_true_iff.mp verified with same | movedOK
  · obtain ⟨eq, short⟩ := Bool.and_eq_true_iff.mp same
    rw [same_stars (beq_iff_eq.mp eq) (of_decide_eq_true short)]
    exact identity _
  obtain ⟨top, fields⟩ := Bool.and_eq_true_iff.mp movedOK
  obtain ⟨distinct, bounds⟩ := injective_spec _ _ _ top
  let which (a : Fin (unpackStars q).length) := name r a.val
  have inside (a : Fin (unpackStars q).length) : a.val < q%16 := length q ▸ a.isLt
  have valid (a : Fin (unpackStars q).length) : which a < (unpackStars r).length := by
    rw [length]
    exact (bounds _
      (List.mem_map_of_mem (List.mem_range.mpr (inside a)))).1
  have indexed : List.ofFn which = (List.range (q%16)).map (name r) := by
    rw [List.ofFn_eq_map, ← length q, ← List.map_coe_finRange, List.map_map]
    rfl
  have inj : Function.Injective which :=
    List.nodup_ofFn.mp (indexed.symm ▸ distinct)
  let e : Fin (unpackStars q).length ↪ Fin (unpackStars r).length :=
    ⟨fun a => ⟨which a,valid a⟩, fun _ _ h => inj (congrArg Fin.val h)⟩
  refine ⟨⟨basisWord (word r), e, ?_⟩⟩
  intro a v hv
  let j : Fin 15 := ⟨which a, by
    have h := valid a
    rw [length] at h
    omega⟩
  have same := beq_iff_eq.mp (List.all_eq_true.mp fields a.val (List.mem_range.mpr (inside a)))
  change lane (q >>> 4) a.val = lane (permute (word r) (r >>> 4)) j.val at same
  rw [star_read, same, lane_read, permute_bit] at hv
  rw [star_read, ← slot_word, Equiv.symm_apply_apply, lane_read]
  exact hv

/-! Read the generator positions and star fields in order without
constructing extra lists. The two equalities below compare both passes
with the list implementation used by the transport proof. -/
private def eager {α : Type} (x : ℕ) (k : ℕ → α) : α :=
  match x with | 0 => k 0 | m+1 => k (m+1)

private def stages (r : Nat) : Nat → Nat → Nat → Nat
  | _, 0, z => z
  | j, d+1, z =>
    let op : Fin 4 := ⟨(r >>> (215+2*j)) %4,Nat.mod_lt _ (by decide)⟩
    eager (step op z) (stages r (j+1) d)

private def fields (r q z : Nat) : Nat → Nat → Nat → Bool
  | _, _, 0 => true
  | seen, i, n+1 =>
    eager (name r i) fun a =>
      (decide (a < r%16) && !seen.testBit a && (lane (q >>> 4) i == lane z a)) &&
        fields r q z (seen ||| (1 <<< a)) (i+1) n

private def rapid (r q : Nat) :=
  ((r%2^154 == q%2^154) && decide (q%16 ≤ 10)) ||
     eager (stages r 0 ((r >>> 210)%32) (r >>> 4)) fun z => fields r q z 0 0 (q%16)

def direct (i : Nat) :=
  eager (flat i) fun r => eager (target r) fun a =>
    decide (a<50489) && eager (RankThreeLowModel.code a) (rapid r)

private theorem eager_eq {α : Type} (n : ℕ) (k : ℕ → α) : eager n k = k n := by
  cases n <;> rfl

private theorem stages_eq (r j d z : Nat) :
    stages r j d z = permute ((List.range' j d).map (fun i =>
      ⟨(r >>> (215+2*i)) % 4, Nat.mod_lt _ (by decide)⟩)) z := by
  induction d generalizing j z with
  | zero => rfl
  | succ d ih => simp only [stages, eager_eq, List.range'_succ, List.map_cons, permute, ih]

private theorem fields_eq (r q z seen i n : Nat) :
    fields r q z seen i n = (injective (r%16) seen ((List.range' i n).map (name r)) &&
      (List.range' i n).all (fun j => lane (q >>> 4) j == lane z (name r j))) := by
  induction n generalizing i seen with
  | zero => rfl
  | succ n ih =>
    simp only [fields, eager_eq, List.range'_succ, List.map_cons, injective, List.all_cons, ih]
    ac_rfl

private theorem rapid_eq (r q : Nat) : rapid r q = check r q := by
  simp only [rapid, check, moved, eager_eq, stages_eq, fields_eq, word, List.range_eq_range']

theorem direct_eq (j : Nat) : direct j =
    (decide (target (flat j) < 50489) &&
      check (flat j) (RankThreeLowModel.code (target (flat j)))) := by
  simp only [direct, eager_eq, rapid_eq]

end PackedMoves
end Levine.RankThreeLowData
