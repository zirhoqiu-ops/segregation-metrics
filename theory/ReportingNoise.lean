import Gini

/-! Exact finite-mass proofs for dissimilarity and Gini under erasure and
subsequent pooling. The group masses have a common integer denominator. -/

namespace ReportingNoise

open Dissimilarity GraphGini

def giniGap (s : List Cell) : Nat := gapSum (pairs s s)

def pool (s : List Cell) : Cell := (total Prod.fst s, total Prod.snd s)

def scale (k : Nat) (s : List Cell) : List Cell :=
  s.map fun c => (k * c.1, k * c.2)

def erase (keep drop denominator : Nat) (s : List Cell) : List Cell :=
  scale keep s ++ [(drop * denominator, drop * denominator)]

private theorem gap_append (s t : List Cell) :
    gapSum (s ++ t) = gapSum s + gapSum t :=
  total_append _ s t

private theorem pairs_append_left (s t u : List Cell) :
    pairs (s ++ t) u = pairs s u ++ pairs t u := by
  simp [pairs, List.flatMap_append]

private theorem pair_gap_append_right (s t u : List Cell) :
    gapSum (pairs s (t ++ u)) = gapSum (pairs s t) + gapSum (pairs s u) := by
  induction s with
  | nil => simp [pairs, gapSum, total]
  | cons a s ih =>
    simp only [pairs, List.flatMap_cons] at *
    simp only [List.map_append, gap_append] at *
    omega

theorem dissimilarity_pooling (blocks : List (List Cell)) :
    gapSum (blocks.map pool) ≤ gapSum blocks.flatten := by
  induction blocks with
  | nil => exact Nat.le_refl _
  | cons block rest ih =>
    change gap (total Prod.fst block) (total Prod.snd block) +
      gapSum (rest.map pool) ≤ gapSum (block ++ rest.flatten)
    rw [gap_append]
    exact Nat.add_le_add (gap_of_totals block) ih

private theorem pair_block (s t : List Cell) :
    gap ((pool s).1 * (pool t).2) ((pool s).2 * (pool t).1) ≤
      gapSum (pairs s t) := by
  have h := gap_of_totals (pairs s t)
  obtain ⟨hx, hy⟩ := pair_totals s t
  simpa [pool, hx, hy] using h

private theorem pair_block_row (s : List Cell) (blocks : List (List Cell)) :
    gapSum (pairs [pool s] (blocks.map pool)) ≤ gapSum (pairs s blocks.flatten) := by
  induction blocks with
  | nil => simp [pairs, gapSum, total]
  | cons t rest ih =>
    have h := pair_block s t
    change gap ((pool s).1 * (pool t).2) ((pool s).2 * (pool t).1) +
      gapSum (pairs [pool s] (rest.map pool)) ≤ gapSum (pairs s (t ++ rest.flatten))
        at *
    rw [pair_gap_append_right]
    exact Nat.add_le_add h ih

theorem pair_pooling (left right : List (List Cell)) :
    gapSum (pairs (left.map pool) (right.map pool)) ≤
      gapSum (pairs left.flatten right.flatten) := by
  induction left with
  | nil => exact Nat.le_refl _
  | cons s rest ih =>
    change gapSum (pairs ([pool s] ++ rest.map pool) (right.map pool)) ≤
      gapSum (pairs (s ++ rest.flatten) right.flatten)
    simp only [pairs_append_left, gap_append]
    exact Nat.add_le_add (pair_block_row s right) ih

private theorem scale_total (k : Nat) (f : Cell → Nat)
    (linear : ∀ c : Cell, f (k * c.1, k * c.2) = k * f c) (s : List Cell) :
    total f (scale k s) = k * total f s := by
  induction s with
  | nil => simp [scale, total]
  | cons a s ih =>
    change f (k * a.1, k * a.2) + total f (scale k s) =
      k * (f a + total f s)
    rw [linear, ih, Nat.mul_add]

private theorem gap_scale (k a b : Nat) :
    gap (k * a) (k * b) = k * gap a b := by
  simp [gap, Nat.mul_add, Nat.mul_sub]

