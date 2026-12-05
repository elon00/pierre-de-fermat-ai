import LeanVerify.Transitions
namespace LeanVerify
def pierre_de_fermat_aiCurvePrice (supply : Nat) : Nat :=
  pierre_de_fermat_aiInitialPrice + pierre_de_fermat_aiSlope * supply
end LeanVerify
