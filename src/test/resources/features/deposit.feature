Feature: deposit
    As a customer
    I want to deposit my money to my bank account

Background:
    Given a customer with id 1 and pin 111 with balance 200 exists
    When I login to ATM with id 1 and pin 111

Scenario: Deposit a valid balance
    When I deposit 50 to ATM
    Then my account balance is 200

Scenario: Deposit 0
    When I deposit 0 to ATM
    Then my account balance is 200
