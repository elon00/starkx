-- Grounded in starkx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def starkxUnitCostWei : Nat := 1
def starkxMaxCap : Nat := 10000
def starkxDecimals : Nat := 9
inductive StarkxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
