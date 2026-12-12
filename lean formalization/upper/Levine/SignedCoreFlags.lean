import Levine.SignedCoreStates
import Levine.SignedCorePrice

/-! Each bit represents one reversal of the nine marked edges. For a
proposed price we collect the reversals on which some claimed loss could
fail. An empty intersection means every reversal has a single price
working simultaneously for every cut and every pair of frequencies. -/
namespace Levine.SignedCorePrice
open Anchor CutSpace FiniteGame QuotientBridge WeightedCuts

set_option maxRecDepth 16384
set_option maxHeartbeats 0

abbrev Flags := List (ℕ × ℕ)

private def allBits : ℕ := 2^512-1

private def plane : ℕ → ℕ
  | 0 => 0xaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
  | 1 => 0xcccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc
  | 2 => 0xf0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0f0
  | 3 => 0xff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00ff00
  | 4 => 0xffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000ffff0000
  | 5 => 0xffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000ffffffff00000000
  | 6 => 0xffffffffffffffff0000000000000000ffffffffffffffff0000000000000000ffffffffffffffff0000000000000000ffffffffffffffff0000000000000000
  | 7 => 0xffffffffffffffffffffffffffffffff00000000000000000000000000000000ffffffffffffffffffffffffffffffff00000000000000000000000000000000
  | 8 => 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000000
  | _ => 0

private theorem plane_read : ∀ (i : Fin 9) (z : Fin 512),
    (plane i.val).testBit z.val = z.val.testBit i.val := by decide +kernel

private theorem all_read : ∀ z : Fin 512, allBits.testBit z.val = true := by decide +kernel

/-- A bit survives if the colors differ on every indicated coordinate. -/
def incompatible (support colors : ℕ) : ℕ → ℕ
  | 0 => allBits
  | h+1 =>
    let prev := incompatible support colors h
    if support.testBit h then
      prev &&& (if colors.testBit h then allBits ^^^ plane h else plane h)
    else prev

theorem survives {support colors : ℕ} (z : Fin 512) {h : ℕ} (small : h ≤ 9)
    (diff : ∀ l < h, support.testBit l = true → colors.testBit l ≠ z.val.testBit l) :
    (incompatible support colors h).testBit z.val = true := by
  induction h with
  | zero => exact all_read z
  | succ h ih =>
    have prev := ih (by omega) (fun l hl => diff l (by omega))
    rw [incompatible]
    split
    · rename_i p
      have ne := diff h (by omega) p
      have read : (plane h).testBit z.val = z.val.testBit h := plane_read ⟨h,by omega⟩ z
      rw [Nat.testBit_and, prev, Bool.true_and]
      cases hc : colors.testBit h <;> cases hz : z.val.testBit h <;>
        simp [hc,hz,Nat.testBit_xor,read,all_read] at ne ⊢
    · exact prev

def union {α : Type} (xs : List α) (f : α → ℕ) : ℕ :=
  xs.foldr (fun a m => f a ||| m) 0

private theorem includes {α : Type} (xs : List α) (f : α → ℕ) (z : ℕ)
    {a : α} (mem : a ∈ xs) (hit : (f a).testBit z = true) :
    (union xs f).testBit z = true := by
  induction xs with
  | nil => simp at mem
  | cons b xs ih =>
    change (f b ||| union xs f).testBit z = true
    rw [Nat.testBit_or]
    rcases List.mem_cons.mp mem with rfl | h
    · simp [hit]
    · simp [ih h]

def failures (codes : List ℕ) (xs : List State) (fs : Flags) :=
  union xs fun u => union fs fun p =>
    if u.1 % 512 = p.1 then
      union codes fun a => incompatible (p.1 &&& p.2) (u.2 ^^^ a) 9
    else 0

def alternatives (codes : List ℕ) (xs : List State) (prices : List Flags) :=
  prices.foldr (fun fs m => failures codes xs fs &&& m) allBits

def passes (codes : List ℕ) (prices : List Flags) (stars : List ℕ) : Bool :=
  alternatives codes (states stars) prices == 0

private theorem select_price (codes : List ℕ) (xs : List State) (prices : List Flags)
    (z : Fin 512) (ok : (alternatives codes xs prices).testBit z.val = false) :
    ∃ fs ∈ prices, (failures codes xs fs).testBit z.val = false := by
  induction prices with
  | nil => exact absurd (all_read z) (by rw [show allBits.testBit z.val = false from ok]; decide)
  | cons fs ps ih =>
    change (failures codes xs fs &&& alternatives codes xs ps).testBit z.val = false at ok
    rw [Nat.testBit_and,Bool.and_eq_false_iff] at ok
    rcases ok with h | h
    · exact ⟨fs,by simp,h⟩
    obtain ⟨f,mem,good⟩ := ih h
    exact ⟨f,List.mem_cons_of_mem _ mem,good⟩

variable {n : ℕ} {i j : Point → Fin n} (loc : Fin 15 → Point)

def Penalty (fs : Flags) (c : Point → Bool) (t : Four) : Bool :=
  fs.contains (core loc c,core loc (member t))

theorem covers (distinct : ∀ v, i v ≠ j v) (ks : List (Fin n)) (nd : ks.Nodup)
    (endpoints : ∀ s, i (loc s) ∈ ks ∧ j (loc s) ∈ ks)
    (codes : List ℕ) (complete : ∀ a : Four, core loc (member a) ∈ codes)
    (prices : List Flags) (ok : passes codes prices (ks.map (tag i j loc)) = true) :
    ∃ fs ∈ prices, ∀ (x : Word n) (a t : Four), Penalty loc fs (active i j x) t = true →
      ∃ v : Point, active i j x v = true ∧ member t v = true ∧ x (i v) = member a v := by
  obtain ⟨z,hz,colors⟩ := realization i j loc distinct ks nd endpoints
  let r : Fin 512 := ⟨z,hz⟩
  obtain ⟨fs,mem,safe⟩ := select_price codes _ prices r
    (by rw [show alternatives codes (states (ks.map (tag i j loc))) prices = 0 from beq_iff_eq.mp ok]
        exact Nat.zero_testBit _)
  refine ⟨fs,mem,?_⟩
  intro x a t pen
  obtain ⟨u,hu,hcut,head⟩ := colors x
  by_contra bad
  have fail : (failures codes (states (ks.map (tag i j loc))) fs).testBit r.val = true := by
    apply includes _ _ _ hu
    apply includes _ _ _ (List.contains_iff_mem.mp pen)
    dsimp only
    change u.1 % 512 = _ at hcut
    rw [if_pos hcut]
    apply includes _ _ _ (complete a)
    apply survives r le_rfl
    intro l hl activeAt
    let s : Fin 15 := ⟨l,by omega⟩
    have hs : s.val < 9 := hl
    rw [Nat.testBit_and,core_bit loc _ s hs,core_bit loc _ s hs] at activeAt
    obtain ⟨cross,exterior⟩ := Bool.and_eq_true_iff.mp activeAt
    have first := head s hs cross
    rw [Nat.testBit_xor] at first
    rw [Nat.testBit_xor,core_bit loc _ s hs]
    intro eq
    apply bad
    refine ⟨loc s,cross,exterior,?_⟩
    rw [← first]
    have undo : ∀ p q b : Bool, (p ^^ q) = b → (p ^^ b) = q := by decide
    exact undo _ _ _ eq
  exact Bool.false_ne_true (safe.symm.trans fail)

end Levine.SignedCorePrice
