import Levine.CyclicLowerFinite

namespace Levine.CyclicLower

/-- An ordinary ordered prefix, including the fallback hat. -/
abbrev Prefix (m : Nat) := Fin (3*m+1) → Bool

private def wordOfBits (a b c : Bool) : Fin 8 :=
  ⟨(if a then 1 else 0) + (if b then 2 else 0) + (if c then 4 else 0), by
    cases a <;> cases b <;> cases c <;> decide⟩

private theorem word_roundtrip :
    ∀ w : Fin 8, wordOfBits (w.val.testBit 0) (w.val.testBit 1) (w.val.testBit 2) = w := by
  decide

private theorem bits_roundtrip (a b c : Bool) :
    (wordOfBits a b c).val.testBit 0 = a ∧
    (wordOfBits a b c).val.testBit 1 = b ∧
    (wordOfBits a b c).val.testBit 2 = c := by
  cases a <;> cases b <;> cases c <;> decide

def encodeStack : (m : Nat) → Stack m → Prefix m
  | 0, x => fun _ => x
  | m+1, (w, tail) =>
    Fin.cases (w.val.testBit 0)
      (Fin.cases (w.val.testBit 1) (Fin.cases (w.val.testBit 2) (encodeStack m tail)))

def decodeStack : (m : Nat) → Prefix m → Stack m
  | 0, f => f 0
  | m+1, f =>
    (wordOfBits (f 0) (f (Fin.succ 0)) (f (Fin.succ (Fin.succ 0))),
      decodeStack m (fun i => f i.succ.succ.succ))

theorem decode_encodeStack (m : Nat) (x : Stack m) :
    decodeStack m (encodeStack m x) = x := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rcases x with ⟨w, tail⟩
    change (wordOfBits (w.val.testBit 0) (w.val.testBit 1) (w.val.testBit 2),
      decodeStack m (encodeStack m tail)) = (w, tail)
    rw [word_roundtrip, ih]

theorem encode_decodeStack (m : Nat) (f : Prefix m) :
    encodeStack m (decodeStack m f) = f := by
  induction m with
  | zero =>
    funext i
    have h : i = 0 := Fin.eq_of_val_eq (Nat.eq_zero_of_le_zero (Nat.le_of_lt_succ i.isLt))
    subst i
    rfl
  | succ m ih =>
    funext i
    refine Fin.cases ?_ (fun j => Fin.cases ?_ (fun k => Fin.cases ?_ ?_ k) j) i
    · exact (bits_roundtrip (f 0) (f (Fin.succ 0)) (f (Fin.succ (Fin.succ 0)))).1
    · exact (bits_roundtrip (f 0) (f (Fin.succ 0)) (f (Fin.succ (Fin.succ 0)))).2.1
    · exact (bits_roundtrip (f 0) (f (Fin.succ 0)) (f (Fin.succ (Fin.succ 0)))).2.2
    · intro l
      exact congrFun (ih fun k => f k.succ.succ.succ) l

def encodeChoice : (m : Nat) → Choice m → Fin (3*m+1)
  | 0, _ => 0
  | m+1, .inl i => ⟨i.val, by have := i.isLt; omega⟩
  | m+1, .inr i => (encodeChoice m i).succ.succ.succ

theorem readHat_encode (m : Nat) (x : Stack m) (i : Choice m) :
    readHat m x i = (if encodeStack m x (encodeChoice m i) then 1 else -1) := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rcases x with ⟨w, tail⟩
    rcases i with i | i
    · have options : ∀ j : Fin 3, j = 0 ∨ j = 1 ∨ j = 2 := by decide
      rcases options i with rfl | rfl | rfl <;> rfl
    · exact ih tail i


/-- A finite rule observes only the other player's ordered bit prefix. -/
abbrev FiniteRule (N : Nat) := (Fin N → Bool) → Fin N

def finiteWin {N : Nat} (a b : FiniteRule N) (x y : Fin N → Bool) : Bool :=
  x (a y) && y (b x)

def cyclicRule (reverse : Bool) (m : Nat) : FiniteRule (3*m+1) :=
  fun x => encodeChoice m (select reverse m (decodeStack m x))

theorem finiteWin_encode (m : Nat) (x y : Stack m) :
    (if finiteWin (cyclicRule true m) (cyclicRule false m)
         (encodeStack m x) (encodeStack m y) then 1 else 0 : Int) = winBit m x y := by
  unfold finiteWin cyclicRule
  simp only [decode_encodeStack]
  unfold winBit
  change _ = if readHat m x (select true m y) = 1 ∧
      readHat m y (select false m x) = 1 then 1 else 0
  rw [readHat_encode, readHat_encode]
  cases encodeStack m x (encodeChoice m (select true m y)) <;>
    cases encodeStack m y (encodeChoice m (select false m x)) <;> decide

private def encodePair (m : Nat) (xy : Stack m × Stack m) : Prefix m × Prefix m :=
  (encodeStack m xy.1, encodeStack m xy.2)

private def decodePair (m : Nat) (xy : Prefix m × Prefix m) : Stack m × Stack m :=
  (decodeStack m xy.1, decodeStack m xy.2)

