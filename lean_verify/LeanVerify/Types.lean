-- Grounded in matrixb (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def matrixbUnitCostWei : Nat := 1
def matrixbMaxCap : Nat := 10000
def matrixbDecimals : Nat := 9
inductive MatrixbErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
