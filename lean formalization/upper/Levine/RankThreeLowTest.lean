import Levine.LowSignedMatrixRows
import Levine.RankThreeSparseUniform
import Levine.RankThreeCutWords
import Levine.RankThreeLowTargets.Prices
import Levine.RankThreeLowTargetData

namespace Levine.RankThreeLowModel
open LowSigned

def row (i : ℕ) : LowSigned.Row :=
  let v := code i
  let s := RankThreeLowData.unpackStars v
  let q := extra (v >>> 274)
  ⟨i, s, ⟨v%16-1, (v >>> 154)%2^60, (v >>> 214)%2^60⟩, cuts s, q.1, q.2⟩

def testWith (bank : ℕ → Profile) (i : ℕ) :=
  let r := row i
  LowUnsigned.shapeOK r.layout r.stars &&
    ((RankThreeSparse.check r.layout bank r.tags (RankThreeSparse.mask i) r.exception &&
      r.special.all (fun v => (cost v.2).raw.fits r.layout v.1)) &&
      r.terminal.all (fun z => decide ((r.number,z.val) ∈ links)))

end Levine.RankThreeLowModel
