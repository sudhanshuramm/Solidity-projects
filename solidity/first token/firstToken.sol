// SPDX-License-Identifier: MIT
pragma solidity <0.8.0;

// ERC meaning  - Ethereum Request for Comment
contract token{

    string public name = "CHROMO";
    string public symbol = "CMO";
    uint256 public totalsupply;
    uint8 public decimals = 18;

    mapping(address => uint256) public balanceof;
    mapping(address => mapping(address=> uint256)) public allowance;

    event transfern(address indexed from, address indexed to, uint256 value);
    event approval(address indexed owner, address indexed spender, uint value);

    constructor(uint totalsupplyy){
        totalsupply = totalsupplyy;
        balanceof[msg.sender]= totalsupply;
        emit transfern(address(0), msg.sender,totalsupplyy);

    }

    function _transfer(address from, address to, uint256 value) internal{
        require(balanceof[from]>=value, "Not enough balance");
        require(to != address(0),"invalid address");
        balanceof[from] -=value;
        balanceof[to] +=value;
        emit transfern(from, to, value);
    }

    function transfer(address to, uint256 value) public returns (bool success){
        
        require(balanceof[msg.sender]>=value, "Not enough balance");
        _transfer(msg.sender, to, value);
        return true;

    }
    function transferfrom(address _from, address _to, uint256 _value) public returns(bool){
        require(balanceof[_from]>=_value,"not enough balance");
        require(allowance[_from][msg.sender]>=_value,"not enough allowance");
        allowance[_from][msg.sender]-=_value;
        _transfer(_from, _to, _value);
        return true;

    }
    function approve(address _spender, uint _value) public returns(bool){
        allowance[msg.sender][_spender]= _value;
        emit approval(msg.sender, _spender, _value);
        return true;

    }

    

}

//  0xAb8483F64d9C6d1EcF9b849Ae677dD3315835cb2
//  0xAb8483F64d9C6d1EcF9b849Ae677dD3315835cb2