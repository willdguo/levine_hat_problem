import Levine.RankSevenLiftBatch.Gain
import Levine.RankSevenLiftBatch.Fast
import Levine.RankSevenLiftBatch.Full

/-! Check all of the prices on each lift. A price depending on the
orientation must work on the entire cut space. The bits for distinct
prices are kept separate throughout this test. -/
namespace Levine.RankSeven.LiftBatch.EveryPrice
open ChartWalsh Quotient QuotientBridge SevenProduct Anchor
open Fifteen (bias meter members ones address)
open private join_cons from Levine.RankSevenLiftBatch.Join
open private total_zero total_lt from Levine.RankSevenLiftBatch.Sound
open private column_eq from Levine.RankSevenLiftBatch.Fast
open private pick pick_eq from Levine.RankSevenLiftBatch.Full
open private packed_sum lane_bounds laneSum from Levine.SevenLaneSum
open scoped Classical BigOperators

def paid (bank : PriceBank) (p : FourSubspaces.Index) (path : List ℕ) : Bool :=
  (List.finRange 7).all fun j => (total bank p 0 path).testBit (31+32*j.val)

def covered (bank : PriceBank) (p : FourSubspaces.Index) : Bool :=
  visit p (paid bank p) 7 []

def test (bank : PriceBank) (p : FourSubspaces.Index) (n : ℕ) (path : List ℕ) : Bool :=
  let mask := repeatWord (choices p) (meter*ones) n
  (total bank p n path &&& mask) == mask

def Good (n x : ℕ) : Prop :=
  ∀ i < n, ∀ j : Fin 7, x.testBit (256*i + 31 + 32*j.val) = true

theorem good_join (w : ℕ) (as : List ℕ) (f : ℕ → ℕ) (h : ∀ a ∈ as, f a < 2^(256*w))
    (good : Good (w*as.length) (join w f as)) : ∀ a ∈ as, Good w (f a) := by
  induction as with
  | nil => simp
  | cons a as ih =>
    rw [join_cons, List.length_cons, Nat.mul_succ] at good
    have one := h a (by simp)
    intro b hb
    rcases List.mem_cons.mp hb with rfl | mem
    · intro i hi j
      have hj := good i (by omega) j
      rw [Nat.testBit_two_pow_mul_add _ one, if_pos (by omega)] at hj
      exact hj
    · refine ih (fun c hc => h c (List.mem_cons_of_mem _ hc)) ?_ b mem
      intro i hi j
      have hj := good (i+w) (by omega) j
      rw [Nat.testBit_two_pow_mul_add _ one, if_neg (by omega),
        show 256*(i+w)+31+32*j.val - 256*w = 256*i+31+32*j.val by omega] at hj
      exact hj

private theorem join_mask (w : ℕ) (xs : List ℕ) (v : ℕ)
    (bound : v < 2^(256*w)) (hit : Good w v) :
    Good (w*xs.length) (join w (fun _ => v) xs) := by
  induction xs with
  | nil => simp [Good]
  | cons a xs ih =>
    intro i hi j
    rw [List.length_cons, Nat.mul_succ] at hi
    rw [join_cons, Nat.testBit_two_pow_mul_add _ bound]
    by_cases small : i < w
    · rw [if_pos (by omega)]
      exact hit i small j
    · rw [if_neg (by omega), show 256*i+31+32*j.val-256*w = 256*(i-w)+31+32*j.val by omega]
      exact ih _ (by omega) j

private theorem repeated (cs : List ℕ) (n : ℕ) :
    repeatWord cs (meter*ones) n < 2^(256*cs.length^n) ∧
    Good (cs.length^n) (repeatWord cs (meter*ones) n) := by
  induction n with
  | zero =>
    rw [repeatWord, pow_zero]
    refine ⟨by decide, fun i hi => ?_⟩
    rw [show i = 0 by omega]
    decide +kernel
  | succ n ih =>
    rw [repeatWord, pow_succ]
    exact ⟨join_lt _ _ _ (fun _ _ => ih.1), join_mask _ _ _ ih.1 ih.2⟩