private theorem gap_sum_scale (k : Nat) (s : List Cell) :
    gapSum (scale k s) = k * gapSum s :=
  scale_total k _ (fun c => gap_scale k c.1 c.2) s

private theorem pairs_scale (k l : Nat) (s t : List Cell) :
    pairs (scale k s) (scale l t) = scale (k * l) (pairs s t) := by
  induction s with
  | nil => rfl
  | cons a s ih =>
    simp only [pairs, scale, List.map_cons, List.flatMap_cons, List.map_append] at *
    rw [ih]
    simp only [List.map_map, Function.comp_def]
    simp only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]

private theorem erased_row (e : Nat) (s : List Cell) :
    gapSum (pairs [(e,e)] s) = e * gapSum s := by
  induction s with
  | nil => simp [pairs, gapSum, total]
  | cons a s ih =>
    change gap (e * a.2) (e * a.1) + gapSum (pairs [(e,e)] s) =
      e * (gap a.1 a.2 + gapSum s)
    rw [gap_scale, ih, Nat.mul_add]
    simp [gap, Nat.add_comm]

private theorem erased_column (e : Nat) (s : List Cell) :
    gapSum (pairs s [(e,e)]) = e * gapSum s := by
  induction s with
  | nil => simp [pairs, gapSum, total]
  | cons a s ih =>
    change gap (a.1 * e) (a.2 * e) + gapSum (pairs s [(e,e)]) =
      e * (gap a.1 a.2 + gapSum s)
    rw [Nat.mul_comm a.1 e, Nat.mul_comm a.2 e, gap_scale, ih, Nat.mul_add]

theorem erased_masses (k r m : Nat) (s : List Cell)
    (hx : total Prod.fst s = m) (hy : total Prod.snd s = m) :
    total Prod.fst (erase k r m s) = (k+r)*m ∧
    total Prod.snd (erase k r m s) = (k+r)*m := by
  simp only [erase, total_append, scale_total k Prod.fst (fun _ => rfl) s,
    scale_total k Prod.snd (fun _ => rfl) s, hx, hy, Nat.add_mul]
  simp [total]

theorem erasure_exact (k r m : Nat) (s : List Cell) :
    gapSum (erase k r m s) = k * gapSum s ∧
    giniGap (erase k r m s) =
      (k*k) * giniGap s + 2 * (r*m) * (k * gapSum s) := by
  have hz : gapSum [(r*m,r*m)] = 0 := by simp [gapSum, total, gap]
  have hzz : gapSum (pairs [(r*m,r*m)] [(r*m,r*m)]) = 0 := by
    simp [pairs, gapSum, total, gap]
  constructor
  · simp [erase, gap_append, gap_sum_scale, hz]
  · simp only [giniGap, erase, pairs_append_left, gap_append, pair_gap_append_right]
    rw [erased_column, erased_row, hzz, pairs_scale, gap_sum_scale, gap_sum_scale]
    simp only [Nat.add_zero, Nat.mul_assoc]
    omega

theorem erasure_then_pool (k r m : Nat) (s : List Cell) (blocks : List (List Cell))
    (h : blocks.flatten = erase k r m s) :
    gapSum (blocks.map pool) ≤ k * gapSum s ∧
    giniGap (blocks.map pool) ≤ (k*k) * giniGap s + 2*(r*m)*(k*gapSum s) := by
  obtain ⟨hd, hg⟩ := erasure_exact k r m s
  have h₁ := dissimilarity_pooling blocks
  have h₂ := pair_pooling blocks blocks
  rw [h, hd] at h₁
  change giniGap (blocks.map pool) ≤ giniGap blocks.flatten at h₂
  rw [h, hg] at h₂
  exact ⟨h₁,h₂⟩

