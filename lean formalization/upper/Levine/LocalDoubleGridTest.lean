import Levine.LocalDoubleGridPrice
import Levine.LocalDoubleGridLayouts

/-! A remaining marker points to a pair which still needs an individual
price or a forbidden-minor check. Subdivide the marker mask into
intervals and visit only those that contain at least one marker. -/
namespace Levine.LocalDoubleCut.Grid

open ChartWalsh SevenProduct.Packed PhysicalCutMasks Fast
open private marked from Levine.SevenProductPacked
open private force force_eq end_paid from Levine.LocalDoublePruned
open private pointed from Levine.LocalDoubleFast
open private index from Levine.LocalDoubleRouting

private def scan (f : ℕ → Bool) : ℕ → ℕ → ℕ → Bool
  | 0,x,z => z == 0 || f x
  | d+1,x,z =>
    z == 0 || (scan f d x (z % 2^(32*2^d)) &&
      scan f d (x+2^d) (z >>> (32*2^d)))

private theorem scan_sound (f : ℕ → Bool) (d x z : ℕ) (ok : scan f d x z = true)
    (j : ℕ) (hj : j < 2^d) (bit : z.testBit (32*j+31) = true) :
    f (x+j) = true := by
  induction d generalizing x z j with
  | zero =>
    have zero : j = 0 := by omega
    simp only [zero,Nat.add_zero]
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
      rw [Nat.testBit_mod_two_pow,decide_eq_true (by omega : 32*j+31 < 32*2^d),Bool.true_and, bit]
    · rw [show x+j = x+2^d+(j-2^d) by omega]
      apply ih _ _ high _ (by omega)
      rw [Nat.testBit_shiftRight,show 32*2^d+(32*(j-2^d)+31) = 32*j+31 by omega, bit]

variable {r : ℕ} (w : Receipt r) (t : Routing) (a : FourSubspaces.Index)

private def finish (p q : ℕ) (s u : Label) (x : ℕ) :=
  let i := GraphicMinor.Codes.fromNat (2*r) x
  let v := (cell s (row i),cell u (col i))
  pointed w (index t a v) p q v

private def remains (r z : ℕ) :=
  let mask := SevenProduct.Packed.guard (2^(2*r))
  mask ^^^ (mask &&& z)

def test (m : Layout r) (L : ℕ) (w : Receipt r) (t : Routing) (early : List ℕ)
    (a : FourSubspaces.Index) :=
  match FourSubspaces.basis a with
  | [s,u] =>
    let p := r+2
    let q := credit r L p
    !PhysicalMaskRanks.allowed r L p ||
      force (remains r (payment m w p q s u early)) (scan (finish w t a p q s u) (2*r) 0)
  | _ => Fast.routed L w t a

variable {g : Geometry r} {m : Layout r}

private theorem verify (p q : ℕ) (s u : Label) (early : List ℕ) (agree : Agrees g)
    (hm : Correct m)
    (ok : scan (finish w t a p q s u) (2*r) 0 (remains r (payment m w p q s u early)) = true)
    (i : Index r) :
    paid g w p q (cell s (row i),cell u (col i)) = true := by
  cases hc : (payment m w p q s u early).testBit (32*i.val+31) with
  | true => exact paid_of_bit hm w p q s u g i early hc
  | false =>
    have bit : (remains r (payment m w p q s u early)).testBit (32*i.val+31) = true := by
      rw [remains, Nat.testBit_xor, Nat.testBit_and, marked _ _ i.isLt,hc]
      rfl
    have yes := scan_sound _ _ _ _ ok i.val i.isLt bit
    have eq : GraphicMinor.Codes.fromNat (2*r) i.val = i := Fin.ext (Nat.mod_eq_of_lt i.isLt)
    rw [Nat.zero_add, finish, eq] at yes
    exact end_paid w t a p q agree _ yes

theorem row_of_test (early : List ℕ) (agree : Agrees g) (hm : Correct m) (L : ℕ)
    (ok : test m L w t early a = true) : LocalDoubleCut.row g L w a = true := by
  unfold test at ok
  split at ok
  · rename_i s u eq
    simp only [Bool.or_eq_true,force_eq] at ok
    simp only [LocalDoubleCut.row,eq,List.length_cons,List.length_nil,Bool.or_eq_true]
    refine ok.imp_right ?_
    intro result
    apply List.all_eq_true.mpr
    intro v member
    obtain ⟨i,_,inside⟩ := List.mem_flatMap.mp member
    obtain ⟨j,_,rfl⟩ := List.mem_map.mp inside
    have pay := verify w t a _ _ s u early agree hm result (pair i j)
    rw [row_pair,col_pair] at pay
    exact pay
  · exact row_of_routed g L w t a ((routed_eq agree L w t a).symm.trans ok)

open SpaceCensus

theorem checked_of_test {k L : ℕ} (agree : Agrees g) (rk : Archive.rankTest r k = true)
    (fits : (2^(r+4) : ℕ)*(4096:ℤ) < SevenProduct.Packed.marker) (ok : conditions r L = true)
    (words : CensusTable.Holds MarkedCutTable.verifiedTest 0 32768)
    (w : Receipt r) (t : Routing) (early : List ℕ) (hm : Correct m)
    (valid : Fast.data L k w = true) (rows : ∀ a, test m L w t early a = true) :
    PhysicalChartRanks.Checked (Archive.basis r k) := by
  apply checked g rk fits ok words w ((data_eq agree L k w).symm.trans valid)
  intro a
  exact row_of_test w t a early agree hm L (rows a)

end Levine.LocalDoubleCut.Grid
