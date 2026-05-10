const defaultTasks = [
  { name: "Finish the DevOps project report", priority: "High" },
  { name: "Prepare the project demonstration video", priority: "High" },
  { name: "Push the final project files to GitHub", priority: "Medium" },
  { name: "Build and run the project using Docker", priority: "Medium" },
  { name: "Review the Terraform simulation output", priority: "Low" },
];
const taskForm = document.querySelector("#task-form");
const taskNameInput = document.querySelector("#task-name");
const taskPriorityInput = document.querySelector("#task-priority");
const taskList = document.querySelector("#task-list");
const clearButton = document.querySelector("#clear-tasks");

function loadTasks() {
  const savedTasks = localStorage.getItem("student-devops-tasks");
  return savedTasks ? JSON.parse(savedTasks) : defaultTasks;
}

function saveTasks(tasks) {
  localStorage.setItem("student-devops-tasks", JSON.stringify(tasks));
}

function renderTasks() {
  const tasks = loadTasks();
  taskList.innerHTML = "";

  tasks.forEach((task, index) => {
    const item = document.createElement("li");
    item.className = "task-item";

    item.innerHTML = `
      <span class="task-name">${task.name}</span>
      <span class="task-meta">
        <span class="priority ${task.priority}">${task.priority}</span>
        <button class="secondary-button" type="button" data-index="${index}">Complete</button>
      </span>
    `;

    taskList.appendChild(item);
  });
}

taskForm.addEventListener("submit", (event) => {
  event.preventDefault();

  const taskName = taskNameInput.value.trim();
  const priority = taskPriorityInput.value;

  if (!taskName) {
    return;
  }

  const tasks = loadTasks();
  tasks.push({ name: taskName, priority });
  saveTasks(tasks);

  taskForm.reset();
  taskPriorityInput.value = "Medium";
  taskNameInput.focus();
  renderTasks();
});

taskList.addEventListener("click", (event) => {
  if (!event.target.matches("[data-index]")) {
    return;
  }

  const tasks = loadTasks();
  const taskIndex = Number(event.target.dataset.index);
  tasks.splice(taskIndex, 1);
  saveTasks(tasks);
  renderTasks();
});

clearButton.addEventListener("click", () => {
  saveTasks(defaultTasks);
  renderTasks();
});

renderTasks();