/-- With common denominator m, each bound is in units of 1/(2*((k+r)*m)^2).
The upper bound is written without subtraction. -/
theorem erasure_envelope (k r m : Nat) (s : List Cell)
    (hx : total Prod.fst s = m) (hy : total Prod.snd s = m) :
    (k*k) * (gapSum s*m) + 2*(r*m)*(k*gapSum s) ≤ giniGap (erase k r m s) ∧
    giniGap (erase k r m s) + (k*k) * (2*(overlap s * overlap s)) ≤
      (k*k) * (2*(m*m)) + 2*(r*m)*(k*gapSum s) := by
  have hl := Nat.mul_le_mul_left (k*k) (lower_bound s s m hx hy)
  have hu := Nat.mul_le_mul_left (k*k) (upper_bound s m hx hy)
  rw [(erasure_exact k r m s).2]
  unfold giniGap
  rw [Nat.mul_add] at hu
  omega

def mixed (a b : Nat) : List Cell := [(a+b,a),(a,a+b)]
def separated (a b : Nat) : List Cell := [(a,a),(b,0),(0,b)]

theorem mixed_scores (a b : Nat) :
    total Prod.fst (mixed a b) = a+a+b ∧
    total Prod.snd (mixed a b) = a+a+b ∧
    gapSum (mixed a b) = 2*b ∧
    giniGap (mixed a b) = 2*b*(a+a+b) := by
  simp only [mixed, giniGap, pairs, gapSum, total, List.flatMap_cons,
    List.flatMap_nil, List.map_cons, List.map_nil, List.nil_append, List.cons_append,
    List.sum_cons, List.sum_nil, gap, Nat.add_mul, Nat.mul_add, Nat.mul_comm b a,
    Nat.mul_assoc, Nat.sub_self, Nat.add_zero, Nat.zero_add]
  omega

theorem separated_scores (a b : Nat) :
    total Prod.fst (separated a b) = a+b ∧
    total Prod.snd (separated a b) = a+b ∧
    gapSum (separated a b) = 2*b ∧
    giniGap (separated a b) = 2*b*(a+a+b) := by
  simp only [separated, giniGap, pairs, gapSum, total, List.flatMap_cons,
    List.flatMap_nil, List.map_cons, List.map_nil, List.nil_append, List.cons_append,
    List.sum_cons, List.sum_nil, gap, Nat.add_mul, Nat.mul_add, Nat.mul_comm b a,
    Nat.mul_assoc, Nat.sub_self, Nat.add_zero, Nat.zero_add, Nat.mul_zero,
    Nat.zero_mul, Nat.sub_zero, Nat.zero_sub]
  simp only [true_and]; omega

/-- Both endpoints at d=b/(a+b); the mixed data use twice the denominator. -/
theorem erasure_sharp (a b k r : Nat) :
    giniGap (erase k r (2*(a+b)) (mixed a (2*b))) =
      (k*k) * (2*(2*b)*(2*(a+b))) + 2*(r*(2*(a+b)))*(k*(2*(2*b))) ∧
    giniGap (erase k r (a+b) (separated a b)) =
      (k*k) * (2*b*(a+a+b)) + 2*(r*(a+b))*(k*(2*b)) := by
  obtain ⟨_, _, hd₁, hg₁⟩ := mixed_scores a (2*b)
  obtain ⟨_, _, hd₂, hg₂⟩ := separated_scores a b
  rw [(erasure_exact _ _ _ _).2, (erasure_exact _ _ _ _).2, hd₁, hg₁, hd₂, hg₂]
  have h : a+a+2*b = 2*(a+b) := by omega
  rw [h]
  exact ⟨rfl,rfl⟩

