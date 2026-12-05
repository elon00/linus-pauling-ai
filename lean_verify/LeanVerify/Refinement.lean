import LeanVerify.Correctness
namespace LeanVerify
def linus_pauling_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (linus_pauling_aiDisburse linus_pauling_aiInitReserve 7 200).isSome = true := by decide
example : linus_pauling_aiDisburse linus_pauling_aiInitReserve 9 200 = none := by decide
example : linus_pauling_aiDisburse linus_pauling_aiInitReserve 7 600 = none := by decide
end LeanVerify
