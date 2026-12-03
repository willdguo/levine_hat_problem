import Levine.RankSevenData.Core15Sym012389ab4567cdef

namespace Levine.RankSeven.Data.Core15MoveL04R15
open Anchor CutSpace Quotient QuotientBridge SpaceCensus LowSigned CoreProfile OrbitPlacement
open Core15 (layout)
set_option maxRecDepth 16384
set_option maxHeartbeats 4000000

private def move : Move 15 (layout 4) (layout 2) ArchiveCore15.loc Chart15.r where
  basis := Core15Sym012389ab4567cdef.basis
  dual := Core15Sym012389ab4567cdef.dualMap
  pair := Core15Sym012389ab4567cdef.paired
  forward := Core15Sym012389ab4567cdef.forward
  inverse := Core15Sym012389ab4567cdef.inverse
  vertices := ⟨![0,1,2,3,4,5], by decide⟩
  source := ![0,1,4,5,2,3,6,7,8,0,0,0,0,0,0]
  flip := ![false,false,false,false,false,false,false,false,false,false,false,false,false,false,false]
  input := ![0,1,4,5,2,3,6,7,8]
  slots := by decide +kernel
  reads := by decide
  ends := by decide

private theorem identifies : ∀ x : WordCode 9, Chart15.index x = 15 →
    Chart15.index (move.orient x) = 15 := by decide +kernel

theorem apply_price {n : ℕ} (d : Levine.Catalogue.Diagram n)
    (im : LinearMap.range (projected d.first d.second) = decode (Archive.basis 7 15))
    (e : Fin (layout 4).count ↪ Fin n) (o : Fin 15 → Bool)
    (placed : Cores.Matches (layout 4) ArchiveCore15.loc d.first d.second e o)
    (refEq : Chart15.index (word (o ∘ Chart15.r)) = 15)
    (target : Pays 15 (layout 2) ArchiveCore15.loc Chart15.p Chart15.r (Chart15.rep 15)) :
    ∃ w,VisibleCensus.priceCheck d w := by
  let x := move.orient (word (o ∘ Chart15.r))
  have id : Chart15.index x = 15 := identifies _ refEq
  have orient := Chart15.orbit x
  rw [id] at orient
  exact move.price d im e o placed Chart15.p (Chart15.rep 15) _ _ orient target

end Levine.RankSeven.Data.Core15MoveL04R15