private theorem good_of_test (bank : PriceBank) (p : FourSubspaces.Index) (n : ℕ)
    (path : List ℕ) (ok : test bank p n path = true) :
    Good ((choices p).length^n) (total bank p n path) := by
  intro i hi j
  have bit := (repeated (choices p) n).2 i hi j
  have e := congrArg (fun x : ℕ => x.testBit (256*i + 31 + 32*j.val))
    (beq_iff_eq.mp (show (total bank p n path &&& repeatWord (choices p) (meter*ones) n) ==
      repeatWord (choices p) (meter*ones) n from ok))
  simpa only [Nat.testBit_and,bit,Bool.and_true] using e

theorem visit_of_good (bank : PriceBank) (p : FourSubspaces.Index) (n : ℕ) (path : List ℕ)
    (h : Good ((choices p).length^n) (total bank p n path)) :
    visit p (paid bank p) n path = true := by
  induction n generalizing path with
  | zero => exact List.all_eq_true.mpr fun j _ => h 0 (by simp) j
  | succ n ih =>
    rw [total_succ, pow_succ] at h
    have each := good_join _ _ _ (fun a _ => total_lt bank p n (a::path)) h
    exact Bool.or_eq_true_iff.mpr (.inr (List.all_eq_true.mpr fun a ha => ih _ (each a ha)))

def block (bank : PriceBank) (p : FourSubspaces.Index) (a b c : ℕ) : Bool :=
  let cs := choices p
  let xs := members p
  let mask := repeatWord cs (meter*ones) 4
  let x := (xs.map (fun s => column bank cs s a b c)).sum +
    repeatWord cs ((meter-xs.length*bias)*ones) 4
  (x &&& mask) == mask

def planes (bank : PriceBank) (p : FourSubspaces.Index) : Bool :=
  let cs := choices p
  cs.all (fun c => cs.all (fun b => cs.all (fun a => block bank p a b c)))

theorem covered_of_planes (bank : PriceBank) (p : FourSubspaces.Index) (h : planes bank p = true) : covered bank p = true := by
  unfold planes at h
  change visit p (paid bank p) 7 [] = true
  rw [visit, Bool.or_eq_true]
  refine .inr (List.all_eq_true.mpr fun c hc => ?_)
  rw [visit, Bool.or_eq_true]
  refine .inr (List.all_eq_true.mpr fun b hb => ?_)
  rw [visit, Bool.or_eq_true]
  refine .inr (List.all_eq_true.mpr fun a ha => ?_)
  have paidBlock := List.all_eq_true.mp (List.all_eq_true.mp (List.all_eq_true.mp h c hc) b hb) a ha
  apply visit_of_good
  apply good_of_test
  simpa only [test, total, block, column_eq, List.length_cons, List.length_nil] using paidBlock

private def choose (bank : PriceBank) (p : FourSubspaces.Index) (n : ℕ) (a b c d : ℕ) :=
  let cs := choices p
  let xs := members p
  let mask := repeatWord cs (meter*ones) n
  let x := (xs.map (fun s => pick s a b c d (fun t => stripe bank cs s n 256 (s.val+t)))).sum +
    repeatWord cs ((meter-xs.length*bias)*ones) n
  (x &&& mask) == mask

private theorem choose_ok (bank : PriceBank) (p : FourSubspaces.Index) (n a b c d : ℕ)
    (ok : choose bank p n a b c d = true) :
    visit p (paid bank p) n [a,b,c,d] = true := by
  apply visit_of_good
  apply good_of_test
  simpa only [choose, pick_eq, test, total, List.length_cons, List.length_nil] using ok

def part (bank : PriceBank) (p : FourSubspaces.Index) (d c : ℕ) : Bool :=
  let cs := choices p
  cs.all fun b => cs.all fun a => choose bank p 0 a b c d || choose bank p 3 a b c d

def slice (bank : PriceBank) (p : FourSubspaces.Index) (d : ℕ) : Bool :=
  (choices p).all (part bank p d)

theorem covered_of_slices (bank : PriceBank) (p : FourSubspaces.Index)
    (h : ∀ d ∈ choices p, slice bank p d = true) : covered bank p = true := by
  change visit p (paid bank p) 7 [] = true
  rw [visit, Bool.or_eq_true]
  refine .inr (List.all_eq_true.mpr fun d hd => ?_)
  rw [visit, Bool.or_eq_true]
  refine .inr (List.all_eq_true.mpr fun c hc => ?_)
  rw [visit, Bool.or_eq_true]
  refine .inr (List.all_eq_true.mpr fun b hb => ?_)
  rw [visit, Bool.or_eq_true]
  refine .inr (List.all_eq_true.mpr fun a ha => ?_)
  have done := List.all_eq_true.mp (List.all_eq_true.mp (List.all_eq_true.mp (h d hd) c hc) b hb) a ha
  rcases Bool.or_eq_true_iff.mp done with early | late
  · rw [visit, Bool.or_eq_true]
    exact .inl (choose_ok bank p 0 a b c d early)
  · exact choose_ok bank p 3 a b c d late