private theorem decode_encodePair (m : Nat) (xy : Stack m × Stack m) :
    decodePair m (encodePair m xy) = xy := by
  cases xy
  simp [decodePair, encodePair, decode_encodeStack]

def prefixPairs (m : Nat) : List (Prefix m × Prefix m) :=
  (stackPairs m).map (encodePair m)

theorem prefixPairs_length (m : Nat) : (prefixPairs m).length = 4 * 64^m := by
  simp [prefixPairs, stackPairs_length]

theorem mem_prefixPairs (m : Nat) (x y : Prefix m) : (x,y) ∈ prefixPairs m := by
  apply List.mem_map.mpr
  refine ⟨(decodeStack m x, decodeStack m y), mem_stackPairs _ _ _, ?_⟩
  simp [encodePair, encode_decodeStack]

private theorem nodup_map_of_leftInverse {A B : Type} {f : A → B} {g : B → A}
    (h : ∀ x, g (f x) = x) {l : List A} (hn : l.Nodup) : (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.nodup_cons] at hn
    simp only [List.map_cons, List.nodup_cons]
    refine ⟨?_, ih hn.2⟩
    intro hm
    obtain ⟨a', hm', he⟩ := List.mem_map.mp hm
    have hh := congrArg g he
    rw [h, h] at hh
    exact hn.1 (hh ▸ hm')

theorem prefixPairs_nodup (m : Nat) : (prefixPairs m).Nodup :=
  nodup_map_of_leftInverse (decode_encodePair m) (stackPairs_nodup m)

def finiteWinCount {N : Nat} (a b : FiniteRule N)
    (pairs : List ((Fin N → Bool) × (Fin N → Bool))) : Int :=
  (pairs.map fun xy => if finiteWin a b xy.1 xy.2 then (1 : Int) else 0).sum

/-- This is the exact win count on all pairs of ordinary ordered prefixes. -/
theorem cyclicPrefixWinCount (m : Nat) :
    5 * finiteWinCount (cyclicRule true m) (cyclicRule false m) (prefixPairs m) =
      7 * (64 : Int)^m - 2 * (4 : Int)^m := by
  unfold finiteWinCount
  have h : ((prefixPairs m).map fun xy =>
      if finiteWin (cyclicRule true m) (cyclicRule false m) xy.1 xy.2
      then (1 : Int) else 0) =
      (stackPairs m).map (fun xy => winBit m xy.1 xy.2) := by
    simp only [prefixPairs, List.map_map]
    apply List.map_congr_left
    intro xy _
    exact finiteWin_encode m xy.1 xy.2
  rw [h]
  exact winCount_closed m

/-- For each positive q, the ordinary (3q+1)-hat game has a rule pair
    winning with probability strictly greater than 7/20 - 1/(10q).
    The inequality is written with integer counts, without division. -/
theorem cyclicPrefix_arbitraryAccuracy (q : Nat) :
    (7 : Int) * q * (prefixPairs q).length <
      20 * q * finiteWinCount (cyclicRule true q) (cyclicRule false q) (prefixPairs q)
        + 2 * (prefixPairs q).length := by
  have hq : (q : Int) < (16 : Int)^q := by
    have h : (q : Int) < ((16^q : Nat) : Int) :=
      Int.ofNat_lt.mpr (Nat.lt_pow_self (by decide))
    simpa only [Int.natCast_pow] using h
  have hfactor : (64 : Int)^q = (16 : Int)^q * (4 : Int)^q := by
    have h : ((64^q : Nat) : Int) = ((16^q * 4^q : Nat) : Int) :=
      congrArg (fun j : Nat => (j : Int)) (Nat.mul_pow 16 4 q)
    simpa only [Int.natCast_mul, Int.natCast_pow] using h
  have hgap : (q : Int) * (4 : Int)^q < (64 : Int)^q := by
    rw [hfactor]
    exact Int.mul_lt_mul_of_pos_right hq (Int.pow_pos (by decide))
  have hcount :
      7 * (64 : Int)^q =
        5 * finiteWinCount (cyclicRule true q) (cyclicRule false q) (prefixPairs q)
          + 2 * (4 : Int)^q := by
    have h := cyclicPrefixWinCount q
    omega
  rw [prefixPairs_length, Int.natCast_mul, Int.natCast_pow]
  change (7 : Int) * q * (4 * (64 : Int)^q) <
    20 * q * finiteWinCount (cyclicRule true q) (cyclicRule false q) (prefixPairs q)
      + 2 * (4 * (64 : Int)^q)
  calc
    (7 : Int) * q * (4 * (64 : Int)^q) =
      4 * (q * (7 * (64 : Int)^q)) := by ac_rfl
    _ = 4 * (5 * q * finiteWinCount (cyclicRule true q) (cyclicRule false q)
        (prefixPairs q) + 2 * (q * (4 : Int)^q)) := by
      rw [hcount, Int.mul_add]; congr 1 <;> ac_rfl
    _ < 4 * (5 * q * finiteWinCount (cyclicRule true q) (cyclicRule false q)
        (prefixPairs q) + 2 * (64 : Int)^q) := by omega
    _ = _ := by rw [Int.mul_add, show (20 : Int) = 4 * 5 by decide]; ac_rfl

end Levine.CyclicLower
