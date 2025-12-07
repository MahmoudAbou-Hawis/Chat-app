


abstract class DataAbstraction<T> {
  
  bool add(T element);
  T remove(T element);
  T get(T element);
  T update(T element);
  List<T> getElements();
}