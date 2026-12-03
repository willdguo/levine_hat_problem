import Levine.RankSevenData.Core16Sym01ef6789ab45cd23

namespace Levine.RankSeven.Data.Core16MoveL05R12
open Anchor CutSpace Quotient QuotientBridge SpaceCensus LowSigned CoreProfile OrbitPlacement
open Core16 (layout)
set_option maxRecDepth 16384
set_option maxHeartbeats 4000000

private def move : Move 16 (layout 5) (layout 0) ArchiveCore16.loc Chart16.r where
  basis := Core16Sym01ef6789ab45cd23.basis
  dual := Core16Sym01ef6789ab45cd23.dualMap
  pair := Core16Sym01ef6789ab45cd23.paired
  forward := Core16Sym01ef6789ab45cd23.forward
  inverse := Core16Sym01ef6789ab45cd23.inverse
  vertices := ⟨![1,0,3,2,5,4], by decide⟩
  source := ![0,8,3,4,5,2,6,7,1,0,0,0,0,0,0]
  flip := ![true,true,false,false,false,false,false,false,false,true,true,true,true,true,true]
  input := ![0,8,3,4,5,2,6,7,1]
  slots := by decide +kernel
  reads := by decide
  ends := by decide

private theorem identifies : ∀ x : WordCode 9, Chart16.index x = 12 →
    Chart16.index (move.orient x) = 15 := by decide +kernel

theorem apply_price {n : ℕ} (d : Levine.Catalogue.Diagram n)
    (im : LinearMap.range (projected d.first d.second) = decode (Archive.basis 7 16))
    (e : Fin (layout 5).count ↪ Fin n) (o : Fin 15 → Bool)
    (placed : Cores.Matches (layout 5) ArchiveCore16.loc d.first d.second e o)
    (refEq : Chart16.index (word (o ∘ Chart16.r)) = 12)
    (target : Pays 16 (layout 0) ArchiveCore16.loc Chart16.p Chart16.r (Chart16.rep 15)) :
    ∃ w,VisibleCensus.priceCheck d w := by
  let x := move.orient (word (o ∘ Chart16.r))
  have id : Chart16.index x = 15 := identifies _ refEq
  have orient := Chart16.orbit x
  rw [id] at orient
  exact move.price d im e o placed Chart16.p (Chart16.rep 15) _ _ orient target

end Levine.RankSeven.Data.Core16MoveL05R12
