-- Grounded in cerc20-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cerc20_gateUnitCostWei : Nat := 100000
def cerc20_gateMaxCap : Nat := 10000
def cerc20_gateDecimals : Nat := 18
inductive Cerc20GateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
