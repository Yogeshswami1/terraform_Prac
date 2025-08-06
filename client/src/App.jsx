import { useEffect, useState } from 'react';
import axios from 'axios';
const BACKEND_URL = import.meta.env.VITE_BACKEND_URL;

function App() {
  const [tasks, setTasks] = useState([]);
  const [newTask, setNewTask] = useState('');

  useEffect(() => {
    fetchTasks();
  }, []);

  const fetchTasks = async () => {
    const res = await axios.get(`${BACKEND_URL}/api/tasks`);
    setTasks(res.data);
  };

  const addTask = async () => {
    if (!newTask) return;
    await axios.post(`${BACKEND_URL}/api/tasks`, { title: newTask });
    setNewTask('');
    fetchTasks();
  };

  return (
    <div>
      <h1>Simple MERN Task App</h1>
      <input
        type="text"
        value={newTask}
        onChange={(e) => setNewTask(e.target.value)}
        placeholder="Enter Task"
      />
      <button onClick={addTask}>Add Task</button>
      <ul>
        {tasks.map((task) => (
          <li key={task._id}>{task.title}</li>
        ))}
      </ul>
    </div>
  );
}

export default App;
