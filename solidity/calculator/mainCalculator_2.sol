// SPDX-License-Identifier: MIT
pragma solidity >0.8.0;
import "./ScientificCalculator_1.sol";

contract calculator{

    address public owner;
    address public scaddress;

    constructor(){
        owner = msg.sender;
    }

    modifier onlyowner(){
        require(msg.sender == owner,"must be owner");
        _;
    }

    function SCowner(address _address)public onlyowner{
        scaddress = _address;
    }

    function add(uint num1, uint num2) public pure returns(uint){
        return (num1+num2);
    }
    function subtract(uint num1, uint num2) public pure returns(uint){
        return (num1-num2);
    }
    function mult(uint num1, uint num2) public pure returns(uint){
        return (num1*num2);
    }
    function div(uint num1, uint num2) public pure returns(uint){
        require (num2 !=0,"cannot divide with zero");
        return (num1/num2);
    }
       // this is external call    // this is more efficient
    function calpower(uint num)public view returns(uint){
        scientificCalculator sc = scientificCalculator(scaddress);
        uint result = sc.power(num);
        return result;
    }
    // internal call
    function sq(int num)public returns(uint){
        require(num>0,"-ve no. cannot calculate");
        bytes memory data = abi.encodeWithSignature("squareroot(int256)", num);
        (bool success, bytes memory returndata) = scaddress.call(data);
        require(success,"call failed");
        uint result = abi.decode(returndata, (uint));
        return result;

    }
    /*bytes memory data = abi.encodeWithSignature("squareroot(int)", num);
You should explicitly use int256 in the signature, not just int:

solidity
Copy
Edit
bytes memory data = abi.encodeWithSignature("squareroot(int256)", num);
Because Solidity's int is an alias for int256, and signature encoding needs exact type matching.
*/
}
