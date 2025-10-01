import { Check, Loader2, LogOut, Plus, Trash2 } from "lucide-react";
import { useState, useEffect } from "react";
import { useAuth } from "../context/AuthContext";
import { api } from "../api/api";

export const TodoList = () => {
  const [todos, setTodos] = useState([]);
  const [newTodo, setNewTodo] = useState("");
  const [loading, setLoading] = useState(true);
  const [filter, setFilter] = useState("all");
  const { user, token, logout } = useAuth();

  useEffect(() => {
    fetchTodos();
  }, [filter]);

  const fetchTodos = async () => {
    setLoading(true);
    try {
      const params = filter !== "all" ? `?status=${filter}` : "";
      const data = await api.get(`/todos${params}`, token);
      setTodos(data.todos || []);
    } catch (error) {
      console.error("Error fetching todos:", error);
      setTodos([]);
    } finally {
      setLoading(false);
    }
  };

  const addTodo = async (e) => {
    e.preventDefault();
    if (!newTodo.trim()) return;

    const data = await api.post("/todos", { todo: { title: newTodo } }, token);
    if (data.todo) {
      setTodos([data.todo, ...todos]);
      setNewTodo("");
    }
  };

  const toggleTodo = async (id) => {
    const data = await api.post(`/todos/${id}/toggle`, {}, token);
    if (data.todo) {
      setTodos(todos.map((t) => (t.id === id ? data.todo : t)));
    }
  };

  const deleteTodo = async (id) => {
    await api.delete(`/todos/${id}`, token);
    setTodos(todos.filter((t) => t.id !== id));
  };

  const completedCount = todos.filter((t) => t.completed).length;
  const pendingCount = todos.filter((t) => !t.completed).length;

  return (
    <div className="min-h-screen bg-gradient-to-br from-slate-900 via-purple-900 to-slate-900">
      <div className="bg-white/10 backdrop-blur-lg border-b border-white/20">
        <div className="max-w-6xl mx-auto px-6 py-6">
          <div className="flex justify-between items-center">
            <div className="flex items-center gap-4">
              <div className="w-8 h-8 bg-gradient-to-r from-purple-500 to-pink-500 rounded-lg flex items-center justify-center">
                <svg
                  className="w-4 h-4 text-white"
                  fill="none"
                  stroke="currentColor"
                  viewBox="0 0 24 24"
                  style={{ maxWidth: "16px", maxHeight: "16px" }}
                >
                  <path
                    strokeLinecap="round"
                    strokeLinejoin="round"
                    strokeWidth={2}
                    d="M9 5H7a2 2 0 00-2 2v10a2 2 0 002 2h8a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2"
                  />
                </svg>
              </div>
              <div>
                <h1 className="text-2xl font-bold text-white">TodoApp</h1>
                <p className="text-slate-300 text-sm">Organize suas tarefas</p>
              </div>
            </div>
            <div className="flex items-center gap-4">
              <div className="text-right">
                <p className="text-slate-300 text-sm">Bem-vindo,</p>
                <p className="text-white font-medium">{user?.email}</p>
              </div>
              <button
                onClick={logout}
                className="p-2 text-slate-400 hover:text-red-400 hover:bg-red-500/20 rounded-lg transition-all duration-200"
                title="Sair"
              >
                <LogOut size={20} />
              </button>
            </div>
          </div>
        </div>
      </div>

      <div className="max-w-6xl mx-auto px-6 py-8">
        <div className="bg-white/10 backdrop-blur-lg rounded-2xl border border-white/20 mb-8 overflow-hidden">
          <table className="w-full">
            <thead>
              <tr className="border-b border-white/10">
                <th className="p-4 text-left text-slate-300 text-sm font-medium">Categoria</th>
                <th className="p-4 text-right text-slate-300 text-sm font-medium">Quantidade</th>
              </tr>
            </thead>
            <tbody>
              <tr className="border-b border-white/5">
                <td className="p-4">
                  <div className="flex items-center gap-3">
                    <div className="w-8 h-8 bg-gradient-to-r from-blue-500 to-cyan-500 rounded-lg flex items-center justify-center">
                      <svg
                        className="w-4 h-4 text-white"
                        fill="none"
                        stroke="currentColor"
                        viewBox="0 0 24 24"
                        style={{ maxWidth: "38px", maxHeight: "38px" }}
                      >
                        <path
                          strokeLinecap="round"
                          strokeLinejoin="round"
                          strokeWidth={2}
                          d="M9 5H7a2 2 0 00-2 2v10a2 2 0 002 2h8a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2"
                        />
                      </svg>
                    </div>
                    <span className="text-slate-200 font-medium">Total de Tarefas</span>
                  </div>
                </td>
                <td className="p-4 text-right">
                  <span className="text-2xl font-bold text-white">{todos.length}</span>
                </td>
              </tr>

              <tr className="border-b border-white/5">
                <td className="p-4">
                  <div className="flex items-center gap-3">
                    <div className="w-8 h-8 bg-gradient-to-r from-green-500 to-emerald-500 rounded-lg flex items-center justify-center">
                      <Check className="w-4 h-4 text-white" />
                    </div>
                    <span className="text-slate-200 font-medium">Tarefas Completas</span>
                  </div>
                </td>
                <td className="p-4 text-right">
                  <span className="text-2xl font-bold text-white">{completedCount}</span>
                </td>
              </tr>

              <tr>
                <td className="p-4">
                  <div className="flex items-center gap-3">
                    <div className="w-8 h-8 bg-gradient-to-r from-orange-500 to-red-500 rounded-lg flex items-center justify-center">
                      <svg
                        className="w-4 h-4 text-white"
                        fill="none"
                        stroke="currentColor"
                        viewBox="0 0 24 24"
                        style={{ maxWidth: "38px", maxHeight: "38px" }}
                      >
                        <path
                          strokeLinecap="round"
                          strokeLinejoin="round"
                          strokeWidth={2}
                          d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"
                        />
                      </svg>
                    </div>
                    <span className="text-slate-200 font-medium">Tarefas Pendentes</span>
                  </div>
                </td>
                <td className="p-4 text-right">
                  <span className="text-2xl font-bold text-white">{pendingCount}</span>
                </td>
              </tr>
            </tbody>
          </table>

          {todos.length > 0 && (
            <div className="px-4 py-3 bg-white/5 border-t border-white/10">
              <div className="flex items-center justify-between mb-2 gap-4">
                <span className="text-slate-300 text-sm font-medium">Progresso Geral </span>
                <span className="text-slate-400 text-sm font-medium">
                  {Math.round((completedCount / todos.length) * 100)}% concluído
                </span>
              </div>
              <div className="w-full bg-slate-700/50 rounded-full h-2">
                <div
                  className="bg-gradient-to-r from-green-500 to-emerald-500 h-2 rounded-full transition-all duration-300"
                  style={{ width: `${(completedCount / todos.length) * 100}%` }}
                ></div>
              </div>
            </div>
          )}
        </div>

        <div className="bg-white/10 backdrop-blur-lg rounded-2xl p-6 border border-white/20 mb-8">
          <form onSubmit={addTodo}>
            <div className="flex gap-3">
              <input
                type="text"
                value={newTodo}
                onChange={(e) => setNewTodo(e.target.value)}
                placeholder="Adicionar nova tarefa..."
                className="flex-1 px-4 py-3 bg-white/10 border border-white/20 rounded-xl text-white placeholder-slate-400 focus:ring-2 focus:ring-purple-500 focus:border-transparent outline-none transition-all duration-200"
              />
              <button
                type="submit"
                className="bg-gradient-to-r from-purple-500 to-pink-500 text-white p-3 rounded-xl hover:from-purple-600 hover:to-pink-600 transition-all duration-200 shadow-lg"
              >
                <Plus size={20} />
              </button>
            </div>
          </form>
        </div>

        <div className="flex gap-3 mb-8">
          {["all", "pending", "completed"].map((f) => (
            <button
              key={f}
              onClick={() => setFilter(f)}
              className={`px-6 py-3 rounded-xl transition-all duration-200 font-medium ${
                filter === f
                  ? "bg-gradient-to-r from-purple-500 to-pink-500 text-white shadow-lg"
                  : "bg-white/10 text-slate-300 hover:bg-white/20 border border-white/20"
              }`}
            >
              {f === "all" ? "Todas" : f === "pending" ? "Pendentes" : "Completas"}
            </button>
          ))}
        </div>

        {loading ? (
          <div className="flex justify-center py-12">
            <div className="bg-white/10 backdrop-blur-lg rounded-2xl p-8 border border-white/20">
              <Loader2 className="animate-spin text-purple-400 mx-auto" size={24} />
              <p className="text-slate-300 mt-4 text-center">Carregando tarefas...</p>
            </div>
          </div>
        ) : todos.length === 0 ? (
          <div className="text-center py-12 bg-white/10 backdrop-blur-lg rounded-2xl border border-white/20">
            <div className="w-12 h-12 bg-gradient-to-r from-slate-500 to-slate-600 rounded-lg flex items-center justify-center mx-auto mb-4">
              <svg
                className="w-6 h-6 text-white"
                fill="none"
                stroke="currentColor"
                viewBox="0 0 24 24"
                style={{ maxWidth: "24px", maxHeight: "24px" }}
              >
                <path
                  strokeLinecap="round"
                  strokeLinejoin="round"
                  strokeWidth={2}
                  d="M9 5H7a2 2 0 00-2 2v10a2 2 0 002 2h8a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2"
                />
              </svg>
            </div>
            <p className="text-slate-300 text-lg">Nenhuma tarefa encontrada</p>
            <p className="text-slate-400 text-sm mt-2">Adicione sua primeira tarefa acima</p>
          </div>
        ) : (
          <div className="space-y-3">
            {todos.map((todo) => (
              <div
                key={todo.id}
                className="bg-white/10 backdrop-blur-lg rounded-2xl p-4 border border-white/20 hover:bg-white/20 transition-all duration-200 flex items-center gap-4 group"
              >
                <button
                  onClick={() => toggleTodo(todo.id)}
                  className={`w-6 h-6 rounded-full border-2 flex items-center justify-center transition-all duration-200 ${
                    todo.completed
                      ? "bg-gradient-to-r from-green-500 to-emerald-500 border-green-500 shadow-lg"
                      : "border-slate-400 hover:border-purple-400 hover:bg-purple-500/20"
                  }`}
                >
                  {todo.completed && <Check className="text-white" size={14} />}
                </button>

                <span className={`flex-1 text-white ${todo.completed ? "line-through text-slate-400" : ""}`}>
                  {todo.title}
                </span>

                <button
                  onClick={() => deleteTodo(todo.id)}
                  className="opacity-0 group-hover:opacity-100 text-slate-400 hover:text-red-400 hover:bg-red-500/20 p-2 rounded-lg transition-all duration-200"
                >
                  <Trash2 size={16} />
                </button>
              </div>
            ))}
          </div>
        )}
      </div>
    </div>
  );
};
