import Levine.RankSevenData.GlueRules
import Levine.RankSevenData.GlueExtensions
import Levine.RankSevenData.GlueAlternatives

/-! A marked extension specifies old endpoint labels and up to two further
hats. Its signed estimates cover all normalized orientations compatible with
the original marked graph. The added hat labels can coincide in a diagram. -/

namespace Levine.RankSeven.GlueOffers

open Anchor CutSpace Quotient QuotientBridge GraphicMinor RankEight.Fourier SpaceCensus
open LowSigned CoreProfile SpaceCensus.Packed

def back {m : ℕ} : Fin m ⊕ Bool → Option (Fin m) := Sum.elim some (fun _=>none)

def nominal {t c k L loc} (s : GluePhysical.Stencil k t c L loc) : GlueRules.Name c → Fin L.count ⊕ Bool :=
  Sum.elim (fun a=>.inl (GlueRules.oldName s.positions s.root a)) Sum.inr

def Geometry {n t c k L loc} (s : GluePhysical.Stencil k t c L loc) (d : Levine.Catalogue.Diagram n)
    (e : Fin L.count ↪ Fin n) (g : GlueRules.Shape t c) :=
  ∃ fresh : Bool → Fin n,
    let get := Sum.elim (fun a=>e a) fresh
    let left (i : Fin t) := d.first (numbered (s.outside i))
    let right (i : Fin t) := d.second (numbered (s.outside i))
    GlueThreeEdges.Ends (left (GlueRules.firstSlot g)) (right (GlueRules.firstSlot g))
      (get (nominal s (GlueRules.firstName g))) (fresh false) ∧
    GlueThreeEdges.Ends (left (GlueRules.secondSlot g)) (right (GlueRules.secondSlot g))
      (get (nominal s (GlueRules.secondNames g).1)) (get (nominal s (GlueRules.secondNames g).2))

theorem geometry {n t c k L loc} (s : GluePhysical.Stencil k t c L loc)
    (d : Levine.Catalogue.Diagram n) (e : Fin L.count ↪ Fin n) (xs : List ℕ) (g : GlueRules.Shape t c) :
    let hat := s.positions.trans e
    let root := e s.root
    let p (j : Fin t) := d.first (numbered (s.outside j))
    let q (j : Fin t) := d.second (numbered (s.outside j))
    let O := GluePhysical.oldSet hat root
    let single := encode (GlueParity.singles p q O)
    let mask (j : Fin t) := GlueLabels.label hat (p j) ^^^ GlueLabels.label hat (q j)
    (∀ u,u∈xs ↔ ∃ x∈GlueParity.projected p q O, encode x=u) →
    GlueRules.attached xs single (GlueEncoding.applyBits mask) g = true → Geometry s d e g := by
  dsimp only
  intro rep valid
  obtain ⟨fresh,first,second⟩ := GlueRules.realizes (s.positions.trans e) (e s.root)
    (fun j eq=>s.separate j (e.injective eq)) _ _ (fun j=>d.distinct (numbered (s.outside j))) xs rep g valid
  have label (v : GlueRules.Name c) : Sum.elim (fun a=>e a) fresh (nominal s v) =
      GlueRules.name (s.positions.trans e) (e s.root) fresh v := by
    rcases v with (_|a)|b <;> rfl
  exact ⟨fresh,by simpa only [label] using And.intro first second⟩

structure Entry {t c m k L loc} (s : GluePhysical.Stencil k t c L loc)
    (p : Fin m ↪ Fin 15) (r : Fin m → Fin 15) (ref : WordCode m) where
  shape : GlueRules.Shape t c
  accepts : List Code → Bool
  paid : ∀ {n : ℕ} (d : Levine.Catalogue.Diagram n),
    LinearMap.range (projected d.first d.second) = decode (Archive.basis 7 k.val) →
    ∀ (e : Fin L.count ↪ Fin n) (o : Fin 15 → Bool), Cores.Matches L loc d.first d.second e o →
    ∀ shift rev,Switch p (word (o ∘ r)) ref shift rev → Geometry s d e shape →
    ∀ xs : List Code,xs.Nodup → LocalPrice.Exact d k xs → accepts xs = true → ∃ w,VisibleCensus.priceCheck d w

