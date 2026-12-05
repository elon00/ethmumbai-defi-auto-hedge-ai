-- Grounded in ethmumbai-defi-auto-hedge-ai (contracts/EMHEDGEProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def ethmumbai_defi_auto_hedge_aiUnitCostWei : Nat := 100000
def ethmumbai_defi_auto_hedge_aiMaxCap : Nat := 10000
def ethmumbai_defi_auto_hedge_aiDecimals : Nat := 9
inductive EthmumbaiDefiAutoHedgeAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
