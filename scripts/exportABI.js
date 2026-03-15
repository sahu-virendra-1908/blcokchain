const fs = require("fs")
const path = require("path")

const source = path.join(
 __dirname,
 "../artifacts/contracts/CaseRegistry.sol/CaseRegistry.json"
)

const destination = path.join(
 __dirname,
 "../../backend/src/abi/CaseRegistry.json"
)

const artifact = JSON.parse(
 fs.readFileSync(source)
)

fs.writeFileSync(
 destination,
 JSON.stringify(artifact.abi,null,2)
)

console.log("ABI exported to backend")
