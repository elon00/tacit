-- Grounded in tacit (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tacitUnitCostWei : Nat := 1
def tacitMaxCap : Nat := 10000
def tacitDecimals : Nat := 9
inductive TacitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
