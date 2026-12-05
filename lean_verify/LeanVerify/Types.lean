-- Grounded in titanm (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def titanmUnitCostWei : Nat := 1
def titanmMaxCap : Nat := 10000
def titanmDecimals : Nat := 9
inductive TitanmErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
