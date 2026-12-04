import LeanVerify.Correctness
namespace LeanVerify
def matrixbInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (matrixbMint matrixbInit 2 (2 * matrixbUnitCostWei)).isSome = true := by decide
example : matrixbMint { matrixbInit with locked := 2 } 1 matrixbUnitCostWei = none := by decide
example : matrixbAcceptOwner matrixbInit 0 = none := by decide
end LeanVerify
