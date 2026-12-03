import Levine.RankSevenData.CoreFits
import Levine.RankSevenGenuineMean

/-! The graph and the chart enter on opposite sides of the local inequality.
Checking the sign loss needs only the few vertex colors of the marked graph.
Checking the resulting cap needs only the 2,048 chart words. -/

namespace Levine.RankSeven.CoreProfile

open Anchor Quotient CutSpace QuotientBridge GraphicMinor RankEight.Fourier GradientMask SpaceCensus SpaceCensus.Packed Finset LowSigned
open scoped BigOperators Classical
open private nil_read from Levine.RankSevenGenuineSpectrum

def digit (width table i : ℕ) := (table >>> (width*i)) % 2^width

def bank {m : ℕ} (table : ℕ) (u : WordCode m) (t : Fin 16) := digit 4 table (16*u.val+t.val)

def Upper {m : ℕ} (p : Fin m ↪ Fin 15) (table : ℕ) (cut : Code→ℕ)
    (primal : List ℕ) (w : Code) (a : Fin 16) :=
  pop15 (cut w &&& simplexMask a.val)≤value primal w + 2*bank table (sample p (cut w)) a

instance {m : ℕ} (p : Fin m ↪ Fin 15) (table : ℕ) (cut : Code→ℕ)
    (primal : List ℕ) (w : Code) (a : Fin 16) : Decidable (Upper p table cut primal w a) := by
  unfold Upper;infer_instance

theorem fit {m : ℕ} (k : Fin 37) (L : Layout) (p : Fin m ↪ Fin 15) (r : Fin m→Fin 15)
    (o : WordCode m) (table : ℕ) (cut : Code→ℕ) (primal : List ℕ)
    (read : ∀ z : Q,cut (encoded z)=pack (Ambient.packed 7 k.val z))
    (colors : WordCode L.count→WordCode m) (cross sign : WordCode L.count→ℕ)
    (states : ∀ y, colors y=localCut L r y ∧ cross y=crossings L p r y ∧ sign y=reference L p r o y)
    (lo : ∀ y a b, bank table (colors y) a≤loss (cross y) (sign y) a b)
    (hi : ∀ w a,Upper p table cut primal w a) :
    Fits k L p r o (fun z=>(value primal (encoded z):ℤ)) := by
  apply fit_of_losses k L p r o _ (bank table)
  · intro y a b
    obtain ⟨s,c,n⟩:=states y
    simpa only [←s,←c,←n] using lo y a b
  · intro z a
    have h:=hi (encoded z) a
    rw [Upper,read] at h
    omega

theorem fit_table {m : ℕ} (k : Fin 37) (L : Layout) (p : Fin m ↪ Fin 15) (r : Fin m→Fin 15)
    (o : WordCode m) (table : ℕ) (cut : Code→ℕ) (primal : List ℕ)
    (read : ∀ z : Q,cut (encoded z)=pack (Ambient.packed 7 k.val z))
    (tags : Code→WordCode m) (hits : Code→Fin 16→ℕ)
    (tags_ok : ∀ w,tags w=sample p (cut w))
    (hits_ok : ∀ w a,hits w a=pop15 (cut w &&& simplexMask a.val))
    (colors : WordCode L.count→WordCode m) (cross sign : WordCode L.count→ℕ)
    (states : ∀ y, colors y=localCut L r y ∧ cross y=crossings L p r y ∧ sign y=reference L p r o y)
    (lo : ∀ y a b,bank table (colors y) a≤loss (cross y) (sign y) a b)
    (hi : ∀ w a,hits w a≤value primal w+2*bank table (tags w) a) :
    Fits k L p r o (fun z=>(value primal (encoded z):ℤ)) := by
  apply fit k L p r o table cut primal read colors cross sign states lo
  intro w a
  simpa only [Upper,←tags_ok,←hits_ok] using hi w a

theorem transformed (p q : List ℕ) (offset : ℕ) (t : Walsh.Tables)
    (output : t=Walsh.transform (GenuineSpectrum.start p))
    (representation : GradientPacked.plus t.1 (Caps.constant 15 offset)=GradientPacked.plus t.2 q)
    (small : offset<2^15) (x : Q) : FrequencyTree.score q offset x=
      coefficient (fun z=>(value p (encoded z):ℤ)) x := by
  have e := congrArg (fun l=>value l (encoded x)) representation
  simp only [GradientPacked.plus_value,Caps.constant_at _ _ _ small] at e
  have base : Walsh.readAt (GenuineSpectrum.start p)=(fun z=>(value p (encoded z):ℤ)) := by
    funext z
    simp only [Walsh.readAt,GenuineSpectrum.start,nil_read,Nat.cast_zero,sub_zero]
  have eq : Walsh.readAt t x=coefficient (fun z=>(value p (encoded z):ℤ)) x := by
    rw [output,Walsh.transform_correct,base]
    simp [Walsh.valid,GenuineSpectrum.start]
  rw [←eq]
  unfold FrequencyTree.score Walsh.readAt
  omega

def Small (p : List ℕ) := ∀ T : Submodule Bit Q,T⊔LinearMap.range (Ambient.formal 7)=⊤ →
  (∑ x:T,(value p (encoded x.val):ℤ))≤6*(Fintype.card T:ℤ)

theorem small_of_tree (p q : List ℕ) (offset : ℕ) (t : FrequencyTree.Tree)
    (law : ∀ x,FrequencyTree.score q offset x=coefficient (fun z=>(value p (encoded z):ℤ)) x)
    (ok : FrequencyTree.check q offset FrequencyTree.startMask 12288 [0] t=true) : Small p := by
  intro T cover
  by_contra! high
  have h:=required T (fun z=>(value p (encoded z):ℤ)) high
  have b:=FrequencyTree.bound cover t ok
  simp only [law] at b
  norm_num at h
  exact (not_lt_of_ge b) h

end Levine.RankSeven.CoreProfile