structure Signed {h : ℕ} (k : Fin 37) (X : Layout) (v : Fin h ↪ Fin 15) (w : Fin h → Fin 15) where
  ref : WordCode h
  primal : List ℕ
  q : List ℕ
  offset : ℕ
  fits : Fits k X v w ref (fun z=>(value primal (encoded z):ℤ))
  spectrum : ∀ z, FrequencyTree.score q offset z = coefficient (fun x=>(value primal (encoded x):ℤ)) z

def Signed.accepts {h k X v w} (a : @Signed h k X v w) (xs : List Code) :=
  decide ((xs.map (fun u=>(value a.q u:ℤ)-a.offset)).sum ≤ 12288)

structure Plan {t c m h k L loc} (s : GluePhysical.Stencil k t c L loc) (g : GlueRules.Shape t c)
    (p : Fin m ↪ Fin 15) (r : Fin m → Fin 15) (X : Layout) (v : Fin h ↪ Fin 15) (w : Fin h → Fin 15) where
  slots : Fin h → Fin m ⊕ Bool
  labels : Fin X.count → Fin L.count ⊕ Bool
  old : ∀ i j,slots i = .inl j → v i=p j ∧
    labels (X.hat X.first (w i)) = .inl (L.hat L.first (r j)) ∧
    labels (X.hat X.second (w i)) = .inl (L.hat L.second (r j))
  first : ∀ i, slots i = .inr false → v i=s.outside (GlueRules.firstSlot g) ∧
    labels (X.hat X.first (w i)) = nominal s (GlueRules.firstName g) ∧ labels (X.hat X.second (w i)) = .inr false
  second : ∀ i, slots i = .inr true → v i=s.outside (GlueRules.secondSlot g) ∧
    labels (X.hat X.first (w i)) = nominal s (GlueRules.secondNames g).1 ∧
    labels (X.hat X.second (w i)) = nominal s (GlueRules.secondNames g).2

def offer {t c m h k L loc} (s : GluePhysical.Stencil k t c L loc) (g : GlueRules.Shape t c)
    (p : Fin m ↪ Fin 15) (r : Fin m → Fin 15) (at_ : ∀ i,loc (r i)=numbered (p i)) (ref : WordCode m)
    (X : Layout) (v : Fin h ↪ Fin 15) (w : Fin h → Fin 15) (plan : Plan s g p r X v w)
    (bank : List (Signed k X v w)) (covers : ∀ y : WordCode h,
      (∀ i j,back (plan.slots i) = some j → y.val.testBit i.val = ref.val.testBit j.val) →
      bank.any (fun a=>a.ref==y) = true) : Entry s p r ref where
  shape := g
  accepts xs := bank.all (fun a=>a.accepts xs)
  paid := by
    intro n d image e o placed shift rev switch_ real xs nd exact_ accepted
    obtain ⟨fresh,first,second⟩ := real
    let get := Sum.elim (fun a=>e a) fresh
    let f := get ∘ plan.labels
    have old (i j) (eq : back (plan.slots i) = some j) : v i = p j ∧
        f (X.hat X.first (w i)) = e (L.hat L.first (r j)) ∧ f (X.hat X.second (w i)) = e (L.hat L.second (r j)) := by
      cases slot : plan.slots i with
      | inl u =>
        have ju : u=j := Option.some.inj (by simpa only [slot,back,Sum.elim_inl] using eq)
        obtain ⟨a,b,c⟩ := plan.old i j (ju ▸ slot)
        exact ⟨a,congrArg get b,congrArg get c⟩
      | inr u => simp [slot,back] at eq
    have added (i) (none : back (plan.slots i) = Option.none) :
        GlueThreeEdges.Ends (d.first (numbered (v i))) (d.second (numbered (v i)))
          (f (X.hat X.first (w i))) (f (X.hat X.second (w i))) := by
      cases slot : plan.slots i with
      | inl j => simp [slot,back] at none
      | inr flag =>
        cases flag
        · obtain ⟨a,b,c⟩ := plan.first i slot
          simpa only [a,f,Function.comp_apply,b,c,get,Sum.elim_inr] using first
        · obtain ⟨a,b,c⟩ := plan.second i slot
          simpa only [a,f,Function.comp_apply,b,c,get] using second
    obtain ⟨obs,y,places,orientation,same⟩ := GlueExtensions.extend d L e p r (o ∘ r)
      (GlueExtensions.original d L loc e o placed p r at_) ref shift rev switch_ X f v w
      (back ∘ plan.slots) old added
    obtain ⟨a,member,select⟩ := List.any_eq_true.mp (covers y same)
    have paid := of_decide_eq_true (List.all_eq_true.mp accepted a member)
    exact ⟨_,MappedProfile.by_frequency d k image X f v w obs places a.ref shift rev
      ((beq_iff_eq.mp select).symm ▸ orientation) a.primal a.q a.offset a.fits a.spectrum xs nd exact_ paid⟩

