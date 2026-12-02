import Levine.Quotient.CensusForest

/-! A change of the four formal coordinates acts linearly on eleven quotient
bits. Three packed tables evaluate it by splitting at bits four and eight.
A group atlas supplies the tables and gives a preceding map and one of four
verified generators for every entry after the identity. -/

namespace Levine.SpaceCensus.PackedActions

open Anchor QuotientSymmetry SpaceCensus

structure Map where
  lo : ℕ
  mid : ℕ
  hi : ℕ

def digit (n i : ℕ) : Code := ⟨(n >>> (11*i)) % 2048, Nat.mod_lt _ (by decide)⟩

def Map.apply (m : Map) (w : Code) : Code := wordXor
  (wordXor (digit m.lo (lowNibble w).val) (digit m.mid (middleNibble w).val)) (digit m.hi (highNibble w).val)

def Carries (m : Map) (s : List Generator) : Prop :=
  (∀ j : Fin 16, digit m.lo j.val = symWord s (lowWord j)) ∧
  (∀ j : Fin 16, digit m.mid j.val = symWord s (middleWord j)) ∧
  (∀ j : Fin 8, digit m.hi j.val = symWord s (highWord j))

instance (m : Map) (s : List Generator) : Decidable (Carries m s) := by unfold Carries; infer_instance

theorem realized {m : Map} {s : List Generator} (h : Carries m s) (w : Code) : m.apply w=symWord s w :=
  (FastAction.mk s (fun j => digit m.lo j.val) (fun j => digit m.mid j.val) (fun j => digit m.hi j.val) h.1 h.2.1 h.2.2).apply_eq w

def identity : Map := ⟨701840634422206796651352699853740785570447768946688,11229450150755308746421643197659852569127164303147008,270912766524146988620447744⟩

theorem identity_ok : Carries identity [] := by decide

def generatorMap (g : Generator) : Map := match g.val with
  | 0 => ⟨701840612110577881887391096418099882884997744429056,11229084953751937588178031179398754985489165501661184,270893886281587545821151232⟩
  | 1 => ⟨701817809609496099261126948712422186593072843853824,20213301786386812229619289242131753990897406662705152,241898539935865211518582784⟩
  | 2 => ⟨5287348630562905315479637433945635133322865814800384,6644262014355513744015176897211068862465041194029056,270912766524146988620447744⟩
  | _ => ⟨76466103577264163482155466077139400822032860814993408,11229449793769246110198257542689598126159963910864896,270912748068400115850149888⟩

set_option maxRecDepth 8192 in
theorem generator_ok : ∀ g : Generator, Carries (generatorMap g) [g] := by decide

def link (m p : Map) (g : Generator) : Bool :=
  let a := generatorMap g
  (List.range 16).all (fun j => digit m.lo j == a.apply (digit p.lo j)) &&
  (List.range 16).all (fun j => digit m.mid j == a.apply (digit p.mid j)) &&
  (List.range 8).all (fun j => digit m.hi j == a.apply (digit p.hi j))

private theorem append_word (s t : List Generator) (w : Code) : symWord (s++t) w=symWord t (symWord s w) := by
  induction s generalizing w with
  | nil => rfl
  | cons g s ih => exact ih (symStep g w)

theorem link_ok {m p : Map} {g : Generator} {s : List Generator} (hs : Carries p s) (h : link m p g=true) : Carries m (s++[g]) := by
  obtain ⟨h01,h2⟩ := Bool.and_eq_true_iff.mp h
  obtain ⟨h0,h1⟩ := Bool.and_eq_true_iff.mp h01
  refine ⟨fun j => ?_,fun j => ?_,fun j => ?_⟩
  · have hj := beq_iff_eq.mp (List.all_eq_true.mp h0 j.val (List.mem_range.mpr j.isLt))
    rw [hj,realized (generator_ok g),hs.1 j,append_word]
  · have hj := beq_iff_eq.mp (List.all_eq_true.mp h1 j.val (List.mem_range.mpr j.isLt))
    rw [hj,realized (generator_ok g),hs.2.1 j,append_word]
  · have hj := beq_iff_eq.mp (List.all_eq_true.mp h2 j.val (List.mem_range.mpr j.isLt))
    rw [hj,realized (generator_ok g),hs.2.2 j,append_word]

def parent (edge : ℕ) := edge/4
def turn (edge : ℕ) : Generator := ⟨edge%4,Nat.mod_lt _ (by decide)⟩

def checked (maps : ℕ → Map) (edges : ℕ → ℕ) (i : ℕ) : Bool :=
  if i=0 then true else let e := edges i; decide (parent e < i) && link (maps i) (maps (parent e)) (turn e)

theorem atlas_sound (maps : ℕ → Map) (edges : ℕ → ℕ) (n : ℕ) (h0 : maps 0=identity)
    (h : ∀ i < n, checked maps edges i=true) (i : ℕ) (hi : i < n) : ∃ s, Carries (maps i) s := by
  induction i using Nat.strong_induction_on with
  | h i ih =>
    by_cases hz : i=0
    · subst i; exact ⟨[],h0 ▸ identity_ok⟩
    · obtain ⟨hl,hg⟩ := Bool.and_eq_true_iff.mp (by simpa only [checked,hz,if_false] using h i hi)
      have lt : parent (edges i) < i := of_decide_eq_true hl
      obtain ⟨s,hs⟩ := ih _ lt (lt.trans hi)
      exact ⟨s++[turn (edges i)],link_ok hs hg⟩

end Levine.SpaceCensus.PackedActions