/-- Gini scores are compared by cross-multiplying their squared denominators.
Every nontrivial rational retention rate admits a strict ordering reversal. -/
theorem ranking_reversal (k r : Nat) (hk : 0 < k) (hr : 0 < r) :
    let a := k+3*r
    let b := 2*(3*k+5*r)
    let m := a+a+b
    let first := separated 1 1
    let second := mixed a b
    giniGap second * (2*2) < giniGap first * (m*m) ∧
    giniGap (erase k r 2 first) * (m*m) <
      giniGap (erase k r m second) * (2*2) := by
  dsimp only
  obtain ⟨_, _, hD₁, hG₁⟩ := separated_scores 1 1
  obtain ⟨_, _, hD₂, hG₂⟩ := mixed_scores (k+3*r) (2*(3*k+5*r))
  rw [(erasure_exact _ _ _ _).2, (erasure_exact _ _ _ _).2, hD₁, hG₁, hD₂, hG₂]
  let m := k + 3*r + (k + 3*r) + 2*(3*k+5*r)
  let b := 2*(3*k+5*r)
  change (2*b*m) * 4 < 6 * (m*m) ∧
    (k*k*6 + 2*(r*2)*(k*2)) * (m*m) <
      (k*k*(2*b*m) + 2*(r*m)*(k*(2*b))) * 4
  have hm : m = 8*(k+2*r) := by dsimp [m]; omega
  have hb : 4*b < 3*m := by dsimp [b]; rw [hm]; omega
  have hmp : 0 < m := by rw [hm]; omega
  constructor
  · have h := Nat.mul_lt_mul_of_pos_left hb (show 0 < 2*m by omega)
    calc
      (2*b*m)*4 = (2*m)*(4*b) := by ac_rfl
      _ < (2*m)*(3*m) := h
      _ = 6*(m*m) := by
        change (2*m)*(3*m) = (2*3)*(m*m)
        ac_rfl
  · have h : (3*k+4*r) * 2 < b := by dsimp [b]; omega
    have left : (k*k*6 + 2*(r*2)*(k*2)) * (m*m) =
        (8*k*m*(k+2*r))*((3*k+4*r)*2) := by
      calc
        _ = (2*k*(3*k+4*r)) * (m*m) := by
          simp only [Nat.mul_add, Nat.add_mul]
          congr 1 <;> ac_rfl
        _ = (k*m)*((3*k+4*r)*2)*m := by ac_rfl
        _ = (k*m)*((3*k+4*r)*2)*(8*(k+2*r)) := by
          rw [← hm]
        _ = _ := by ac_rfl
    have right : (k*k*(2*b*m) + 2*(r*m)*(k*(2*b))) * 4 =
        (8*k*m*(k+2*r))*b := by
      simp only [Nat.mul_add, Nat.add_mul]
      congr 1 <;> ac_rfl
    rw [left,right]
    exact Nat.mul_lt_mul_of_pos_left h (by
      exact Nat.mul_pos (Nat.mul_pos (Nat.mul_pos (by decide) hk) hmp) (by omega))

#print axioms erasure_exact
#print axioms erasure_then_pool
#print axioms erasure_envelope
#print axioms erasure_sharp
#print axioms ranking_reversal


abbrev WeightedCell := Cell × List Nat

def split (c : Cell) (weights : List Nat) : List Cell :=
  weights.map fun k => (k*c.1, k*c.2)

def refine (entries : List WeightedCell) : List Cell :=
  entries.flatMap fun entry => split entry.1 entry.2

private theorem split_gap (c : Cell) (weights : List Nat) :
    gapSum (split c weights) = weights.sum * gap c.1 c.2 := by
  induction weights with
  | nil => simp [gapSum, total, split]
  | cons k weights ih =>
    change gap (k*c.1) (k*c.2) + gapSum (split c weights) =
      (k+weights.sum) * gap c.1 c.2
    rw [gap_scale, ih, Nat.add_mul]

private theorem split_pair_left (c : Cell) (weights : List Nat) (t : List Cell) :
    gapSum (pairs (split c weights) t) = weights.sum * gapSum (pairs [c] t) := by
  induction weights with
  | nil => simp [split, pairs, gapSum, total]
  | cons k weights ih =>
    change gapSum (pairs (scale k [c] ++ split c weights) t) = _
    simp only [pairs_append_left, gap_append, List.sum_cons]
    have hp : gapSum (pairs (scale k [c]) t) = k * gapSum (pairs [c] t) := by
      have ht : scale 1 t = t := by simp [scale]
      rw [← ht, pairs_scale, Nat.mul_one, gap_sum_scale, ht]
    rw [hp, ih, Nat.add_mul]

