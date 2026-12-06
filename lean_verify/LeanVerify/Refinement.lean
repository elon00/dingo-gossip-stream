import LeanVerify.Correctness
namespace LeanVerify
def dingo_gossip_streamInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dingo_gossip_streamMint dingo_gossip_streamInit 2 (2 * dingo_gossip_streamUnitCostWei)).isSome = true := by decide
example : dingo_gossip_streamMint { dingo_gossip_streamInit with locked := 2 } 1 dingo_gossip_streamUnitCostWei = none := by decide
example : dingo_gossip_streamAcceptOwner dingo_gossip_streamInit 0 = none := by decide
end LeanVerify
