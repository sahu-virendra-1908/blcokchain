const fs = require("fs")

exports.log = (message)=>{

 const time = new Date().toISOString()

 const log = `[${time}] ${message}\n`

 fs.appendFileSync("blockchain.log",log)

}
