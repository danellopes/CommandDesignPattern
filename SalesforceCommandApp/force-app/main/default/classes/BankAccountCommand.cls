public class BankAccountCommand {
    BankAccount account;
    public Enum Action {Deposit, WithDraw}
    private Action action;
    private Integer amount;
    private Boolean succeded = false;

    public BankAccountCommand(BankAccount account, Action action, Integer amount)
    {
        if(account == null)
        {
            throw new BankAccountException('Missing argument: account');
        }

        this.account = account;
        this.action = action;
        this.amount = amount;
    }

    public void call()
    {
        switch on action {
            when Deposit {
                account.Deposit(this.amount);
                succeded = true;
            }
            when WithDraw {
                succeded = account.Withdraw(this.amount);
            }
            when else {
                throw new BankAccountException('Command not found');
            }
        }
    }

    public void undo()
    {
        if(!this.succeded) return;
        
        switch on action {
            when Deposit {
                succeded = account.Withdraw(this.amount);
            }
            when WithDraw {
                account.Deposit(this.amount);
            }
            when else {
                throw new BankAccountException('Command not found');
            }
        }
    }
}