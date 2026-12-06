import LeanVerify.Correctness
namespace LeanVerify
def research_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (research_aiMint research_aiInit 2 (2 * research_aiUnitCostWei)).isSome = true := by decide
example : research_aiMint { research_aiInit with locked := 2 } 1 research_aiUnitCostWei = none := by decide
example : research_aiAcceptOwner research_aiInit 0 = none := by decide
end LeanVerify