def finish {t c m k L loc s p r ref} (ex : Fin t → ℕ) (old : Fin c → ℕ)
    (bank : List (@Entry t c m k L loc s p r ref)) (xs : List ℕ) (single : ℕ) (b : GlueBoxes.Boundary) :=
  let words := xs.map (fun u=>GlueEncoding.key ex old u (b u))
  bank.any (fun a=>GlueRules.attached xs single b a.shape && a.accepts words)

theorem pays {t c m : ℕ} (k : Fin 37) (L : Layout) (loc : Fin 15 → Point)
    (p : Fin m ↪ Fin 15) (r : Fin m → Fin 15) (ref : WordCode m)
    (stencil : GluePhysical.Stencil k t c L loc)
    (ex : Fin t → ℕ) (E : ∀ j, encode (GlueChart.slot k (stencil.outside j)) = ex j)
    (old : Fin c → ℕ) (A : ∀ j, encode (vector (stencil.paths j).frequency) = old j)
    (first : GlueAlternatives.Card) (bank : List (Entry stencil p r ref)) (B : GlueBoxes.Table)
    (start : LocalPrice.ByFrequency k L loc p r ref first.spectrum first.offset first.amount)
    (base : ∀ u z,value (GlueCost.positivePlanes first.spectrum) (GlueEncoding.key ex old u z) ≤ B u 0 0 z)
    (one : ∀ u a b z,∀ v∈GlueAssignments.choices c false, B u a b (z ^^^ v) ≤ B u (a+1) b z)
    (two : ∀ u a b z,∀ v∈GlueAssignments.choices c true, B u a b (z ^^^ v) ≤ B u a (b+1) z)
    (tested : GlueAlternatives.covers t (fun xs s=>GlueBoxes.check B (GlueCost.limit first.offset first.amount xs.length) xs
      (GlueAssignments.choices c) (finish ex old bank xs s)
      (GlueAssignments.steps (GlueAssignments.capacity xs s) (List.finRange t)) (fun _=>0)) = true) :
    Pays k L loc p r ref := by
  intro n d im e o placed shift rev observed
  obtain ⟨xs,member,few,small,even,rep,walk,nd,exact_⟩ := GlueRoster.enumeration d k im L loc e o placed stencil
  simp only [E,A] at nd exact_
  let masks (j : Fin t) := GlueLabels.label (stencil.positions.trans e) (d.first (numbered (stencil.outside j))) ^^^
    GlueLabels.label (stencil.positions.trans e) (d.second (numbered (stencil.outside j)))
  let words := xs.map (fun u=>GlueEncoding.key ex old u (GlueEncoding.applyBits masks u))
  change words.Nodup at nd
  change LocalPrice.Exact d k words at exact_
  have here := GlueAlternatives.covered tested xs member few _ small even
  rcases GlueSearch.budget_or_terminal d k im xs _ ex old masks walk first.spectrum first.offset first.amount
    B (finish ex old bank xs _) base one two here exact_ with paid|more
  · exact start d im e o placed shift rev observed words nd exact_ paid
  · obtain ⟨a,_,all⟩ := List.any_eq_true.mp more
    obtain ⟨gate,accept⟩ := Bool.and_eq_true_iff.mp all
    exact a.paid d im e o placed shift rev observed (geometry stencil d e xs a.shape rep gate) words nd exact_ accept

end Levine.RankSeven.GlueOffers