private theorem split_pair_right (s : List Cell) (c : Cell) (weights : List Nat) :
    gapSum (pairs s (split c weights)) = weights.sum * gapSum (pairs s [c]) := by
  induction weights with
  | nil =>
    have h := pair_gap_append_right s [] []
    simp only [List.nil_append] at h
    simp only [split, List.map_nil, List.sum_nil, Nat.zero_mul]
    omega
  | cons k weights ih =>
    change gapSum (pairs s (scale k [c] ++ split c weights)) = _
    rw [pair_gap_append_right, ih]
    have hp : gapSum (pairs s (scale k [c])) = k * gapSum (pairs s [c]) := by
      have hs : scale 1 s = s := by simp [scale]
      rw [← hs, pairs_scale, Nat.one_mul, gap_sum_scale, hs]
    rw [hp, List.sum_cons, Nat.add_mul]

theorem refine_gap (n : Nat) (entries : List WeightedCell)
    (h : ∀ entry ∈ entries, entry.2.sum = n) :
    gapSum (refine entries) = n * gapSum (entries.map Prod.fst) := by
  induction entries with
  | nil => simp [refine, gapSum, total]
  | cons a entries ih =>
    change gapSum (split a.1 a.2 ++ refine entries) = _
    rw [gap_append, split_gap, h a (by simp)]
    rw [ih (fun e he => h e (by simp [he]))]
    change n * gap a.1.1 a.1.2 + n * gapSum (entries.map Prod.fst) =
      n * (gap a.1.1 a.1.2 + gapSum (entries.map Prod.fst))
    rw [Nat.mul_add]

private theorem refine_pairs_left (n : Nat) (entries : List WeightedCell) (t : List Cell)
    (h : ∀ entry ∈ entries, entry.2.sum = n) :
    gapSum (pairs (refine entries) t) = n * gapSum (pairs (entries.map Prod.fst) t) := by
  induction entries with
  | nil => simp [refine, pairs, gapSum, total]
  | cons a entries ih =>
    change gapSum (pairs (split a.1 a.2 ++ refine entries) t) =
      n * gapSum (pairs ([a.1] ++ entries.map Prod.fst) t)
    simp only [pairs_append_left, gap_append, split_pair_left]
    rw [h a (by simp), ih (fun e he => h e (by simp [he])), Nat.mul_add]

private theorem refine_pairs_right (n : Nat) (s : List Cell) (entries : List WeightedCell)
    (h : ∀ entry ∈ entries, entry.2.sum = n) :
    gapSum (pairs s (refine entries)) = n * gapSum (pairs s (entries.map Prod.fst)) := by
  induction entries with
  | nil =>
    simp only [refine, List.flatMap_nil, List.map_nil]
    have hh := pair_gap_append_right s [] []
    simp only [List.nil_append] at hh
    have hz : gapSum (pairs s []) = 0 := by omega
    simp [hz]
  | cons a entries ih =>
    change gapSum (pairs s (split a.1 a.2 ++ refine entries)) =
      n * gapSum (pairs s ([a.1] ++ entries.map Prod.fst))
    simp only [pair_gap_append_right, split_pair_right]
    rw [h a (by simp), ih (fun e he => h e (by simp [he])), Nat.mul_add]

private theorem total_perm (f : Cell → Nat) {s t : List Cell} (h : s.Perm t) :
    total f s = total f t := by
  induction h with
  | nil => rfl
  | cons a _ ih => simp [total] at *; omega
  | swap a b t => simp [total]; omega
  | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂

private theorem pairs_perm_left {s t : List Cell} (h : s.Perm t) (u : List Cell) :
    (pairs s u).Perm (pairs t u) := by
  unfold pairs
  induction h with
  | nil => exact List.Perm.nil
  | cons a _ ih => simpa only [List.flatMap_cons] using ih.append_left _
  | swap a b l =>
    simp only [List.flatMap_cons, ← List.append_assoc]
    exact (List.perm_append_comm).append_right _
  | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂

private theorem pairs_perm_right (s : List Cell) {t u : List Cell} (h : t.Perm u) :
    (pairs s t).Perm (pairs s u) := by
  induction s with
  | nil => exact List.Perm.nil
  | cons a s ih =>
    unfold pairs at *
    simp only [List.flatMap_cons]
    exact (h.map _).append ih

