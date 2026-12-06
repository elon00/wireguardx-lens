-- Grounded in wireguardx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def wireguardx_lensUnitCostWei : Nat := 100000
def wireguardx_lensMaxCap : Nat := 10000
def wireguardx_lensDecimals : Nat := 18
inductive WireguardxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
