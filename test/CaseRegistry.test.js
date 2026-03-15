const { expect } = require("chai")

describe("CaseRegistry",function(){

 let contract

 beforeEach(async function(){

  const Factory = await ethers.getContractFactory("CaseRegistry")

  contract = await Factory.deploy()

  await contract.waitForDeployment()

 })


 it("should create case",async function(){

  await contract.createCase(
   1,
   "0x0000000000000000000000000000000000000001"
  )

  const data = await contract.cases(1)

  expect(data.caseId).to.equal(1)

 })


 it("should add evidence",async function(){

  await contract.createCase(
   1,
   "0x0000000000000000000000000000000000000001"
  )

  await contract.addEvidence(
   1,
   "hash",
   "ipfs"
  )

  const evidence = await contract.getEvidence(1)

  expect(evidence.length).to.equal(1)

 })

})
