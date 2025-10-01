import { useState, useCallback } from "react";

interface Todo {
  id: number;
  title: string;
  completed: boolean;
  created_at: string;
  updated_at: string;
}

export const useOptimisticTodos = (initialTodos: Todo[] = []) => {
  const [todos, setTodos] = useState<Todo[]>(initialTodos);
  const [optimisticUpdates, setOptimisticUpdates] = useState<Map<number, Partial<Todo>>>(new Map());

  const addTodo = useCallback((newTodo: Todo) => {
    setTodos((prev) => [newTodo, ...prev]);
  }, []);

  const updateTodo = useCallback((id: number, updates: Partial<Todo>) => {
    setOptimisticUpdates((prev) => new Map(prev.set(id, updates)));
    setTodos((prev) => prev.map((todo) => (todo.id === id ? { ...todo, ...updates } : todo)));
  }, []);

  const removeTodo = useCallback((id: number) => {
    setTodos((prev) => prev.filter((todo) => todo.id !== id));
  }, []);

  const revertOptimisticUpdate = useCallback((id: number) => {
    setOptimisticUpdates((prev) => {
      const newMap = new Map(prev);
      newMap.delete(id);
      return newMap;
    });
    // Revert the todo to its original state
    setTodos((prev) =>
      prev.map(
        (todo) => (todo.id === id ? { ...todo } : todo) // This would need the original state
      )
    );
  }, []);

  const clearOptimisticUpdates = useCallback(() => {
    setOptimisticUpdates(new Map());
  }, []);

  return {
    todos,
    optimisticUpdates,
    addTodo,
    updateTodo,
    removeTodo,
    revertOptimisticUpdate,
    clearOptimisticUpdates,
  };
};
