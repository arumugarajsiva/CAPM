module.exports = cds.service.impl( async function() {
    const{
        EmployeeSet
    } = this.entities

    this.before('UPDATE', EmployeeSet, (req, res) => {
        if((req.data.sex) == "D"){
            req.error(500, "Sex should be M or F");
        }
    })
})