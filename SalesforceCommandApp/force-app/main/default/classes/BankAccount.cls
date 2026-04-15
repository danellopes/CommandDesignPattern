public class BankAccount {
    private Integer balance = 0;
    private Integer overdraftLimit = -500;

    public void Deposit(Integer amount)
    {
        this.balance += amount;
        System.debug(String.format('Deposited ${0} amount, balance is now ${1}', new List<Object>{(Object) amount, (Object) this.balance}));
    }

    public Boolean Withdraw(Integer amount)
    {
        if(this.balance - amount >= overdraftLimit)
        {
            this.balance -= amount;
            System.debug(String.format('Withdrew ${0} amount, balance is now ${1}', new List<Object>{(Object) amount, (Object) this.balance}));
            return true;
        }

        return false;
    }

    public override String toString()
    {
        return String.format('balance: ${0}', new List<Object>{(Object) this.balance});
    }
}