theorem all_paid (bank : PriceBank) (lower : Fin 7 → ℕ → ℤ)
    (read : Reads bank lower) (p : FourSubspaces.Index) (path : List ℕ)
    (h : paid bank p path = true) :
    ∀ j : Fin 7, 0 ≤ ∑ s ∈ Spectrum.syndromes p, cachedFloor 7 (lower j) path s := by
  let xs := (members p).map (lookup bank path)
  have len : xs.length ≤ 16 := by
    rw [show xs.length = (members p).length from List.length_map _]
    exact (List.length_filter_le ..).trans_eq List.length_finRange
  have bounded : ∀ x ∈ xs, x < 2^(32*7) := by
    intro x hx
    obtain ⟨s,_,rfl⟩ := List.mem_map.mp hx
    exact bank.fits _
  have small : ∀ x ∈ xs, ∀ j : Fin 7, Packed.digit x j.val ≤ 524288 := by
    intro x hx j
    obtain ⟨s,_,rfl⟩ := List.mem_map.mp hx
    exact (read (address path s) j).1
  intro j
  have hit := List.all_eq_true.mp h j (List.mem_finRange j)
  rw [total_zero, ← show xs.length = (members p).length from List.length_map _] at hit
  have hj : 0 ≤ (xs.map (fun x => (Packed.digit x j.val : ℤ) - 262144)).sum := by
    refine PhysicalCutMasks.sign_of_guard (laneSum xs) ?_ j ?_
    · intro i
      have bounds := lane_bounds xs i (fun x hx => small x hx i)
      norm_num [Packed.marker]
      omega
    · have sub : xs.length * 262144 ≤ Packed.marker := by unfold Packed.marker; omega
      have eq : Packed.vector (laneSum xs) + (Packed.marker : ℤ) * Packed.ones 7 =
          ((xs.sum + (Packed.marker - xs.length * 262144) * Packed.ones 7 : ℕ) : ℤ) := by
        rw [packed_sum xs bounded, Nat.cast_add, Nat.cast_mul, Nat.cast_sub sub, Nat.cast_mul]
        norm_num
        ring
      rw [Nat.add_comm 31 (32 * j.val)] at hit
      simpa only [eq, Int.toNat_natCast] using hit
  have list_to_set : (members p).toFinset = Spectrum.syndromes p := by
    ext s
    simp [members,Spectrum.syndromes]
  have nd : (members p).Nodup := (List.nodup_finRange _).filter _
  have value (s : Fin 16) : (Packed.digit (lookup bank path s) j.val : ℤ) - 262144 =
      cachedFloor 7 (lower j) path s := by
    refine (read (address path s) j).2.trans ?_
    by_cases z : s = 0 <;> simp only [address, cachedFloor, z, if_true, if_false] <;> rfl
  simpa only [xs, List.map_map, Function.comp_def, value, ←List.sum_toFinset _ nd, list_to_set] using hj

theorem gain_on (bank : PriceBank) (gain lower : Fin 7 → ℕ → ℤ)
    (read : Reads bank lower) (cache : ∀ a, cacheOK 7 (gain a) (lower a) = true)
    (T : Submodule Bit (Cube (7+4))) (cover : T ⊔ LinearMap.range (Ambient.formal 7) = ⊤)
    (p : FourSubspaces.Index) (image : PhysicalFourierBounds.Image T p) (ok : covered bank p = true)
    (j : Fin 7) : 0 ≤ ∑ x : T, gain j (encode x.val) := by
  obtain ⟨_,h⟩ := nonnegative_of_visit T cover p image (fun _ : Unit => gain j)
    (fun _ => lower j) (fun _ => cache j) (paid bank p)
    (fun path h => ⟨(), all_paid bank lower read p path h j⟩) ok
  exact h

end Levine.RankSeven.LiftBatch.EveryPrice
