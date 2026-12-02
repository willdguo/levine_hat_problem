import Levine.GraphRankOneCanonical
import Levine.GraphRankOnePlacement

/-! Each record is accompanied by an explicit change of formal coordinates
and an injective relabelling of its hat vertices. -/

namespace Levine.GraphRankOne

open Anchor CutSpace QuotientBridge QuotientSymmetry QuotientRankOne

abbrev Slot := Fin 15
abbrev Gen := Fin 4

def slotStep (a : Gen) : Slot → Slot :=
  match a.val with
  | 0 => ![1,0,2,3,5,4,6,7,9,8,10,11,13,12,14]
  | 1 => ![0,3,4,1,2,5,6,7,8,11,12,9,10,13,14]
  | 2 => ![0,1,2,7,8,9,10,3,4,5,6,11,12,13,14]
  | _ => ![0,2,1,3,4,6,5,7,8,10,9,11,12,14,13]

private theorem step_spec : ∀ g v, numbered (slotStep g v) = points (generator g) (numbered v) := by decide

def slotWord : List Gen → Slot → Slot
  | [],v => v
  | g::gs,v => slotStep g (slotWord gs v)

def basisWord : List Gen → Four ≃ₗ[Bit] Four
  | [] => LinearEquiv.refl Bit Four
  | g::gs => (basisWord gs).trans (generator g)

theorem slot_word (w : List Gen) (v : Slot) : numbered (slotWord w v) = points (basisWord w) (numbered v) := by
  induction w with
  | nil => rfl
  | cons g gs ih =>
    exact (step_spec g (slotWord gs v)).trans (congrArg (points (generator g)) ih)

private def move {s t : List ℕ} (w : List Gen) (p : Slot → Slot)
    (v : Fin t.length → Fin s.length)
    (hp : ∀ a, slotWord w a = p a)
    (hv : ∀ a b, v a = v b → a = b)
    (hc : ∀ a (k : Slot), (t.get a).testBit k.val = true → (s.get (v a)).testBit (p k).val = true) :
    Transport s t where
  basis := basisWord w
  vertex := ⟨v,fun {_ _} h => hv _ _ h⟩
  incidence a k hk := by
    rw [← slot_word, Equiv.symm_apply_apply, hp]
    exact hc a k hk

structure Move where
  source : List ℕ
  target : Fin 16
  witness : Transport source (canonical target)

private def move2_0 : Move where
  source := [52,52,13515,19275,32640]
  target := 0
  witness := move [] ![0,1,2,3,4,5,6,7,8,9,10,11,12,13,14] (![0,1,2,3,4] : Fin 5 → Fin 5) (by decide) (by decide) (by decide)

