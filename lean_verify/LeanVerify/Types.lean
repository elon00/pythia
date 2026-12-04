-- Grounded in pythia (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pythiaUnitCostWei : Nat := 1
def pythiaMaxCap : Nat := 10000
def pythiaDecimals : Nat := 9
inductive PythiaErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
