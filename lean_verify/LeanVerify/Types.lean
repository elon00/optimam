-- Grounded in optimam (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def optimamUnitCostWei : Nat := 1
def optimamMaxCap : Nat := 10000
def optimamDecimals : Nat := 9
inductive OptimamErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
