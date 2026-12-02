import Levine.FiveHatThirdFast
import Levine.FiveHatThirdPrices

/-! Each sequential group checks eight input words and, for the first
nine groups, the sparse integer price for one old normal. -/

namespace Levine.FiveHats.Third.Checked

open Distinct (Label Mode)
open Exclusions (Slot)
open Finset
open scoped BigOperators

def localWord (p : Fin 4) (j : Fin 8) : FlipPattern := ⟨8*p.val+j.val,by omega⟩

private def routedPage : Normal → ℕ := ![0xcccccc896745cc01cccccc896745cc32,0xccccc8c9c4c52031ccccc8c9c7c62031,0xcccc8cc947650231cccc8cc947650231,0xc8ccccc920c5c431c8ccccc927c5c436,0xc4c620c9c7c5c831c4c620c9c7c5c831,0x4c6c02c9c7c58c314c6c02c9c7c58c31,0xcc20c6c4c7c5cc31cc20c6c9c7c8cc31,0xcc026c49c785cc31cc026c49c785cc31,0x2cc4c6987c5cc3102cc4c6987c5cc31]

def cachedMode (a : Normal) (side : Bool) (r : Label) (os : Bool) : Mode :=
  let code := Joint.Checked.digit (routedPage a) (4*(16*side.toNat+r.val)) 4
  if code=12 then (5,os) else (⟨code/2%6,Nat.mod_lt _ (by decide)⟩,code.testBit 0)

def ModeTable (a : Normal) : Prop := ∀ (side : Bool) (r : Label) (os : Bool),
  cachedMode a side r os = routed a side r os

instance (a : Normal) : Decidable (ModeTable a) :=
  inferInstanceAs (Decidable (∀ (_ : Bool) (_ : Label) (_ : Bool), _ = _))

def PointTable (a : Normal) (x : FlipPattern) : Prop := ∀ (r : Label) (side os : Bool),
  scale a * cost (template a) x (cachedMode a side r os) + tabScore a x r + favor a side r x ≤ cap a x

instance (a : Normal) (x : FlipPattern) : Decidable (PointTable a x) :=
  inferInstanceAs (Decidable (∀ (_ : Label) (_ _ : Bool), _ ≤ _))

theorem price_of_arrays (a : Normal)
    (h1 : ∀ v : Slot, (∑ t : Slot,if SevenHat.oddDot (t.val+1) (v.val+1) then cutWeight a t else 0)=edgeWeight a v)
    (h2 : ∀ (r : Label) (i : Head), edgeCoeff a r i=vertexCoeff a r i)
    (h3 : ∀ (x : FlipPattern) (r : Label), (∑ i, vertexCoeff a r i * posBit x i)=tabScore a x r)
    (h4 : ModeTable a) (h5 : ∀ x, PointTable a x)
    (h6 : 5*(∑ x,cap a x)-32*16*(∑ v,cutWeight a v)≤160*scale a) : PriceChecks a :=
  ⟨h1,h2,h3,fun x r b os => (h4 b r os) ▸ h5 x r b os,h6⟩

end Levine.FiveHats.Third.Checked
