import Levine.RankSevenData.Core16Sym0de3a7496b85c12f

namespace Levine.RankSeven.Data.Core16MoveL01R03
open Anchor CutSpace Quotient QuotientBridge SpaceCensus LowSigned CoreProfile OrbitPlacement
open Core16 (layout)
set_option maxRecDepth 16384
set_option maxHeartbeats 4000000

private def move : Move 16 (layout 1) (layout 0) ArchiveCore16.loc Chart16.r where
  basis := Core16Sym0de3a7496b85c12f.basis
  dual := Core16Sym0de3a7496b85c12f.dualMap
  pair := Core16Sym0de3a7496b85c12f.paired
  forward := Core16Sym0de3a7496b85c12f.forward
  inverse := Core16Sym0de3a7496b85c12f.inverse
  vertices := ⟨![1,0,5,3,4,2], by decide⟩
  source := ![7,8,5,2,3,4,6,0,1,7,7,7,7,7,7]
  flip := ![true,true,false,false,false,false,true,true,true,true,true,true,true,true,true]
  input := ![7,8,5,2,3,4,6,0,1]
  slots := by decide +kernel
  reads := by decide
  ends := by decide

private theorem identifies : ∀ x : WordCode 9, Chart16.index x = 3 →
    Chart16.index (move.orient x) = 15 := by decide +kernel

theorem apply_price {n : ℕ} (d : Levine.Catalogue.Diagram n)
    (im : LinearMap.range (projected d.first d.second) = decode (Archive.basis 7 16))
    (e : Fin (layout 1).count ↪ Fin n) (o : Fin 15 → Bool)
    (placed : Cores.Matches (layout 1) ArchiveCore16.loc d.first d.second e o)
    (refEq : Chart16.index (word (o ∘ Chart16.r)) = 3)
    (target : Pays 16 (layout 0) ArchiveCore16.loc Chart16.p Chart16.r (Chart16.rep 15)) :
    ∃ w,VisibleCensus.priceCheck d w := by
  let x := move.orient (word (o ∘ Chart16.r))
  have id : Chart16.index x = 15 := identifies _ refEq
  have orient := Chart16.orbit x
  rw [id] at orient
  exact move.price d im e o placed Chart16.p (Chart16.rep 15) _ _ orient target

end Levine.RankSeven.Data.Core16MoveL01R03
