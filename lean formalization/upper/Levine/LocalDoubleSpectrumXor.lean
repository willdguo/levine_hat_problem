import Levine.LocalDoubleSpectrumRoute

/-! For each first normal, evaluate the two leading prices on the entire
row of second normals. Every remaining pair retains its original
individual price or forbidden-minor certificate. -/
namespace Levine.LocalDoubleCut.Spectrum.Route
open PhysicalCutMasks LocalStarPrice ChartWalsh GraphicMinor Fast
open GraphicMinor.Codes (fromNat)
open private comparison comparison_ok from Levine.LocalDoubleSpectrumRoute
open private force force_eq end_paid from Levine.LocalDoublePruned
open private pointed from Levine.LocalDoubleFast
open private index from Levine.LocalDoubleRouting

variable {r : ℕ} (w : Receipt r) (t : Routing) (a : FourSubspaces.Index) (p q : ℕ)

private def payment (x : ℕ) : List ℕ → ℕ
  | [] => 0
  | h::tail =>
    let mask := match w.prices[h]? with
      | none => 0
      | some z =>
        let c := 1073741824 + readBudget z.2 x - 2 * fee p q z.1 - readBudget z.2 0
        comparison (r+4) x z.2 c
    mask ||| payment x tail

private theorem paid_of_bit (g : Geometry r) (hd : r+4 ≤ 10) (x y : Cells r)
    (early : List ℕ) (ok : (payment w p q x.val early).testBit (32*y.val+31) = true) :
    paid g w p q (x,y) = true := by
  induction early with
  | nil => simp [payment] at ok
  | cons h tail ih =>
    rw [payment, Nat.testBit_or] at ok
    rcases Bool.or_eq_true_iff.mp ok with now|later
    · cases eq : w.prices[h]? with
      | none => simp [eq] at now
      | some z =>
        simp only [eq] at now
        have good := comparison_ok hd x y _ now
        apply Bool.or_eq_true_iff.mpr
        left
        refine List.any_eq_true.mpr ⟨z, List.mem_of_getElem? eq, ?_⟩
        apply decide_eq_true
        dsimp only
        omega
    · exact ih later

/-- Only one bit every 512 bits corresponds to the second normal's
fixed restriction to the simplex. -/
private def unpaid (x u : ℕ) (early : List ℕ) :=
  let stripe := Lanes.tile 9 1 r
  stripe ^^^ (stripe &&& (payment w p q x early >>> (32*u+31)))

private theorem bit_unpaid (x : ℕ) (u : Fin 16) (early : List ℕ) (j : Fin (2^r)) :
    (unpaid w p q x u.val early).testBit (512*j.val) =
      !(payment w p q x early).testBit (32*(u.val + 16*j.val)+31) := by
  have lim : 512*j.val < 2^(9+r) := by
    rw [pow_add]
    exact Nat.mul_lt_mul_of_pos_left j.isLt (by decide)
  have pos := Lanes.tile_bit 9 1 r (512*j.val) lim
  rw [show (512*j.val) % 2^9 = 0 by omega] at pos
  rw [unpaid,Nat.testBit_xor,Nat.testBit_and,pos,Nat.testBit_shiftRight,
    show 32*u.val+31+512*j.val = 32*(u.val+16*j.val)+31 by omega]
  simp

private def finish (x y : ℕ) :=
  let v := (fromNat (r+4) x, fromNat (r+4) y)
  pointed w (index t a v) p q v

private def scan (x : ℕ) : ℕ → ℕ → ℕ → Bool
  | 0,y,m => m == 0 || finish w t a p q x y
  | d+1,y,m =>
    m == 0 || (scan x d y (m % 2^(512*2^d)) &&
      scan x d (y+16*2^d) (m >>> (512*2^d)))

