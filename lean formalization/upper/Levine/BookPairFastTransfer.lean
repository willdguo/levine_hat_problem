import Levine.BookPairTicketBatch

/-! Compare transformed joint tickets as lists of base-2048 digits.
The original price ledger is unchanged. The packed relabelings are checked
against the already proved actions, once per action. -/
namespace Levine.BookPair.PriceSearch.Symmetry.Fast
open SevenProduct Books.EdgeSearch Projected.Cached
open private force_eq from Levine.BookPairProjectedCache
open private unpack decodeCap from Levine.BookPairNumericTicket
open private Tagged.digit_mod from Levine.ResidualTransfers.TaggedWindows
set_option maxHeartbeats 1200000

variable {D : Diagram} {a : Action D} {P : Plan D} {L : PriceLedger}
  {words : PacketTree} {bound g : ℕ}

def hat (g j : ℕ) : ℕ := (g >>> (4*j)) % 16
def slot (g u : ℕ) : ℕ := (g >>> (64+4*u)) % 8
def labels (a : Action D) (g : ℕ) : Bool :=
  (List.range 16).all (fun j => decide (hat g j = name a.hats j)) &&
    (List.finRange 8).all (fun u => decide (slot g u.val = (a.slots u).val))

def relabel (g d : ℕ) : ℕ :=
  256 * slot g ((d >>> 8)%8) + 16 * hat g ((d >>> 4)%16) + hat g (d%16)

def digits (f : ℕ → ℕ) : ℕ → ℕ → List ℕ
  | 0,_ => []
  | k+1,z =>
    if z=1 then [] else
      force (f z) fun d => d :: force (z >>> 11) (digits f k)

def edge (d : ℕ) : PrefixEdge := numericEdge (Tagged.digit d)

private theorem read_digits (k z : ℕ) :
    (digits (fun x => x%2048) k z).map edge = (unpack k z).map numericEdge := by
  induction k generalizing z with
  | zero => rfl
  | succ k ih =>
    by_cases h : z=1
    · simp [digits,unpack,h]
    · simp only [digits,unpack,force_eq,h,if_false,List.map_cons,ih]
      rw [edge, Tagged.digit_mod]
      rfl

private theorem image_digit (valid : labels a g = true) (d : ℕ) :
    edge (relabel g d) = image a a.hats (edge d) := by
  obtain ⟨hl,sl⟩ := Bool.and_eq_true_iff.mp valid
  let u : Fin 8 := Fin.ofNat 8 ((d >>> 8)%8)
  let x := (d >>> 4)%16
  let y := d%16
  have val : u.val = (d >>> 8)%8 := Nat.mod_eq_of_lt (Nat.mod_lt _ (by decide))
  have s := of_decide_eq_true (List.all_eq_true.mp sl u (List.mem_finRange _))
  have h (j : ℕ) (hj : j < 16) := of_decide_eq_true
    (List.all_eq_true.mp hl j (List.mem_range.mpr hj))
  have lx : x < 16 := Nat.mod_lt _ (by decide)
  have ly : y < 16 := Nat.mod_lt _ (by decide)
  have hx : hat g x < 16 := Nat.mod_lt _ (by decide)
  have hy : hat g y < 16 := Nat.mod_lt _ (by decide)
  let r := 256 * (a.slots u).val + 16 * hat g x + hat g y
  have eq : relabel g d = r := by
    unfold relabel
    rw [←val, s]
  rw [eq]
  change ⟨Fin.ofNat 8 ((r >>> 8)%8), (r >>> 4)%16, r%16⟩ =
    (⟨a.slots u,name a.hats x,name a.hats y⟩ : PrefixEdge)
  rw [←h x lx, ←h y ly]
  have su : (a.slots u).val < 8 := (a.slots u).isLt
  congr 1
  · apply Fin.ext
    simp only [Fin.ofNat, Nat.shiftRight_eq_div_pow, r]
    omega
  · simp only [Nat.shiftRight_eq_div_pow,r]
    omega
  · unfold r
    omega

private theorem images (valid : labels a g = true) (k z : ℕ) :
    (digits (relabel g) k z).map edge =
      ((unpack k z).map numericEdge).map (image a a.hats) := by
  induction k generalizing z with
  | zero => rfl
  | succ k ih =>
    by_cases h : z=1
    · simp [digits,unpack,h]
    · simp only [digits,unpack,force_eq,h,if_false,List.map_cons,ih,image_digit valid]
      rfl

private theorem rename_max (s : Equiv.Perm (Fin D.count)) (j m : ℕ) (under : D.count ≤ m) :
    max (name s j + 1) m = max (j + 1) m := by
  by_cases h : j < D.count
  · have hj : name s j < D.count := name_lt s le_rfl h
    omega
  · simp [name,h]

