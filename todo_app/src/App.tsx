import { Loader } from "lucide-react";
import AuthForm from "./components/Auth/AuthForm";
import Home from "./pages/Home";
import { useAuth } from "./context/AuthContext";

function TodoApp() {
  const { user, loading } = useAuth();
  if (loading) {
    return (
      <div className="min-h-screen flex items-center justify-center bg-gradient-to-br from-slate-900 via-purple-900 to-slate-900">
        <div className="text-center">
          <div className="w-10 h-10 bg-gradient-to-r from-purple-500 to-pink-500 rounded-lg flex items-center justify-center mx-auto mb-4">
            <Loader className="animate-spin text-white" size={20} />
          </div>
          <h2 className="text-2xl font-bold text-white mb-2">TodoApp</h2>
          <p className="text-slate-300">Carregando...</p>
        </div>
      </div>
    );
  }
  return user ? <Home /> : <AuthForm />;
}

export default TodoApp;
