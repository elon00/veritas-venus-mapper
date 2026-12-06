-- Grounded in veritas-venus-mapper (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def veritas_venus_mapperUnitCostWei : Nat := 100000
def veritas_venus_mapperMaxCap : Nat := 10000
def veritas_venus_mapperDecimals : Nat := 18
inductive VeritasVenusMapperErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
