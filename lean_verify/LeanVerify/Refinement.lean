import LeanVerify.Correctness
namespace LeanVerify
def pierre_de_fermat_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (pierre_de_fermat_aiDisburse pierre_de_fermat_aiInitReserve 7 200).isSome = true := by decide
example : pierre_de_fermat_aiDisburse pierre_de_fermat_aiInitReserve 9 200 = none := by decide
example : pierre_de_fermat_aiDisburse pierre_de_fermat_aiInitReserve 7 600 = none := by decide
end LeanVerify
