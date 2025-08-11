// SPDX-License-Identifier: MIT

pragma solidity 0.8.24;

contract Calculadora {
    // Variables
    uint256 public resultado;
    address public admin;

    // Events
    event Addition(uint256 num1, uint256 num2, uint256 resultado);
    event Substraction(uint256 num1, uint256 num2, uint256 resultado);
    event Multiplier(uint256 num1, uint256 num2, uint256 resultado);
    event Division(uint256 num1, uint256 num2, uint256 resultado);

    constructor(uint256 firstResultado_, address admin_){
        resultado = firstResultado_;
        admin = admin_;
    }

    // Modifier
    modifier OnlyAdmin(){
        require(msg.sender == admin,"You are not admin, so you can not use divition function");
        _;
    }

    // Functions

    // 1.Addition
    function addition(uint256 num1_, uint256 num2_) external returns(uint256 resultado_){
        resultado_ = num1_+num2_;
        resultado = resultado_;
        emit Addition(num1_, num2_, resultado_);
    }

    // 2.Substraction
    function substraction(uint256 num1_, uint256 num2_) external returns(uint256 resultado_){
        resultado_ = num1_ - num2_;
        resultado = resultado_;
        emit Substraction(num1_, num2_, resultado_);
    }
    // 3.Multiplier
    function multiplier(uint256 num1_, uint256 num2_) external returns(uint256 resultado_){
        resultado_ = num1_ * num2_;
        resultado = resultado_;
        emit Multiplier(num1_, num2_, resultado_);
    }
    // 4.Division
     function division(uint256 num1_, uint256 num2_) external OnlyAdmin returns(uint256 resultado_){
        resultado_ = num1_ / num2_;
        resultado = resultado_;
        emit Division(num1_, num2_, resultado_);
     }




     }