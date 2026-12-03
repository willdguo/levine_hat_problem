import Levine.RankSevenData.Core16Sym0189ab2367efcd45

namespace Levine.RankSeven.Data.Core16MoveL03R15
open Anchor CutSpace Quotient QuotientBridge SpaceCensus LowSigned CoreProfile OrbitPlacement
open Core16 (layout)
set_option maxRecDepth 16384
set_option maxHeartbeats 4000000

private def move : Move 16 (layout 3) (layout 0) ArchiveCore16.loc Chart16.r where
  basis := Core16Sym0189ab2367efcd45.basis
  dual := Core16Sym0189ab2367efcd45.dualMap
  pair := Core16Sym0189ab2367efcd45.paired
  forward := Core16Sym0189ab2367efcd45.forward
  inverse := Core16Sym0189ab2367efcd45.inverse
  vertices := ⟨![1,3,2,0,4,5], by decide⟩
  source := ![0,4,5,1,3,8,6,7,2,0,0,0,0,0,0]
  flip := ![false,true,false,true,false,false,false,false,false,false,false,false,false,false,false]
  input := ![0,4,5,1,3,8,6,7,2]
  slots := by decide +kernel
  reads := by decide
  ends := by decide

private theorem identifies : ∀ x : WordCode 9, Chart16.index x = 15 →
    Chart16.index (move.orient x) = 15 := by decide +kernel

theorem apply_price {n : ℕ} (d : Levine.Catalogue.Diagram n)
    (im : LinearMap.range (projected d.first d.second) = decode (Archive.basis 7 16))
    (e : Fin (layout 3).count ↪ Fin n) (o : Fin 15 → Bool)
    (placed : Cores.Matches (layout 3) ArchiveCore16.loc d.first d.second e o)
    (refEq : Chart16.index (word (o ∘ Chart16.r)) = 15)
    (target : Pays 16 (layout 0) ArchiveCore16.loc Chart16.p Chart16.r (Chart16.rep 15)) :
    ∃ w,VisibleCensus.priceCheck d w := by
  let x := move.orient (word (o ∘ Chart16.r))
  have id : Chart16.index x = 15 := identifies _ refEq
  have orient := Chart16.orbit x
  rw [id] at orient
  exact move.price d im e o placed Chart16.p (Chart16.rep 15) _ _ orient target

end Levine.RankSeven.Data.Core16MoveL03R15
