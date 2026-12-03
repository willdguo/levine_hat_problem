import Levine.RankSevenData.Core15Sym0f2da587694bc3e1

namespace Levine.RankSeven.Data.Core15MoveL03R00
open Anchor CutSpace Quotient QuotientBridge SpaceCensus LowSigned CoreProfile OrbitPlacement
open Core15 (layout)
set_option maxRecDepth 16384
set_option maxHeartbeats 4000000

private def move : Move 15 (layout 3) (layout 2) ArchiveCore15.loc Chart15.r where
  basis := Core15Sym0f2da587694bc3e1.basis
  dual := Core15Sym0f2da587694bc3e1.dualMap
  pair := Core15Sym0f2da587694bc3e1.paired
  forward := Core15Sym0f2da587694bc3e1.forward
  inverse := Core15Sym0f2da587694bc3e1.inverse
  vertices := ⟨![1,0,2,4,3,5], by decide⟩
  source := ![8,1,5,4,3,2,6,7,0,8,8,8,8,8,8]
  flip := ![false,false,false,false,false,false,false,true,false,false,false,false,false,false,false]
  input := ![8,1,5,4,3,2,6,7,0]
  slots := by decide +kernel
  reads := by decide
  ends := by decide

private theorem identifies : ∀ x : WordCode 9, Chart15.index x = 0 →
    Chart15.index (move.orient x) = 15 := by decide +kernel

theorem apply_price {n : ℕ} (d : Levine.Catalogue.Diagram n)
    (im : LinearMap.range (projected d.first d.second) = decode (Archive.basis 7 15))
    (e : Fin (layout 3).count ↪ Fin n) (o : Fin 15 → Bool)
    (placed : Cores.Matches (layout 3) ArchiveCore15.loc d.first d.second e o)
    (refEq : Chart15.index (word (o ∘ Chart15.r)) = 0)
    (target : Pays 15 (layout 2) ArchiveCore15.loc Chart15.p Chart15.r (Chart15.rep 15)) :
    ∃ w,VisibleCensus.priceCheck d w := by
  let x := move.orient (word (o ∘ Chart15.r))
  have id : Chart15.index x = 15 := identifies _ refEq
  have orient := Chart15.orbit x
  rw [id] at orient
  exact move.price d im e o placed Chart15.p (Chart15.rep 15) _ _ orient target

end Levine.RankSeven.Data.Core15MoveL03R00
