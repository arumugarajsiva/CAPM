const srvdemo = function(srv){
    srv.on('myFunction', (req, res) => {
        return "Hey Aru" + req.data.msg;
    })
}

module.exports = srvdemo;