import Levine.AnchorDegrees
import Levine.ProfileData
import Levine.Atlas

/-! The degree invariant rules out a common old anchor for any five-hat
and book graph. Its equalities with the seven-hat record leave exactly
the 131 triples of old normals in the supplement. -/

namespace Levine.CoreGeometry

open CutSpace FiniteGame Anchor Terminal OldProfile

set_option maxHeartbeats 1000000
set_option maxRecDepth 16384

def values : Fin 10 → Slot → ℕ := ![
  ![640,664,448,208,448,1537,640,640,1169,448,208,448,280,640,769],
  ![1169,1169,477,689,604,1169,477,604,1169,569,477,1169,569,937,477],
  ![1169,477,604,604,604,477,477,477,1169,1169,477,1169,604,1169,604],
  ![1169,477,477,594,477,594,594,594,1169,1169,477,1169,594,1169,477],
  ![640,637,166,145,166,1408,640,640,640,166,187,166,187,640,640],
  ![640,343,91,91,91,640,640,640,640,91,91,91,91,640,640],
  ![640,637,166,187,166,640,544,1120,640,145,166,187,166,640,544],
  ![640,637,91,91,166,640,544,832,640,145,91,91,166,640,544],
  ![640,343,187,166,91,640,544,832,640,91,187,166,91,640,544],
  ![640,343,91,91,91,640,544,544,640,91,91,91,91,640,544]]

private theorem values_correct : ∀ (k : Fin 10) (s : Slot),
    AnchorDegrees.number (coreScreen k) s = values k s := by decide +kernel

/-- The nonexceptional index comes first. The two normals are indexed
from zero, with the seven-hat normal before its partner's normal. -/
def possible : List (Fin 10 × Slot × Slot) := [
  (1,8,0),(1,8,1),(1,8,5),(1,8,8),(1,8,11),(2,8,0),(2,8,8),
  (2,8,9),(2,8,11),(2,8,13),(3,8,0),(3,8,8),(3,8,9),(3,8,11),
  (3,8,13),(4,0,0),(4,0,6),(4,0,7),(4,0,8),(4,0,13),(4,0,14),
  (4,6,0),(4,6,6),(4,6,7),(4,6,8),(4,6,13),(4,6,14),(4,7,0),
  (4,7,6),(4,7,7),(4,7,8),(4,7,13),(4,7,14),(4,13,0),(4,13,6),
  (4,13,7),(4,13,8),(4,13,13),(4,13,14),(5,0,0),(5,0,5),(5,0,6),
  (5,0,7),(5,0,8),(5,0,13),(5,0,14),(5,6,0),(5,6,5),(5,6,6),
  (5,6,7),(5,6,8),(5,6,13),(5,6,14),(5,7,0),(5,7,5),(5,7,6),
  (5,7,7),(5,7,8),(5,7,13),(5,7,14),(5,13,0),(5,13,5),(5,13,6),
  (5,13,7),(5,13,8),(5,13,13),(5,13,14),(6,0,0),(6,0,5),(6,0,8),
  (6,0,13),(6,6,0),(6,6,5),(6,6,8),(6,6,13),(6,7,0),(6,7,5),
  (6,7,8),(6,7,13),(6,13,0),(6,13,5),(6,13,8),(6,13,13),(7,0,0),
  (7,0,5),(7,0,8),(7,0,13),(7,6,0),(7,6,5),(7,6,8),(7,6,13),
  (7,7,0),(7,7,5),(7,7,8),(7,7,13),(7,13,0),(7,13,5),(7,13,8),
  (7,13,13),(8,0,0),(8,0,5),(8,0,8),(8,0,13),(8,6,0),(8,6,5),
  (8,6,8),(8,6,13),(8,7,0),(8,7,5),(8,7,8),(8,7,13),(8,13,0),
  (8,13,5),(8,13,8),(8,13,13),(9,0,0),(9,0,5),(9,0,8),(9,0,13),
  (9,6,0),(9,6,5),(9,6,8),(9,6,13),(9,7,0),(9,7,5),(9,7,8),
  (9,7,13),(9,13,0),(9,13,5),(9,13,8),(9,13,13)]

theorem number_of_pairs : possible.length=131 := rfl

theorem possible_distinct : possible.Nodup := by decide

private theorem characterizes : ∀ (k : Fin 10) (s t : Slot), k≠0 →
    (values 0 s=values k t ↔ (k,s,t)∈possible) := by decide +kernel

private theorem disjoint : ∀ (k j : Fin 10), 0<k.val → k.val≤3 → 4≤j.val →
    ∀ s t : Slot, values k s≠values j t := by decide +kernel

theorem same_anchor {n : ℕ} (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n)
    (y z : Observations n) (d c : GraphRelabel.Change) (k j : Fin 10)
    (hk : let i := OrderedChart.head hn g (extend T y)
          let l := OrderedChart.tail hn g (extend T y)
          (coreScreen k).row.Realizes (d.head i l) (d.head l i))
    (hj : let i := OrderedChart.head hn g (extend T z)
          let l := OrderedChart.tail hn g (extend T z)
          (coreScreen j).row.Realizes (c.head i l) (c.head l i)) :
    values k (Triangle.oldSlot d)=values j (Triangle.oldSlot c) := by
  rw [←values_correct,←values_correct]
  exact (AnchorDegrees.actual hn g T y d _ hk).trans (AnchorDegrees.actual hn g T z c _ hj).symm

theorem five_book_disjoint {n : ℕ} (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n)
    (y z : Observations n) (k j : Fin 10) (positive : 0<k.val) (five : k.val≤3) (book : 4≤j.val)
    (hk : OccursOnChart hn g T y (coreScreen k).row)
    (hj : OccursOnChart hn g T z (coreScreen j).row) : False := by
  obtain ⟨d,hd⟩ := hk
  obtain ⟨c,hc⟩ := hj
  exact disjoint k j positive five book _ _ (same_anchor hn g T y z d c k j hd hc)

theorem seven_mixed_placement {n : ℕ} (hn : 0<n) (g : Strategy n) (T : Three →ₗ[Bit] Observations n)
    (y z : Observations n) (d c : GraphRelabel.Change) (k : Fin 10) (nonzero : k≠0)
    (hy : let i := OrderedChart.head hn g (extend T y)
          let l := OrderedChart.tail hn g (extend T y)
          (coreScreen 0).row.Realizes (d.head i l) (d.head l i))
    (hz : let i := OrderedChart.head hn g (extend T z)
          let l := OrderedChart.tail hn g (extend T z)
          (coreScreen k).row.Realizes (c.head i l) (c.head l i)) :
    (k,Triangle.oldSlot d,Triangle.oldSlot c)∈possible :=
  (characterizes k _ _ nonzero).mp (same_anchor hn g T y z d c 0 k hy hz)

end Levine.CoreGeometry
