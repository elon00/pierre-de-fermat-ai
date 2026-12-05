import LeanVerify.Invariants
namespace LeanVerify
theorem pierre_de_fermat_ai_curve_price_nonzero (supply : Nat) :
    pierre_de_fermat_aiCurvePrice supply > 0 := by
  unfold pierre_de_fermat_aiCurvePrice pierre_de_fermat_aiInitialPrice
  omega

theorem pierre_de_fermat_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : pierre_de_fermat_aiDisburse st caller amt = none := by
  simp [pierre_de_fermat_aiDisburse, hAuth]

theorem pierre_de_fermat_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : pierre_de_fermat_aiDisburse st caller amt = none := by
  unfold pierre_de_fermat_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