private theorem widths {ts us : List PrefixEdge} (perm : (ts.map (image a a.hats)).Perm us) :
    width D ts = width D us := by
  have reordered {xs ys : List PrefixEdge} (p : xs.Perm ys) : width D xs = width D ys := by
    induction p with
    | nil => rfl
    | cons _ _ ih => simp only [width,ih]
    | swap => simp only [width,max_left_comm]
    | trans _ _ ih gh => exact ih.trans gh
  refine Eq.trans ?_ (reordered perm)
  clear perm
  induction ts with
  | nil => rfl
  | cons t ts ih =>
    simp only [width,List.map_cons,image,←ih,max_assoc]
    rw [rename_max a.hats t.tail _ (core_le D ts),
        rename_max a.hats t.head _ ((core_le D ts).trans (le_max_right _ _))]

def matchCells (g x y : ℕ) : Bool :=
  decide (x % 16777216 = y % 16777216 ∧ (x >>> 24)%256 = (y >>> 24)%256) &&
    (digits (relabel g) 8 (x >>> 35)).isPerm (digits (fun z => z%2048) 8 (y >>> 35))

private theorem agree {j k : ℕ} (old : labels a g = true)
    (hj : ¬j < 8*L.singleWidth) (hk : ¬k < 8*L.singleWidth)
    (accepted : matchCells g (L.numericCell j) (L.numericCell k) = true) :
    Plan.agrees a (L.numericTicket j) (L.numericTicket k) = true := by
  obtain ⟨both,same⟩ := Bool.and_eq_true_iff.mp accepted
  obtain ⟨ceiling,price⟩ := of_decide_eq_true both
  have perm := (List.isPerm_iff.mp same).map edge
  rw [images old,read_digits] at perm
  simp only [Plan.agrees,PriceLedger.numericTicket,if_neg hj,if_neg hk,decodeCap,decide_eq_true_eq]
  exact ⟨price, by rw [ceiling], widths perm, perm⟩

def word (words : PacketTree) (i : ℕ) : ℕ :=
  (words.get (i/32) >>> (96*(i%32))) % (1 <<< 96)

def valid (P : Plan D) (words : PacketTree) (bound : ℕ) : Bool :=
  (List.range bound).all fun i =>
    match P.actions[i]? with
    | none => false
    | some a => force (word words i) (labels a.val)

def inspect (P : Plan D) (words : PacketTree) (bound : ℕ) (base : ℤ)
    (L : PriceLedger) (j : ℕ) : Bool :=
  if j < 8*L.singleWidth then P.inspect base L j else
  force (P.route j) fun r =>
    if r = 0 then Plan.direct D base L j else
      force ((r-1) >>> 8) fun k =>
      force ((r-1) % 256) fun i =>
        decide (k < L.ticketCount ∧ P.route k = 0 ∧ ¬k < 8*L.singleWidth ∧ i < bound) &&
          force (word words i) fun g =>
          force (L.numericCell j) fun x =>
          force (L.numericCell k) fun y => matchCells g x y

theorem inspect_ok (dict : valid P words bound = true) {base : ℤ} {j : ℕ}
    (ok : inspect P words bound base L j = true) : P.inspect base L j = true := by
  by_cases small : j < 8*L.singleWidth
  · simpa only [inspect,if_pos small] using ok
  by_cases z : P.route j = 0
  · simpa only [inspect,Plan.inspect,force_eq,if_neg small,if_pos z] using ok
  simp only [inspect,force_eq,if_neg small,if_neg z,Bool.and_eq_true,decide_eq_true_iff] at ok
  obtain ⟨⟨lt,zero,large,range⟩,accepted⟩ := ok
  simp only [Plan.inspect,force_eq,if_neg z]
  refine Bool.and_eq_true_iff.mpr ⟨decide_eq_true ⟨lt,zero⟩,?_⟩
  have good := List.all_eq_true.mp dict _ (List.mem_range.mpr range)
  split at good
  · contradiction
  · rename_i a eq
    rw [eq]
    exact agree (by simpa only [force_eq] using good) small large accepted

def page (P : Plan D) (words : PacketTree) (bound : ℕ) (base : ℤ)
    (L : PriceLedger) (lo length : ℕ) : Bool :=
  (List.range length).all fun j => force (lo + j) (inspect P words bound base L)

theorem add {base : ℤ} {lo mid : ℕ} (dict : valid P words bound = true)
    (length : ℕ) (a : P.Approved base L lo mid)
    (b : page P words bound base L mid length = true) : P.Approved base L lo (mid + length) := by
  apply Plan.add length a
  apply List.all_eq_true.mpr
  intro j hj
  rw [force_eq]
  exact inspect_ok dict (by simpa only [force_eq] using List.all_eq_true.mp b j hj)

end Levine.BookPair.PriceSearch.Symmetry.Fast
