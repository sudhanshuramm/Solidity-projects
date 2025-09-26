// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;

//A Simple IOU (I Owe You) contract in Solidity is a basic smart contract that allows one address to record that it owes another address a certain amount of Ether or tokens.
//0x5B38Da6a701c568545dCfcB03FcB875f56beddC4    0x4B20993Bc481177ec7E8f571ceCaE8A9e22C02db
contract simpleiou{
    address public owner;
    address[] public memberlist;
    mapping(address => bool) public member;
    
    mapping(address => mapping(address => uint )) udhar;
    mapping(address => mapping(address => uint )) udhardue;


    constructor(){
        owner = msg.sender;
        memberlist.push(owner);
        member[owner] = true;
    }

    modifier onlyowner(){
        require(msg.sender == owner," only owner can call this function");
        _;
    }
    
    modifier onlymember() {
        require(member[msg.sender], "Only members can call this");
    _;
    }

    function addmember(address _addr) public onlyowner{
        require(_addr != address(0),"invalid address");
        require( !member[_addr],"already register");
        memberlist.push(_addr);
        member[_addr] = true;
    }

    function givemoney(address payable _to , uint _amount) public payable onlymember{
        require(msg.value == _amount,"Invalid value");      // how this work , isme pure function ko payable banaye hai and address ko jisme  bhejna hai, function payable hai mtlb jo v crypto transact karenge ko fir transfer hojayega to person wallet
        require(_amount>0,"increase amount");
        require(_to != address(0),"invalid address");
        _to.transfer(_amount);
        udhar[msg.sender][_to]+= msg.value;
        udhardue[_to][msg.sender]+=  msg.value;

    }

    function checkMYudhar(address add)public onlymember view  returns (uint){
        return udhar[msg.sender][add];
    }

    function checkMYudharDUE(address add)public onlymember view  returns (uint){
        return udhardue[msg.sender][add];
    }

    function payudhar(address payable to ,uint amount) public payable onlymember{
        require(msg.value == amount,"Invalid value");
        require(amount>0,"increase amount");
        require(to != address(0),"invalid address");
        
        to.transfer(amount);
        udhardue[msg.sender][to] -=msg.value;
        udhar[to][msg.sender] -= msg.value; 

    } 
    
    /*  // to.transfer(_amount);         this step consume lot of gas fee

        so to reduce the cgas fee we use a alternative method , we use call function ( which is a low level function
         which will create a new transaction and it will take less cost for

        (bool success,)= _to.call{valve : _amount}("");
        require(success,"transfer failed");
    */
}
