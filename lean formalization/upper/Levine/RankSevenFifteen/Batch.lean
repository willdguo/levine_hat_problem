import Levine.RankSevenFifteen.Bank

/-! Check a whole subtree of lifts in parallel. Each lift occupies 256
bits. Its seven price fields occupy the low 224 bits of that space.
For one syndrome each direction has just two possible effects. -/
namespace Levine.RankSeven.Fifteen.Batch
open ChartWalsh

def join (width : ℕ) (f : ℕ → ℕ) : List ℕ → ℕ
  | [] => 0
  | a::as => f a + (join width f as <<< (256*width))

def repeatWord (cs : List ℕ) (x : ℕ) : ℕ → ℕ
  | 0 => x
  | n+1 => join (cs.length^n) (fun _ => repeatWord cs x n) cs

def stripe (cs : List ℕ) (s : Fin 16) : ℕ → ℕ → ℕ → ℕ
  | 0, w, z => if s = 0 then word 2048 else word (w + z % w)
  | n+1, w, z =>
    let left := stripe cs s n (w*2) z
    let right := stripe cs s n (w*2) (z+w)
    join (cs.length^n) (fun a => if a.testBit s.val then right else left) cs

def total (p : FourSubspaces.Index) (n : ℕ) (path : List ℕ) : ℕ :=
  let cs := choices p
  let xs := members p
  let w := 2^(4+path.length)
  (xs.map (fun s => stripe cs s n w (prefixCode s path))).sum +
    repeatWord cs ((meter-xs.length*bias)*ones) n

def flags (x : ℕ) : ℕ :=
  let pair := x ||| (x >>> 32)
  let four := pair ||| (pair >>> 64)
  four ||| (pair >>> 128) ||| (x >>> 192)

def test (p : FourSubspaces.Index) (n : ℕ) (path : List ℕ) : Bool :=
  let mask := repeatWord (choices p) meter n
  (flags (total p n path) &&& mask) == mask

def check (p : FourSubspaces.Index) (n : ℕ) : ℕ → List ℕ → Bool
  | 0, path => test p n path
  | m+1, path => paid p path || (choices p).all (fun a => check p n m (a::path))

end Levine.RankSeven.Fifteen.Batch
