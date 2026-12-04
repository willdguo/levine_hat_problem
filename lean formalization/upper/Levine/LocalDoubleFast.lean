import Levine.LocalDoubleTypes
import Levine.CutChartWords
import Levine.MiddleRankTest
import Levine.FourTableTests
import Levine.SevenProductPackedSupport

/-! Computational form of the two-normal checker. A Walsh-character
incidence row is built by doubling its lower half at each coordinate.
Stride one produces the membership mask; stride 32 produces the same
bits in separate signed integer fields. -/
namespace Levine.LocalDoubleCut.Fast
open LocalStarPrice SpaceCensus PhysicalCutMasks
open GraphicMinor.Codes (Code xor fromNat)

def parity (stride x : ℕ) : ℕ → ℕ
  | 0 => 1
  | d+1 =>
    let lo := parity stride x d
    let ones := (2^(stride*2^d)-1)/(2^stride-1)
    let hi := if x.testBit d then ones-lo else lo
    lo + (hi <<< (stride*2^d))

def normal {r : ℕ} (x : Code (r+4)) := parity 1 x.val (r+4)
def matrix {r : ℕ} (x : Code (r+4)) : ℤ := parity 32 x.val (r+4)

private def budget {r : ℕ} (k : ℕ) (z : Price) :=
  ((SevenProduct.Packed.ones (2^(r+4)):ℤ)*SevenProduct.Packed.marker +
    (List.ofFn (fun x : Code (r+4) => value z (field k x) * matrix x)).sum).toNat

def data {r : ℕ} (L k : ℕ) (w : Receipt r) :=
  decide (L ≤ MiddleRankCosts.lookup (Archive.basis r k) 0) &&
  w.prices.all (fun t => rawValid t.1 && t.2 == budget (r:=r) k t.1) &&
  w.minors.all (fun t => t.static (field k))

def pairs (r : ℕ) : List (Fin 16) → List (Code (r+4) × Code (r+4))
  | [] => [(0,0)]
  | [s] => (List.finRange (2^r)).map (fun u => (fromNat (r+4) (s.val+16*u.val),0))
  | [s,t] => (List.finRange (2^r)).flatMap fun u =>
    (List.finRange (2^r)).map fun v => (fromNat (r+4) (s.val+16*u.val),fromNat (r+4) (t.val+16*v.val))
  | _ => []

private def read (w i : ℕ) : ℤ :=
  (((w >>> (32*i)) % (2^32) : ℕ):ℤ) - SevenProduct.Packed.marker

private def payable {r : ℕ} (p q : ℕ) (v : Code (r+4) × Code (r+4)) (t : Price × ℕ) :=
  decide (2*fee p q t.1 + read t.2 0 ≤ read t.2 v.1.val + read t.2 v.2.val + read t.2 (xor v.1 v.2).val)

private def pointed {r : ℕ} (w : Receipt r) (id p q : ℕ) (v : Code (r+4) × Code (r+4)) :=
  if id%2=0 then (w.prices[id/2]?).any (payable p q v)
  else (w.minors[id/2]?).any (fun a => a.accepts (normal v.1 &&& (normal v.2 &&& (2^(2^(r+4))-1))))

def routed {r : ℕ} (L : ℕ) (w : Receipt r) (t : Routing) (a : FourSubspaces.Index) :=
  let d := (FourSubspaces.basis a).length
  let p := r+4-d
  let q := (7*2^(r-1)-L)*2^(p-r)
  !decide (2*(2^(p-r)*L+8+(8*(p+1)-60)) < 7*2^p) ||
    (pairs r (FourSubspaces.basis a)).all fun v =>
      let pos := (v.1.val/16)*2^r + v.2.val/16
      let id := (t.codes a >>> (t.width*pos)) % 2^t.width
      pointed w id p q v

end Levine.LocalDoubleCut.Fast
