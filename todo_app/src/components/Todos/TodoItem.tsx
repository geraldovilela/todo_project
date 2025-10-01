import { Check, Trash2 } from "lucide-react";

export default function TodoItem({ todo, onToggle, onDelete }) {
  return (
    <div className="bg-white rounded-xl p-4 shadow-md flex items-center gap-3">
      <button onClick={() => onToggle(todo.id)} className="...">
        {todo.completed && <Check className="text-white" size={16} />}
      </button>
      <span className={todo.completed ? "line-through text-gray-400" : ""}>{todo.title}</span>
      <button onClick={() => onDelete(todo.id)} className="...">
        <Trash2 size={18} />
      </button>
    </div>
  );
}
