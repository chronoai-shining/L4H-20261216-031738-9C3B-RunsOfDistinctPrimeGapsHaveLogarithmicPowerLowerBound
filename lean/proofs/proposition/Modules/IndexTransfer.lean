import CountingReduction

open Filter

theorem erdos852_of_eventual_counts (c : ℝ) (hc : 0 < c)
    (bounds :
      ∀ᶠ m : ℕ in atTop, ∃ h y longBound badBound : ℕ,
        h ≤ m ∧ 0 < h ∧ (Real.log ((m : ℝ)+1))^c < (h : ℝ) ∧
          h * (Nat.nth Nat.Prime m - Nat.nth Nat.Prime 0) < (longBound+1)*(y+1) ∧
          (erdos852PatternStarts (Nat.nth Nat.Prime) y
            (Finset.range (Nat.nth Nat.Prime m+1))).card ≤ badBound ∧
          longBound + badBound < m-h+1) :
    wishpool_target_prop := by
  refine ⟨c,hc,?_⟩
  obtain ⟨m₀,hm₀⟩ := Filter.eventually_atTop.mp bounds
  filter_upwards [eventually_ge_atTop ((max m₀ 1 : ℕ) : ℝ)] with x hx
  let m := ⌊x⌋₊
  have hxpos : 0 < x := by
    have : (1 : ℝ) ≤ (max m₀ 1 : ℕ) := by exact_mod_cast Nat.le_max_right m₀ 1
    linarith
  have hm : m₀ ≤ m := by
    apply (Nat.le_floor_iff hxpos.le).mpr
    exact (by exact_mod_cast Nat.le_max_left m₀ 1 : (m₀ : ℝ) ≤ (max m₀ 1 : ℕ)).trans hx
  obtain ⟨h,y,L,B,hl,hpos,hbig,h1,h2,h3⟩ := hm₀ m hm
  have mono := Nat.nth_strictMono Nat.infinite_setOfPred_prime
  obtain ⟨n,hn,_,avoid⟩ := erdos852_good_run_of_counts (Nat.nth Nat.Prime) mono m h y hl L B h1 h2 h3
  have hn' := Finset.mem_range.mp hn
  have lt : n < m := by omega
  refine ⟨n,h,lt_of_lt_of_le (by exact_mod_cast lt) (Nat.floor_le hxpos.le),?_ ,avoid⟩
  have hfloor : x < (m : ℝ)+1 := Nat.lt_floor_add_one x
  have log_le := Real.log_le_log hxpos hfloor.le
  exact (Real.rpow_le_rpow (Real.log_nonneg (by
    have : (1 : ℝ) ≤ (max m₀ 1 : ℕ) := by exact_mod_cast Nat.le_max_right m₀ 1
    exact this.trans hx)) log_le hc.le).trans_lt hbig
