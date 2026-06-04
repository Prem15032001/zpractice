const cds = require('@sap/cds');
//const { SELECT, INSERT } = require('@sap/cds/lib/ql/cds-ql');
module.exports = cds.service.impl(async function() {
        console.log("Service Loaded");
    //const {students} = this.entities;
    this.before('CREATE','students',async (req) =>{
        const {age} = req.data;
        if(age < 18){
            req.error(400,'Age must be greater than 18');
        }
    });
    this.before('UPDATE','students',async (req) =>{
        const {age} = req.data;
        if(age < 18){
            req.error(400,'Age must be greater than 18');
        }
    });
    this.on('myaction','students',async (req)=>{
        const studentid = req.params[0].stuid;
        await UPDATE('student').set({skills: 'ABAP'}).where({stuid : studentid});
        return "Action Executed";
        

    });    
    this.before('CREATE','students',async (req) =>{
        if(req.data.age > 25){
            req.data.age = req.data.age + 1;
        }
    });
    this.before('UPDATE','students',async (req) =>{
        if(req.data.age > 25){
            req.data.age = req.data.age + 1;
        }
    });
    this.on('mycopy','students',async (req)=>{
        const studentid = req.params[0].stuid;
        const student12 = await SELECT.one.from('student').where({stuid : studentid});
        delete student12.stuid;
        student12.stuid = cds.utils.uuid();
        await INSERT.into('student').entries(student12);
        return "Copy Action Executed";
    });

});