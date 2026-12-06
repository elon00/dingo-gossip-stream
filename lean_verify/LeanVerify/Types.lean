-- Grounded in dingo-gossip-stream (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def dingo_gossip_streamUnitCostWei : Nat := 100000
def dingo_gossip_streamMaxCap : Nat := 10000
def dingo_gossip_streamDecimals : Nat := 18
inductive DingoGossipStreamErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
