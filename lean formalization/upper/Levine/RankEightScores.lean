import Levine.Quotient.Transform

/-! In the exceptional rank-eight quotient the six marked edges form a
tetrahedron or a doubled triangle. These functions record the cut
score and index the Fourier transform in the coordinates of the proof. -/

namespace Levine.RankEight

open Quotient

inductive Shape where
  | tetrahedron
  | doubled
  deriving DecidableEq

def width : Shape → ℕ
  | .tetrahedron => 3
  | .doubled => 2

/-- Bits at positions 1, 2 and 12 through 15. -/
def coreMask : ℕ := 30723
/-- The edges at positions 1, 2, 13 and 14. -/
def splitMask : ℕ := 12291

def coreCut : Shape → ℕ → ℕ
  | .tetrahedron, i => simplexMask (i % 8) &&& coreMask
  | .doubled, i => (if i.testBit 0 then splitMask else 0) ^^^
      (if i.testBit 1 then 30720 else 0)

/-- The nine exterior bits occupy physical positions 3 through 11. -/
def physicalWord (s : Shape) (w : ℕ) : ℕ :=
  coreCut s w ||| ((w >>> width s) <<< 2)

def score (s : Shape) (w : ℕ) : ℤ :=
  let c := physicalWord s w
  ((List.range 15).foldl (fun best j =>
    let h := simplexMask (j+1)
    let penalty := if s = .tetrahedron ∧ coreCut s w = splitMask ∧ h &&& coreMask = splitMask
      then 2 else 0
    max best (pop15 (c &&& h) - penalty)) 0 : ℕ)

def exterior (s : Shape) (w : ℕ) : ℕ := w >>> width s

/-- Restrict a packed character to the formal generator indicated by its mask. -/
def pairBit (z mask : ℕ) : ℕ := pop15 (z &&& mask) % 2

def syndrome : Shape → ℕ → ℕ
  | .tetrahedron, z => pairBit z 2729 + 2 * pairBit z 3274 +
      4 * pairBit z 244 + 8 * pairBit z 3844
  | .doubled, z => pairBit z 817 + 2 * pairBit z 122 + 4 * pairBit z 1922

def largeSyndrome (s : ℕ) : Bool := [1,2,13,14].contains s
def pairedSyndrome (s : ℕ) : Bool := [3,12,15].contains s
def exceptional (b : ℕ) : Bool := [13,19,193,289,510].contains b

def upper : Shape → ℕ → ℕ → ℤ
  | .tetrahedron, s, b =>
    if largeSyndrome s then (if b=1 then 112 else if b=511 then 48 else 36)
    else if s=3 then 50 else if s=12 ∨ s=15 then 46 else 12
  | .doubled, s, b =>
    if [1,6,7].contains s then (if b=1 then -65 else if b=510 then 25 else if b=511 then 15 else 11)
    else 9

/-- Read the table in natural-number order, least significant bit first. -/
def atWord : (d : ℕ) → Table d → ℕ → ℤ
  | 0,t,_ => t
  | d+1,t,z => atWord d (if z%2=0 then t.1 else t.2) (z/2)

theorem atWord_encode (d : ℕ) (t : Table d) (q : Cube d) :
    atWord d t (encode q)=lookup d t q := by
  induction d with
  | zero => rfl
  | succ d ih =>
    obtain ⟨⟨b,u⟩,eq⟩ := (Fin.consEquiv (fun _ : Fin (d+1) => Levine.Anchor.Bit)).surjective q
    change Fin.cons b u=q at eq
    subst q
    rcases bit_cases b with rfl|rfl <;>
      simp [encode_cons,atWord,lookup,Fin.tail_cons,ih, Nat.add_mul_div_left,
        Nat.add_mod]

theorem transform_pair {d : ℕ} (s t l r : Table d)
    (hl : transform d s=l) (hr : transform d t=r) :
    transform (d+1) (s,t)=(zipWith (·+·) d l r,zipWith (·-·) d l r) := by
  simp only [transform,hl,hr]

end Levine.RankEight