private theorem scan_sound (x d y m : ℕ) (ok : scan w t a p q x d y m = true)
    (j : ℕ) (hj : j < 2^d) (bit : m.testBit (512*j) = true) :
    finish w t a p q x (y+16*j) = true := by
  induction d generalizing y m j with
  | zero =>
    have zero : j = 0 := by omega
    simp only [zero,Nat.mul_zero,Nat.add_zero]
    rw [scan,Bool.or_eq_true,beq_iff_eq] at ok
    rcases ok with rfl | yes
    · simp at bit
    exact yes
  | succ d ih =>
    rw [scan,Bool.or_eq_true,beq_iff_eq,Bool.and_eq_true] at ok
    rcases ok with rfl | ⟨low,high⟩
    · simp at bit
    rw [pow_succ] at hj
    by_cases h : j < 2^d
    · apply ih _ _ low j h
      rw [Nat.testBit_mod_two_pow,decide_eq_true (by omega : 512*j < 512*2^d),Bool.true_and, bit]
    · rw [show y+16*j = y+16*2^d+16*(j-2^d) by omega]
      apply ih _ _ high _ (by omega)
      rw [Nat.testBit_shiftRight,show 512*2^d+512*(j-2^d) = 512*j by omega, bit]

def test (L : ℕ) (w : Receipt r) (t : Routing) (early : List ℕ) (a : FourSubspaces.Index) :=
  match FourSubspaces.basis a with
  | [s,u] =>
    let p := r+2
    let q := credit r L p
    !PhysicalMaskRanks.allowed r L p ||
      (List.finRange (2^r)).all fun i =>
        force (s.val+16*i.val) fun x =>
        force (unpaid w p q x u.val early) (scan w t a p q x r u.val)
  | _ => Fast.routed L w t a

variable {g : Geometry r}

private theorem lit (s : Fin 16) (i : Fin (2^r)) :
    (SingleCutMasks.normalIndex s i).val = s.val + 16*i.val := by
  apply Nat.mod_eq_of_lt
  rw [pow_add]
  have h := i.isLt
  omega

theorem row_of_test (early : List ℕ) (agree : Agrees g) (hd : r+4 ≤ 10) (L : ℕ)
    (ok : test L w t early a = true) : row g L w a = true := by
  unfold test at ok
  split at ok
  · rename_i s u eq
    simp only [Bool.or_eq_true,force_eq] at ok
    simp only [row,eq,List.length_cons,List.length_nil,Bool.or_eq_true]
    refine ok.imp_right ?_
    intro result
    apply List.all_eq_true.mpr
    intro pair member
    obtain ⟨i,_,inside⟩ := List.mem_flatMap.mp member
    obtain ⟨j,_,rfl⟩ := List.mem_map.mp inside
    have line := List.all_eq_true.mp result i (List.mem_finRange i)
    have bit := bit_unpaid w (r+2) (credit r L (r+2)) (s.val+16*i.val) u early j
    cases good : (payment w (r+2) (credit r L (r+2))
        (s.val+16*i.val) early).testBit (32*(u.val+16*j.val)+31) with
    | false =>
      rw [good] at bit
      apply end_paid w t a _ _ agree
      exact scan_sound w t a _ _ _ _ _ _ line j.val j.isLt bit
    | true =>
      apply paid_of_bit w _ _ g hd _ _ early
      rwa [lit,lit]
  · exact row_of_routed g L w t a ((routed_eq agree L w t a).symm.trans ok)

open SpaceCensus

theorem checked_of_test {k L : ℕ} (agree : Agrees g) (rk : Archive.rankTest r k = true)
    (fits : (2^(r+4) : ℕ)*(4096:ℤ) < SevenProduct.Packed.marker) (ok : conditions r L = true)
    (words : CensusTable.Holds MarkedCutTable.verifiedTest 0 32768)
    (w : Receipt r) (t : Routing) (early : List ℕ) (hd : r+4 ≤ 10)
    (valid : Fast.data L k w = true) (rows : ∀ a, test L w t early a = true) :
    PhysicalChartRanks.Checked (Archive.basis r k) := by
  apply checked g rk fits ok words w ((data_eq agree L k w).symm.trans valid)
  intro a
  exact row_of_test w t a early agree hd L (rows a)

end Levine.LocalDoubleCut.Spectrum.Route
