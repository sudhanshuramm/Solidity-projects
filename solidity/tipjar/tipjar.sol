// SPDX-License-Identifier: MIT
pragma solidity < 0.9.0;

contract tipjar{
    address public owner;
    string[] public supportedcurrency;
    mapping(string => uint256) public conversionrate;

    uint public totaltip;
    mapping (address => uint) public tipperPerson;
    mapping (string =>uint)public tipperCurrency;

    constructor(){
        owner = msg.sender;
        addcurrency("usd", 5*10**14) ;
        addcurrency("eur", 6*10**14) ;
        addcurrency("jpy", 4*10**14) ;
        addcurrency("inr", 7*10**14) ;

    }


    modifier onlyowner(){
        require (msg.sender == owner," only woner can call this");
        _;
    }

    function addcurrency(string memory _currency, uint rate) public onlyowner{
        require(rate >0,"error");
        bool currencyexixt = false;
        for (uint i=0; i<supportedcurrency.length; i++){
            if(keccak256(bytes(supportedcurrency[i])) == keccak256(bytes(_currency))){
                currencyexixt = true; 
                break;
            }
        }
         if(currencyexixt){
             revert("This currency already exist");
        }else{
            supportedcurrency.push(_currency);
            conversionrate[_currency] = rate;  
        }
        
    }

    function converttoETH( string memory _currencycode , uint _value) public view returns(uint){
        require(_value >0,"error");
        require (conversionrate[_currencycode] > 0 ,"Error");
        uint ethamount = _value * conversionrate[_currencycode];
        return ethamount;

    }

    function tipinETH() payable public{
        require(msg.value >0,"error");
        totaltip +=msg.value;
        tipperCurrency["eth"] += msg.value;
        tipperPerson[msg.sender] +=msg.value;
    }

    function getTIPperCurrency(string memory _currencycode, uint _amount) public payable{
        require(_amount >0,"error");
        require (conversionrate[_currencycode] > 0 ,"Error");
        uint ethamount = converttoETH(_currencycode, _amount);
        require (msg.value == ethamount);
        totaltip +=msg.value;
        tipperCurrency[_currencycode] += msg.value;
        tipperPerson[msg.sender] +=msg.value;
    }

    function withdrawamount() public onlyowner{
        uint amount = address(this).balance ;
        require(amount >0, "insufficient amount");
        (bool sucess,) = payable (owner).call{value:amount}("");
        require (sucess == true ,"payment failed");
        amount = 0;
    }

}