private def move2_1 : Move where
  source := [52,13515,19275,32692]
  target := 1
  witness := move [] ![0,1,2,3,4,5,6,7,8,9,10,11,12,13,14] (![0,1,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move2_2 : Move where
  source := [52,13515,19327,32640]
  target := 1
  witness := move [3,1,3,2,0,1,0,3,2,1,3] ![7,10,2,12,4,5,13,0,8,9,1,11,3,6,14] (![0,1,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move2_3 : Move where
  source := [52,13567,19275,32640]
  target := 1
  witness := move [2,1,0,3,1,3,2,1,3,0,1,2] ![11,9,5,8,4,2,14,7,3,1,13,0,12,10,6] (![0,3,2,1] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move2_4 : Move where
  source := [1996,13063,19635,30840]
  target := 2
  witness := move [] ![0,1,2,3,4,5,6,7,8,9,10,11,12,13,14] (![0,1,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move2_5 : Move where
  source := [1996,13107,19591,30840]
  target := 2
  witness := move [2,1,3,1,2] ![0,1,2,3,4,5,6,8,7,10,9,12,11,14,13] (![0,2,1,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move2_6 : Move where
  source := [1996,13107,19635,30796]
  target := 2
  witness := move [3,2,1,0,3,2,1,3,2,0,1,3,2] ![11,14,2,8,4,5,9,7,3,6,10,0,12,13,1] (![0,3,2,1] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move2_7 : Move where
  source := [2040,13063,19591,30840]
  target := 2
  witness := move [3,1,3,2,1,0,3,1,3,2,1,3] ![7,10,2,12,4,5,13,8,0,1,9,3,11,14,6] (![1,2,0,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move2_8 : Move where
  source := [2040,13063,19635,30796]
  target := 2
  witness := move [1,2,0,1,3,1,2,0,1] ![0,1,2,3,4,5,6,11,12,13,14,7,8,9,10] (![3,1,2,0] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move2_9 : Move where
  source := [2040,13107,19591,30796]
  target := 2
  witness := move [3,0,1,0,3] ![3,6,2,0,4,5,1,7,11,14,10,8,12,13,9] (![2,3,0,1] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move2_10 : Move where
  source := [6610,11545,21165,26214]
  target := 2
  witness := move [1] ![0,3,4,1,2,5,6,7,8,11,12,9,10,13,14] (![0,1,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move2_11 : Move where
  source := [6610,11565,21145,26214]
  target := 2
  witness := move [2,1,3,1,2,1] ![0,3,4,1,2,5,6,8,7,12,11,10,9,14,13] (![0,2,1,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move2_12 : Move where
  source := [6610,11565,21165,26194]
  target := 2
  witness := move [1,3,2,1,0,3,2,1,3,2,0,1,3,2] ![9,14,4,8,2,5,11,7,1,6,12,0,10,13,3] (![0,3,2,1] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move2_13 : Move where
  source := [6630,11545,21145,26214]
  target := 2
  witness := move [2,1,0,3,1,3,2,1,3,0,1,2,1] ![11,8,4,9,5,2,14,7,3,0,12,1,13,10,6] (![2,1,0,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move2_14 : Move where
  source := [6630,11545,21165,26194]
  target := 2
  witness := move [2,0,1,3,1,2,0,1] ![0,3,4,1,2,5,6,9,10,13,14,7,8,11,12] (![3,1,2,0] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move2_15 : Move where
  source := [6630,11565,21145,26194]
  target := 2
  witness := move [1,3,0,1,0,3] ![1,6,4,0,2,5,3,7,9,14,12,8,10,13,11] (![2,3,0,1] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move2_16 : Move where
  source := [7710,10965,21857,25002]
  target := 2
  witness := move [3,0,1,0,3,0,1] ![6,0,5,3,2,4,1,7,14,8,13,11,10,12,9] (![3,2,1,0] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move2_17 : Move where
  source := [7710,10977,21845,25002]
  target := 2
  witness := move [2,0,1,3,1,2,1] ![1,3,5,0,2,4,6,9,7,13,11,10,8,14,12] (![1,3,0,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move2_18 : Move where
  source := [7710,10977,21857,24990]
  target := 2
  witness := move [3,2,1,0,3,2,1,3,2,0,1,3,2,0,1] ![14,8,5,11,2,4,9,7,6,0,13,3,10,12,1] (![1,2,3,0] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move2_19 : Move where
  source := [7722,10965,21845,25002]
  target := 2
  witness := move [2,1,0,3,1,3,2,1,3,0,1,2] ![11,9,5,8,4,2,14,7,3,1,13,0,12,10,6] (![3,0,1,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move2_20 : Move where
  source := [7722,10965,21857,24990]
  target := 2
  witness := move [2,1,3,1,2,0,1] ![1,3,5,0,2,4,6,8,10,12,14,7,9,11,13] (![2,0,3,1] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move2_21 : Move where
  source := [7722,10977,21845,24990]
  target := 2
  witness := move [0,1] ![1,3,5,0,2,4,6,7,9,11,13,8,10,12,14] (![1,0,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move2_22 : Move where
  source := [13515,19327,32692]
  target := 3
  witness := move [] ![0,1,2,3,4,5,6,7,8,9,10,11,12,13,14] (![0,1,2] : Fin 3 → Fin 3) (by decide) (by decide) (by decide)

private def move2_23 : Move where
  source := [13567,19275,32692]
  target := 3
  witness := move [2,1,3,1,2] ![0,1,2,3,4,5,6,8,7,10,9,12,11,14,13] (![1,0,2] : Fin 3 → Fin 3) (by decide) (by decide) (by decide)

private def move2_24 : Move where
  source := [13567,19327,32640]
  target := 3
  witness := move [2,1,0,3,1,3,2,1,3,0,1,2] ![11,9,5,8,4,2,14,7,3,1,13,0,12,10,6] (![2,1,0] : Fin 3 → Fin 3) (by decide) (by decide) (by decide)

private def move4_0 : Move where
  source := [116,13503,19275,32640]
  target := 4
  witness := move [] ![0,1,2,3,4,5,6,7,8,9,10,11,12,13,14] (![0,1,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move4_1 : Move where
  source := [116,13515,19263,32640]
  target := 4
  witness := move [2,1,3,1,2] ![0,1,2,3,4,5,6,8,7,10,9,12,11,14,13] (![0,2,1,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move4_2 : Move where
  source := [1932,13107,19655,30840]
  target := 5
  witness := move [] ![0,1,2,3,4,5,6,7,8,9,10,11,12,13,14] (![0,1,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move4_3 : Move where
  source := [1932,13127,19635,30840]
  target := 5
  witness := move [2,1,3,1,2] ![0,1,2,3,4,5,6,8,7,10,9,12,11,14,13] (![0,2,1,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move4_4 : Move where
  source := [2040,13107,19655,30732]
  target := 5
  witness := move [1,2,0,1,3,1,2,0,1] ![0,1,2,3,4,5,6,11,12,13,14,7,8,9,10] (![3,1,2,0] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move4_5 : Move where
  source := [2040,13127,19635,30732]
  target := 5
  witness := move [1,3,2,0,1,3,1,0,3,2,1] ![0,1,2,3,4,5,6,12,11,14,13,8,7,10,9] (![3,2,1,0] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move4_6 : Move where
  source := [6546,11565,21209,26214]
  target := 5
  witness := move [1] ![0,3,4,1,2,5,6,7,8,11,12,9,10,13,14] (![0,1,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move4_7 : Move where
  source := [6546,11609,21165,26214]
  target := 5
  witness := move [2,1,3,1,2,1] ![0,3,4,1,2,5,6,8,7,12,11,10,9,14,13] (![0,2,1,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move4_8 : Move where
  source := [6630,11565,21209,26130]
  target := 5
  witness := move [2,0,1,3,1,2,0,1] ![0,3,4,1,2,5,6,9,10,13,14,7,8,11,12] (![3,1,2,0] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move4_9 : Move where
  source := [6630,11609,21165,26130]
  target := 5
  witness := move [3,2,0,1,3,1,0,3,2,1] ![0,3,4,1,2,5,6,10,9,14,13,8,7,12,11] (![3,2,1,0] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move4_10 : Move where
  source := [7710,10913,21845,25066]
  target := 5
  witness := move [0,1] ![1,3,5,0,2,4,6,7,9,11,13,8,10,12,14] (![1,0,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move4_11 : Move where
  source := [7710,10965,21793,25066]
  target := 5
  witness := move [2,1,3,1,2,0,1] ![1,3,5,0,2,4,6,8,10,12,14,7,9,11,13] (![2,0,3,1] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move4_12 : Move where
  source := [7786,10913,21845,24990]
  target := 5
  witness := move [2,0,1,3,1,2,1] ![1,3,5,0,2,4,6,9,7,13,11,10,8,14,12] (![1,3,0,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move4_13 : Move where
  source := [7786,10965,21793,24990]
  target := 5
  witness := move [2,1,3,0,1,0,3,1,2,1] ![1,3,5,0,2,4,6,10,8,14,12,9,7,13,11] (![2,3,0,1] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move4_14 : Move where
  source := [13503,19275,32756]
  target := 6
  witness := move [] ![0,1,2,3,4,5,6,7,8,9,10,11,12,13,14] (![0,1,2] : Fin 3 → Fin 3) (by decide) (by decide) (by decide)

private def move4_15 : Move where
  source := [13515,19263,32756]
  target := 6
  witness := move [2,1,3,1,2] ![0,1,2,3,4,5,6,8,7,10,9,12,11,14,13] (![1,0,2] : Fin 3 → Fin 3) (by decide) (by decide) (by decide)

private def move6_0 : Move where
  source := [372,13515,19007,32640]
  target := 7
  witness := move [] ![0,1,2,3,4,5,6,7,8,9,10,11,12,13,14] (![0,1,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move6_1 : Move where
  source := [1676,13107,19911,30840]
  target := 7
  witness := move [1,3,2,1,3,2] ![0,8,7,1,2,10,9,4,3,11,12,6,5,13,14] (![0,1,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move6_2 : Move where
  source := [2040,12871,19635,30988]
  target := 8
  witness := move [] ![0,1,2,3,4,5,6,7,8,9,10,11,12,13,14] (![0,1,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move6_3 : Move where
  source := [6290,11565,21465,26214]
  target := 7
  witness := move [3,2,1,3,2] ![0,8,7,3,4,12,11,2,1,9,10,6,5,13,14] (![0,1,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move6_4 : Move where
  source := [6630,11353,21165,26386]
  target := 8
  witness := move [1] ![0,3,4,1,2,5,6,7,8,11,12,9,10,13,14] (![0,1,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move6_5 : Move where
  source := [7710,11169,21845,24810]
  target := 8
  witness := move [3,2,1,3,2] ![0,8,7,3,4,12,11,2,1,9,10,6,5,13,14] (![0,1,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move6_6 : Move where
  source := [8042,10965,21537,24990]
  target := 7
  witness := move [2,1,0,3,0,1,2] ![8,1,10,3,12,5,14,7,0,9,2,11,4,13,6] (![2,3,0,1] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move6_7 : Move where
  source := [13759,19275,32500]
  target := 9
  witness := move [] ![0,1,2,3,4,5,6,7,8,9,10,11,12,13,14] (![0,1,2] : Fin 3 → Fin 3) (by decide) (by decide) (by decide)

private def move8_0 : Move where
  source := [820,13515,18559,32640]
  target := 10
  witness := move [] ![0,1,2,3,4,5,6,7,8,9,10,11,12,13,14] (![0,1,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move8_1 : Move where
  source := [820,13515,19275,31924]
  target := 10
  witness := move [3,1,3,2,0,1,0,3,2,1,3] ![7,10,2,12,4,5,13,0,8,9,1,11,3,6,14] (![0,1,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move8_2 : Move where
  source := [820,13515,19635,31564]
  target := 10
  witness := move [3,2,1,3,2,0,1,0,3,2,1,3] ![3,6,2,12,8,9,13,0,4,5,1,11,7,10,14] (![0,1,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move8_3 : Move where
  source := [820,13515,20359,30840]
  target := 10
  witness := move [2] ![0,1,2,7,8,9,10,3,4,5,6,11,12,13,14] (![0,1,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move8_4 : Move where
  source := [1228,13107,18559,32640]
  target := 10
  witness := move [1,3,2,1,3,1,2,1] ![0,1,2,4,3,6,5,8,7,10,9,11,12,13,14] (![0,1,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move8_5 : Move where
  source := [1228,13107,19275,31924]
  target := 10
  witness := move [3,1,3,0,1,3,2,1,3,1] ![4,5,2,12,7,10,13,0,3,6,1,11,8,9,14] (![0,1,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move8_6 : Move where
  source := [1228,13107,19635,31564]
  target := 10
  witness := move [3,2,1,3,0,1,3,2,1,3,1] ![8,9,2,12,3,6,13,0,7,10,1,11,4,5,14] (![0,1,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move8_7 : Move where
  source := [1228,13107,20359,30840]
  target := 10
  witness := move [1,3,2,1,3,2,1] ![0,1,2,8,7,10,9,4,3,6,5,11,12,13,14] (![0,1,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move8_8 : Move where
  source := [2040,12295,18559,32640]
  target := 10
  witness := move [1,0,3,1,3,0,1] ![5,4,2,3,1,0,6,7,13,12,10,11,9,8,14] (![1,0,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move8_9 : Move where
  source := [2040,12295,19275,31924]
  target := 10
  witness := move [1,0,3,1,3,0,1,2] ![5,4,2,7,13,12,10,3,1,0,6,11,9,8,14] (![1,0,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move8_10 : Move where
  source := [2040,12295,19635,31564]
  target := 10
  witness := move [2,1,0,3,1,3,0,1,2] ![9,8,2,3,13,12,6,7,1,0,10,11,5,4,14] (![1,0,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move8_11 : Move where
  source := [2040,12295,20359,30840]
  target := 10
  witness := move [2,1,0,3,1,3,0,1] ![9,8,2,7,1,0,10,3,13,12,6,11,5,4,14] (![1,0,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move8_12 : Move where
  source := [6630,11801,20889,26214]
  target := 11
  witness := move [] ![0,1,2,3,4,5,6,7,8,9,10,11,12,13,14] (![0,1,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move8_13 : Move where
  source := [6630,11801,21165,25938]
  target := 11
  witness := move [3,1,3,0,1,3,2,0,1,3,1,0] ![4,5,2,13,10,7,12,0,3,6,1,14,9,8,11] (![2,3,1,0] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move8_14 : Move where
  source := [6630,11801,21845,25258]
  target := 11
  witness := move [2,1,0,3,1,3,0,1,2] ![9,8,2,3,13,12,6,7,1,0,10,11,5,4,14] (![0,1,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move8_15 : Move where
  source := [6630,11801,22113,24990]
  target := 11
  witness := move [3,2,0,1,3,1,0,3] ![0,1,2,10,9,8,7,3,4,5,6,14,13,12,11] (![3,2,1,0] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move8_16 : Move where
  source := [6866,11565,20889,26214]
  target := 11
  witness := move [3,1,0,3,0,1,3,2] ![4,5,2,7,12,13,10,3,0,1,6,11,8,9,14] (![1,0,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move8_17 : Move where
  source := [6866,11565,21165,25938]
  target := 11
  witness := move [1,3,0,1,0,3,1] ![1,0,2,6,4,5,3,7,9,8,10,14,12,13,11] (![2,3,0,1] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move8_18 : Move where
  source := [6866,11565,21845,25258]
  target := 11
  witness := move [2,0] ![1,0,2,7,9,8,10,3,5,4,6,11,13,12,14] (![1,0,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move8_19 : Move where
  source := [6866,11565,22113,24990]
  target := 11
  witness := move [3,2,1,3,0,1,3,2,1,3,1,0] ![9,8,2,12,6,3,13,0,10,7,1,11,5,4,14] (![1,0,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move8_20 : Move where
  source := [7466,10965,20889,26214]
  target := 11
  witness := move [3,2,1,0,3,0,1,3,2] ![8,9,2,3,12,13,6,7,0,1,10,11,4,5,14] (![1,0,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move8_21 : Move where
  source := [7466,10965,21165,25938]
  target := 11
  witness := move [1,3,2,1,3,2,1,0] ![1,0,2,8,10,7,9,4,6,3,5,11,13,12,14] (![1,0,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move8_22 : Move where
  source := [7466,10965,21845,25258]
  target := 11
  witness := move [0] ![1,0,2,3,5,4,6,7,9,8,10,11,13,12,14] (![1,0,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move8_23 : Move where
  source := [7466,10965,22113,24990]
  target := 11
  witness := move [3,1,3,0,1,3,2,1,3,1,0] ![5,4,2,12,10,7,13,0,6,3,1,11,9,8,14] (![1,0,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move8_24 : Move where
  source := [7710,10721,20889,26214]
  target := 11
  witness := move [2] ![0,1,2,7,8,9,10,3,4,5,6,11,12,13,14] (![0,1,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move8_25 : Move where
  source := [7710,10721,21165,25938]
  target := 11
  witness := move [3,2,1,3,0,1,3,2,0,1,3,1,0] ![8,9,2,13,6,3,12,0,7,10,1,14,5,4,11] (![2,3,1,0] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move8_26 : Move where
  source := [7710,10721,21845,25258]
  target := 11
  witness := move [1,0,3,1,3,0,1,2] ![5,4,2,7,13,12,10,3,1,0,6,11,9,8,14] (![0,1,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move8_27 : Move where
  source := [7710,10721,22113,24990]
  target := 11
  witness := move [3,0,1,3,1,0,3] ![0,1,2,6,5,4,3,7,8,9,10,14,13,12,11] (![3,2,1,0] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move8_28 : Move where
  source := [14335,18559,32640]
  target := 12
  witness := move [] ![0,1,2,3,4,5,6,7,8,9,10,11,12,13,14] (![0,1,2] : Fin 3 → Fin 3) (by decide) (by decide) (by decide)

private def move8_29 : Move where
  source := [14335,19275,31924]
  target := 12
  witness := move [1,0,3,1,3,0,1,2] ![5,4,2,7,13,12,10,3,1,0,6,11,9,8,14] (![0,2,1] : Fin 3 → Fin 3) (by decide) (by decide) (by decide)

private def move8_30 : Move where
  source := [14335,19635,31564]
  target := 12
  witness := move [2,1,0,3,1,3,0,1,2] ![9,8,2,3,13,12,6,7,1,0,10,11,5,4,14] (![0,2,1] : Fin 3 → Fin 3) (by decide) (by decide) (by decide)

private def move8_31 : Move where
  source := [14335,20359,30840]
  target := 12
  witness := move [2] ![0,1,2,7,8,9,10,3,4,5,6,11,12,13,14] (![0,1,2] : Fin 3 → Fin 3) (by decide) (by decide) (by decide)

private def move9_0 : Move where
  source := [668,1380,7298,10313,20529,25346]
  target := 13
  witness := move [] ![0,1,2,3,4,5,6,7,8,9,10,11,12,13,14] (![0,1,2,3,4,5] : Fin 6 → Fin 6) (by decide) (by decide) (by decide)

private def move10_0 : Move where
  source := [2040,14343,16511,32640]
  target := 14
  witness := move [] ![0,1,2,3,4,5,6,7,8,9,10,11,12,13,14] (![0,1,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_1 : Move where
  source := [2040,14343,18311,30840]
  target := 14
  witness := move [2] ![0,1,2,7,8,9,10,3,4,5,6,11,12,13,14] (![0,1,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_2 : Move where
  source := [2040,14343,19275,29876]
  target := 14
  witness := move [3,1,0,3,2,0,1,3,2,0,1] ![12,2,13,4,7,5,10,3,8,6,9,0,11,1,14] (![0,1,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_3 : Move where
  source := [2040,14343,19635,29516]
  target := 14
  witness := move [3,2,1,0,3,2,0,1,3,2,0,1] ![12,2,13,8,3,9,6,7,4,10,5,0,11,1,14] (![0,1,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_4 : Move where
  source := [2040,14343,21165,27986]
  target := 14
  witness := move [1,0,3,2,1,3,0,1,2,1] ![11,1,13,4,8,6,10,3,7,5,9,0,12,2,14] (![0,1,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_5 : Move where
  source := [2040,14343,21845,27306]
  target := 14
  witness := move [1,0,3,2,1,3,2,0,1] ![11,1,13,3,7,5,9,4,8,6,10,0,12,2,14] (![0,1,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_6 : Move where
  source := [2040,14343,22937,26214]
  target := 14
  witness := move [0,1,0,3,2,1,3,2,0,1] ![11,0,12,3,7,4,8,5,9,6,10,1,13,2,14] (![0,1,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_7 : Move where
  source := [2040,14343,24161,24990]
  target := 14
  witness := move [0,1,0,3,2,1,3,0,1,2,1] ![11,0,12,5,9,6,10,3,7,4,8,1,13,2,14] (![0,1,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_8 : Move where
  source := [2868,13515,16511,32640]
  target := 14
  witness := move [3,1,3,0,1] ![4,2,5,0,3,1,6,7,12,10,13,8,11,9,14] (![1,0,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_9 : Move where
  source := [2868,13515,18311,30840]
  target := 14
  witness := move [3,2,1,3,0,1] ![8,2,9,0,7,1,10,3,12,6,13,4,11,5,14] (![1,0,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_10 : Move where
  source := [2868,13515,19275,29876]
  target := 14
  witness := move [3,1,3,0,1,2] ![4,2,5,7,12,10,13,0,3,1,6,8,11,9,14] (![1,0,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_11 : Move where
  source := [2868,13515,19635,29516]
  target := 14
  witness := move [3,2,1,3,0,1,2] ![8,2,9,3,12,6,13,0,7,1,10,4,11,5,14] (![1,0,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_12 : Move where
  source := [2868,13515,21165,27986]
  target := 14
  witness := move [1,3,2,1,3,0,1,2] ![8,4,11,1,10,6,13,0,7,3,12,2,9,5,14] (![1,0,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_13 : Move where
  source := [2868,13515,21845,27306]
  target := 14
  witness := move [0,1,3,2,1,3,0,1] ![9,5,11,1,7,3,13,0,10,6,12,2,8,4,14] (![1,0,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_14 : Move where
  source := [2868,13515,22937,26214]
  target := 14
  witness := move [1,3,2,1,3,0,1] ![8,4,11,0,7,3,12,1,10,6,13,2,9,5,14] (![1,0,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_15 : Move where
  source := [2868,13515,24161,24990]
  target := 14
  witness := move [0,1,3,2,1,3,0,1,2] ![9,5,11,0,10,6,12,1,7,3,13,2,8,4,14] (![1,0,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_16 : Move where
  source := [3276,13107,16511,32640]
  target := 14
  witness := move [3,2,1,3,1,2,0,1] ![2,3,6,0,1,4,5,8,9,12,13,7,10,11,14] (![1,0,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_17 : Move where
  source := [3276,13107,18311,30840]
  target := 14
  witness := move [3,1,3,1,2,0,1] ![2,7,10,0,1,8,9,4,5,12,13,3,6,11,14] (![1,0,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_18 : Move where
  source := [3276,13107,19275,29876]
  target := 14
  witness := move [3,1,3,0,1,2,0,1] ![2,7,10,4,5,12,13,0,1,8,9,3,6,11,14] (![1,0,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_19 : Move where
  source := [3276,13107,19635,29516]
  target := 14
  witness := move [3,2,1,3,0,1,2,0,1] ![2,3,6,8,9,12,13,0,1,4,5,7,10,11,14] (![1,0,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_20 : Move where
  source := [3276,13107,21165,27986]
  target := 14
  witness := move [1,3,2,1,3,0,1,3,2,1,3,0,1] ![10,11,6,8,1,4,13,0,9,12,5,7,2,3,14] (![1,0,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_21 : Move where
  source := [3276,13107,21845,27306]
  target := 14
  witness := move [0,1,2,0,1] ![3,7,11,1,5,9,13,0,4,8,12,2,6,10,14] (![1,0,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_22 : Move where
  source := [3276,13107,22937,26214]
  target := 14
  witness := move [1,2,0,1] ![3,7,11,0,4,8,12,1,5,9,13,2,6,10,14] (![1,0,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_23 : Move where
  source := [3276,13107,24161,24990]
  target := 14
  witness := move [0,1,3,2,1,3,0,1,3,2,1,3,0,1] ![10,11,6,9,0,5,12,1,8,13,4,7,2,3,14] (![1,0,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_24 : Move where
  source := [4818,11565,16511,32640]
  target := 14
  witness := move [1,3,2,1,3,1,2,0,1] ![4,1,6,0,3,2,5,8,11,10,13,7,12,9,14] (![1,0,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_25 : Move where
  source := [4818,11565,18311,30840]
  target := 14
  witness := move [2,0,1] ![1,7,9,0,2,8,10,3,5,11,13,4,6,12,14] (![1,0,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_26 : Move where
  source := [4818,11565,19275,29876]
  target := 14
  witness := move [3,1,3,0,1,2,1] ![4,7,12,2,5,10,13,0,3,8,11,1,6,9,14] (![1,0,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_27 : Move where
  source := [4818,11565,19635,29516]
  target := 14
  witness := move [3,2,1,3,0,1,3,2,1,3,0,1] ![12,9,6,8,3,2,13,0,11,10,5,7,4,1,14] (![1,0,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_28 : Move where
  source := [4818,11565,21165,27986]
  target := 14
  witness := move [1,3,2,1,3,0,1,2,0,1] ![4,1,6,8,11,10,13,0,3,2,5,7,12,9,14] (![1,0,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_29 : Move where
  source := [4818,11565,21845,27306]
  target := 14
  witness := move [0,1,2,1] ![1,7,9,3,5,11,13,0,2,8,10,4,6,12,14] (![1,0,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_30 : Move where
  source := [4818,11565,22937,26214]
  target := 14
  witness := move [3,1,3,2,0,1] ![4,7,12,0,3,8,11,2,5,10,13,1,6,9,14] (![1,0,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_31 : Move where
  source := [4818,11565,24161,24990]
  target := 14
  witness := move [3,2,1,3,0,1,3,2,1,3,0,1,2] ![12,9,6,0,11,10,5,8,3,2,13,7,4,1,14] (![1,0,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_32 : Move where
  source := [5418,10965,16511,32640]
  target := 14
  witness := move [0,1] ![1,3,5,0,2,4,6,7,9,11,13,8,10,12,14] (![1,0,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_33 : Move where
  source := [5418,10965,18311,30840]
  target := 14
  witness := move [1,3,2,1,3,2,0,1] ![8,1,10,0,7,2,9,4,11,6,13,3,12,5,14] (![1,0,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_34 : Move where
  source := [5418,10965,19275,29876]
  target := 14
  witness := move [3,1,3,0,1,3,2,1,3,0,1] ![12,5,10,4,7,2,13,0,11,6,9,3,8,1,14] (![1,0,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_35 : Move where
  source := [5418,10965,19635,29516]
  target := 14
  witness := move [3,2,1,3,0,1,2,1] ![8,3,12,2,9,6,13,0,7,4,11,1,10,5,14] (![1,0,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_36 : Move where
  source := [5418,10965,21165,27986]
  target := 14
  witness := move [1,3,2,1,3,0,1,2,1] ![8,1,10,4,11,6,13,0,7,2,9,3,12,5,14] (![1,0,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_37 : Move where
  source := [5418,10965,21845,27306]
  target := 14
  witness := move [0,1,2] ![1,3,5,7,9,11,13,0,2,4,6,8,10,12,14] (![1,0,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_38 : Move where
  source := [5418,10965,22937,26214]
  target := 14
  witness := move [3,2,1,3,2,0,1] ![8,3,12,0,7,4,11,2,9,6,13,1,10,5,14] (![1,0,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_39 : Move where
  source := [5418,10965,24161,24990]
  target := 14
  witness := move [3,1,3,0,1,3,2,1,3,0,1,2] ![12,5,10,0,11,6,9,4,7,2,13,3,8,1,14] (![1,0,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_40 : Move where
  source := [6630,9753,16511,32640]
  target := 14
  witness := move [1] ![0,3,4,1,2,5,6,7,8,11,12,9,10,13,14] (![0,1,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_41 : Move where
  source := [6630,9753,18311,30840]
  target := 14
  witness := move [0,1,3,2,1,3,2,0,1] ![9,0,10,1,7,2,8,5,11,6,12,3,13,4,14] (![0,1,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_42 : Move where
  source := [6630,9753,19275,29876]
  target := 14
  witness := move [1,3,1,0,3,2,0,1,3,2,0,1] ![10,4,13,2,7,5,12,1,8,6,11,0,9,3,14] (![0,1,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_43 : Move where
  source := [6630,9753,19635,29516]
  target := 14
  witness := move [0,3,2,1,3,0,1,2,1] ![9,3,13,2,8,6,12,1,7,5,11,0,10,4,14] (![0,1,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_44 : Move where
  source := [6630,9753,21165,27986]
  target := 14
  witness := move [1,3,2,1,0,3,2,0,1,3,2,0,1] ![10,4,13,8,1,11,6,7,2,12,5,0,9,3,14] (![0,1,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_45 : Move where
  source := [6630,9753,21845,27306]
  target := 14
  witness := move [0,3,2,1,3,2,0,1] ![9,3,13,1,7,5,11,2,8,6,12,0,10,4,14] (![0,1,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_46 : Move where
  source := [6630,9753,22937,26214]
  target := 14
  witness := move [1,2] ![0,3,4,7,8,11,12,1,2,5,6,9,10,13,14] (![0,1,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_47 : Move where
  source := [6630,9753,24161,24990]
  target := 14
  witness := move [0,1,3,2,1,3,0,1,2,1] ![9,0,10,5,11,6,12,1,7,2,8,3,13,4,14] (![0,1,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_48 : Move where
  source := [7710,8673,16511,32640]
  target := 14
  witness := move [0,1,3,2,1,3,1,2,0,1] ![5,0,6,1,3,2,4,9,11,10,12,7,13,8,14] (![0,1,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_49 : Move where
  source := [7710,8673,18311,30840]
  target := 14
  witness := move [2,1] ![0,7,8,1,2,9,10,3,4,11,12,5,6,13,14] (![0,1,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_50 : Move where
  source := [7710,8673,19275,29876]
  target := 14
  witness := move [0,3,1,3,0,1,2,1] ![5,7,13,2,4,10,12,1,3,9,11,0,6,8,14] (![0,1,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_51 : Move where
  source := [7710,8673,19635,29516]
  target := 14
  witness := move [2,1,3,1,0,3,2,0,1,3,2,0,1] ![6,8,13,2,3,9,12,1,4,10,11,0,5,7,14] (![0,1,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_52 : Move where
  source := [7710,8673,21165,27986]
  target := 14
  witness := move [2,1,3,2,1,0,3,2,0,1,3,2,0,1] ![6,8,13,4,1,11,10,3,2,12,9,0,5,7,14] (![0,1,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_53 : Move where
  source := [7710,8673,21845,27306]
  target := 14
  witness := move [0,3,1,3,2,0,1] ![5,7,13,1,3,9,11,2,4,10,12,0,6,8,14] (![0,1,3,2] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_54 : Move where
  source := [7710,8673,22937,26214]
  target := 14
  witness := move [1,2,1] ![0,7,8,3,4,11,12,1,2,9,10,5,6,13,14] (![0,1,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_55 : Move where
  source := [7710,8673,24161,24990]
  target := 14
  witness := move [0,1,3,2,1,3,0,1,2,0,1] ![5,0,6,9,11,10,12,1,3,2,4,7,13,8,14] (![0,1,2,3] : Fin 4 → Fin 4) (by decide) (by decide) (by decide)

private def move10_56 : Move where
  source := [16383,16511,32640]
  target := 15
  witness := move [] ![0,1,2,3,4,5,6,7,8,9,10,11,12,13,14] (![0,1,2] : Fin 3 → Fin 3) (by decide) (by decide) (by decide)

private def move10_57 : Move where
  source := [16383,18311,30840]
  target := 15
  witness := move [2] ![0,1,2,7,8,9,10,3,4,5,6,11,12,13,14] (![0,1,2] : Fin 3 → Fin 3) (by decide) (by decide) (by decide)

private def move10_58 : Move where
  source := [16383,19275,29876]
  target := 15
  witness := move [3,1,3,0,1,2] ![4,2,5,7,12,10,13,0,3,1,6,8,11,9,14] (![0,2,1] : Fin 3 → Fin 3) (by decide) (by decide) (by decide)

private def move10_59 : Move where
  source := [16383,19635,29516]
  target := 15
  witness := move [3,2,1,3,0,1,2] ![8,2,9,3,12,6,13,0,7,1,10,4,11,5,14] (![0,2,1] : Fin 3 → Fin 3) (by decide) (by decide) (by decide)

private def move10_60 : Move where
  source := [16383,21165,27986]
  target := 15
  witness := move [1,3,2,1,3,0,1,2] ![8,4,11,1,10,6,13,0,7,3,12,2,9,5,14] (![0,2,1] : Fin 3 → Fin 3) (by decide) (by decide) (by decide)

private def move10_61 : Move where
  source := [16383,21845,27306]
  target := 15
  witness := move [0,1,2] ![1,3,5,7,9,11,13,0,2,4,6,8,10,12,14] (![0,2,1] : Fin 3 → Fin 3) (by decide) (by decide) (by decide)

private def move10_62 : Move where
  source := [16383,22937,26214]
  target := 15
  witness := move [1,2] ![0,3,4,7,8,11,12,1,2,5,6,9,10,13,14] (![0,1,2] : Fin 3 → Fin 3) (by decide) (by decide) (by decide)

private def move10_63 : Move where
  source := [16383,24161,24990]
  target := 15
  witness := move [0,1,3,2,1,3,0,1,2] ![9,5,11,0,10,6,12,1,7,3,13,2,8,4,14] (![0,1,2] : Fin 3 → Fin 3) (by decide) (by decide) (by decide)

private def moves (r : Fin 12) : List Move :=
  match r.val with
  | 0 => []
  | 1 => []
  | 2 => [move2_0,move2_1,move2_2,move2_3,move2_4,move2_5,move2_6,move2_7,move2_8,move2_9,move2_10,move2_11,move2_12,move2_13,move2_14,move2_15,move2_16,move2_17,move2_18,move2_19,move2_20,move2_21,move2_22,move2_23,move2_24]
  | 3 => []
  | 4 => [move4_0,move4_1,move4_2,move4_3,move4_4,move4_5,move4_6,move4_7,move4_8,move4_9,move4_10,move4_11,move4_12,move4_13,move4_14,move4_15]
  | 5 => []
  | 6 => [move6_0,move6_1,move6_2,move6_3,move6_4,move6_5,move6_6,move6_7]
  | 7 => []
  | 8 => [move8_0,move8_1,move8_2,move8_3,move8_4,move8_5,move8_6,move8_7,move8_8,move8_9,move8_10,move8_11,move8_12,move8_13,move8_14,move8_15,move8_16,move8_17,move8_18,move8_19,move8_20,move8_21,move8_22,move8_23,move8_24,move8_25,move8_26,move8_27,move8_28,move8_29,move8_30,move8_31]
  | 9 => [move9_0]
  | 10 => [move10_0,move10_1,move10_2,move10_3,move10_4,move10_5,move10_6,move10_7,move10_8,move10_9,move10_10,move10_11,move10_12,move10_13,move10_14,move10_15,move10_16,move10_17,move10_18,move10_19,move10_20,move10_21,move10_22,move10_23,move10_24,move10_25,move10_26,move10_27,move10_28,move10_29,move10_30,move10_31,move10_32,move10_33,move10_34,move10_35,move10_36,move10_37,move10_38,move10_39,move10_40,move10_41,move10_42,move10_43,move10_44,move10_45,move10_46,move10_47,move10_48,move10_49,move10_50,move10_51,move10_52,move10_53,move10_54,move10_55,move10_56,move10_57,move10_58,move10_59,move10_60,move10_61,move10_62,move10_63]
  | _ => []

private theorem all_sources (r : Fin 12) : (moves r).map Move.source = records r := by fin_cases r <;> rfl

theorem normalize {s : List ℕ} {r : Fin 12} (hs : s ∈ records r) :
    ∃ t : Fin 16, Nonempty (Transport s (canonical t)) := by
  rw [← all_sources] at hs
  obtain ⟨m,_,rfl⟩ := List.mem_map.mp hs
  exact ⟨m.target,⟨m.witness⟩⟩

end Levine.GraphRankOne
