public interface ICommand {
    void call();
    void undo();
}