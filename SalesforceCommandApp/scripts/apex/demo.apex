BankAccount account = new BankAccount();
List<BankAccountCommand> commands = new List<BankAccountCommand>{
    new BankAccountCommand(account, BankAccountCommand.Action.Deposit, 100),
    new BankAccountCommand(account, BankAccountCommand.Action.WithDraw, 50)
};

System.debug(account);

for(BankAccountCommand command : commands)
{
    command.call();
}

System.debug(account);

for(Integer i = commands.size() - 1; i >= 0; i--) {
    commands[i].undo();
}

System.debug(account);