/-- A rational channel first splits each input by nonnegative integer weights
with common sum n, then groups the pieces by their output label. This includes
arbitrary randomized postprocessing of the erasure channel. -/
theorem erasure_then_randomized_reporting (k r m n : Nat) (s : List Cell)
    (entries : List WeightedCell) (blocks : List (List Cell))
    (hInput : entries.map Prod.fst = erase k r m s)
    (hWeights : ∀ entry ∈ entries, entry.2.sum = n)
    (hOutput : blocks.flatten.Perm (refine entries)) :
    gapSum (blocks.map pool) ≤ n * (k * gapSum s) ∧
    giniGap (blocks.map pool) ≤
      (n*n) * ((k*k) * giniGap s + 2*(r*m)*(k*gapSum s)) := by
  obtain ⟨hd, hg⟩ := erasure_exact k r m s
  have hdPool := dissimilarity_pooling blocks
  unfold gapSum at hdPool
  rw [total_perm _ hOutput] at hdPool
  change gapSum (blocks.map pool) ≤ gapSum (refine entries) at hdPool
  rw [refine_gap n entries hWeights, hInput, hd] at hdPool
  have hgPool := pair_pooling blocks blocks
  have hPairs := (pairs_perm_left hOutput blocks.flatten).trans
    (pairs_perm_right (refine entries) hOutput)
  unfold gapSum at hgPool
  rw [total_perm _ hPairs] at hgPool
  change giniGap (blocks.map pool) ≤ gapSum (pairs (refine entries) (refine entries)) at hgPool
  rw [refine_pairs_left n entries _ hWeights, refine_pairs_right n _ entries hWeights,
    hInput, ← Nat.mul_assoc] at hgPool
  change giniGap (blocks.map pool) ≤ (n*n) * giniGap (erase k r m s) at hgPool
  rw [hg] at hgPool
  exact ⟨hdPool, hgPool⟩

/-- Pointwise integer identity for factoring a channel row through erasure:
v is the original weight and c is the common part of that column. -/
theorem common_component_factor (keep drop v c : Nat) (h : c ≤ v) :
    keep * (drop * (v-c)) + drop * (keep*c) = (keep*drop)*v := by
  calc
    _ = (keep*drop)*(v-c) + (keep*drop)*c := by
      congr 1 <;> ac_rfl
    _ = (keep*drop)*v := by rw [← Nat.mul_add, Nat.sub_add_cancel h]

/-- The sharp distribution-free upper envelope after a factored reporting
channel, in integer units with the additional splitting denominator n. -/
theorem common_reporting_upper (k r m n : Nat) (s : List Cell)
    (entries : List WeightedCell) (blocks : List (List Cell))
    (hx : total Prod.fst s = m) (hy : total Prod.snd s = m)
    (hInput : entries.map Prod.fst = erase k r m s)
    (hWeights : ∀ entry ∈ entries, entry.2.sum = n)
    (hOutput : blocks.flatten.Perm (refine entries)) :
    gapSum (blocks.map pool) ≤ n * (k * gapSum s) ∧
    giniGap (blocks.map pool) + (n*n)*((k*k)*(2*(overlap s*overlap s))) ≤
      (n*n)*((k*k)*(2*(m*m)) + 2*(r*m)*(k*gapSum s)) := by
  obtain ⟨hd, hg⟩ :=
    erasure_then_randomized_reporting k r m n s entries blocks hInput hWeights hOutput
  have hu := Nat.mul_le_mul_left (k*k) (upper_bound s m hx hy)
  unfold giniGap at hg ⊢
  rw [Nat.mul_add] at hu
  refine ⟨hd, Nat.le_trans (Nat.add_le_add_right hg _) ?_⟩
  rw [← Nat.mul_add]
  exact Nat.mul_le_mul_left _ (by omega)

#print axioms erasure_then_randomized_reporting
#print axioms common_component_factor
#print axioms common_reporting_upper

end ReportingNoise
