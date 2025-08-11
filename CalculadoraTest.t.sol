// SPDX-License-Identifier: MIT

pragma solidity 0.8.24;

import "../src/Calculadora.sol";
import "forge-std/Test.sol";

contract CalculadoraTest is Test{

    Calculadora calculadora;
    uint256 public firstResultado = 100;
    address public admin = vm.addr(1);
    address public randomUser = vm.addr(2);

    function setUp() public {
        calculadora = new Calculadora(firstResultado,admin);
    }

    // Unit testing. Given inputs.

    function testCheckFirstResultado() public view{
        uint256 firstResultado_ = calculadora.resultado();
        assert(firstResultado == firstResultado_);
    }

    function testAddition() public{
        uint256 firstNumber = 5;
        uint256 secondNumber = 5;
        
        uint resultado_ = calculadora.addition(firstNumber,secondNumber);
        assert(resultado_==firstNumber+secondNumber);
    }

    function testSubstraction() public {
        uint256 firstNumber = 5;
        uint256 secondNUmber = 5;

        uint256 resultado_ = calculadora.substraction(firstNumber,secondNUmber);
        assert(resultado_==firstNumber-secondNUmber);
    }

    function testMultiplier() public {
        uint256 firstNumber = 5;
        uint256 secondNUmber = 5;

        uint256 resultado_ = calculadora.multiplier(firstNumber,secondNUmber);
        assert(resultado_==firstNumber*secondNUmber);
    }

    // We test in negative here, we expect the function to revert as we expect it to fail. 
    function testCanNotMultiplyLargeNumbers() public{
        uint256 firstNumber = 5;
        uint256 secondNumber = 115792089237316195423570985008687907853269984665640564039457584007913129639934;
        vm.expectRevert();
        calculadora.multiplier(firstNumber,secondNumber);
    }
    function testAdminNotCallDivision() public {
       
        vm.startPrank(randomUser);

        uint256 firstNumber = 5;
        uint256 secondNumber = 2;
        vm.expectRevert();
        calculadora.division(firstNumber, secondNumber);

        vm.stopPrank();
    }
     function testAdminCallDivision() public {
       
        vm.startPrank(admin);

        uint256 firstNumber = 5;
        uint256 secondNumber = 2;
        calculadora.division(firstNumber, secondNumber);
        
        vm.stopPrank();
    }
    function testDefaultExecutesCorrectly() public {
       
        vm.startPrank(admin);

        uint256 firstNumber = 5;
        uint256 secondNumber = 2;
        uint256 result_ = firstNumber/secondNumber;
        assert(result_==calculadora.division(firstNumber, secondNumber));
        
        vm.stopPrank();
    }
     function testCanNotDivideByZero() public {
       
        vm.startPrank(admin);

        uint256 firstNumber = 5;
        uint256 secondNumber = 0;
        vm.expectRevert();
        calculadora.division(firstNumber, secondNumber);
        
        vm.stopPrank();
    }
    
    // Fuzzing testing. Random inputs
    function testFuzzingDivision(uint256 firstNumber_, uint256 secondNumber_) public {
       
        vm.startPrank(admin);

        calculadora.division(firstNumber_, secondNumber_);
        
        vm.stopPrank();
    }

}
