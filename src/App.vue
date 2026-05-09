<template>
  <main class="app-shell">
    <header class="hero">
      <h1>任务管理器</h1>
      <p>添加新任务，删除任务，并标记为已完成。</p>
    </header>

    <section class="task-form">
      <input
        v-model="newTask"
        @keyup.enter="addTask"
        type="text"
        placeholder="输入新任务并回车"
      />
      <button @click="addTask">添加任务</button>
    </section>

    <section class="task-summary">
      <p>待办：{{ pendingCount }} / {{ tasks.length }}</p>
    </section>

    <section class="task-list">
      <ul>
        <li v-for="task in tasks" :key="task.id" :class="{ done: task.done }">
          <div class="task-content">
            <label>
              <input type="checkbox" v-model="task.done" />
              <span>{{ task.title }}</span>
            </label>
          </div>

          <div class="task-actions">
            <button class="delete" @click="deleteTask(task.id)">删除</button>
          </div>
        </li>
      </ul>

      <p v-if="tasks.length === 0" class="empty-state">目前没有任务，添加一个开始吧。</p>
    </section>
  </main>
</template>

<script setup>
import { computed, ref } from 'vue';

const tasks = ref([]);
const newTask = ref('');
const nextId = ref(1);

const addTask = () => {
  const trimmed = newTask.value.trim();
  if (!trimmed) return;

  tasks.value.unshift({
    id: nextId.value++,
    title: trimmed,
    done: false,
  });

  newTask.value = '';
};

const deleteTask = (id) => {
  tasks.value = tasks.value.filter((task) => task.id !== id);
};

const pendingCount = computed(() => tasks.value.filter((task) => !task.done).length);
</script>

<style scoped>
.app-shell {
  max-width: 560px;
  margin: 0 auto;
  padding: 32px;
  border-radius: 24px;
  background: linear-gradient(180deg, #ffffff 0%, #f2f7ff 100%);
  box-shadow: 0 24px 60px rgba(6, 24, 80, 0.12);
}

.hero {
  text-align: center;
  margin-bottom: 24px;
}

.hero h1 {
  margin: 0;
  font-size: 2.4rem;
  letter-spacing: -0.04em;
}

.hero p {
  margin: 10px auto 0;
  color: #5c6a91;
}

.task-form {
  display: flex;
  gap: 12px;
  margin-bottom: 18px;
}

.task-form input {
  flex: 1;
  padding: 14px 18px;
  border-radius: 16px;
  border: 1px solid #d9e2ff;
  font-size: 0.96rem;
  outline: none;
}

.task-form button {
  padding: 14px 18px;
  border: none;
  border-radius: 16px;
  background: #4c67f2;
  color: #ffffff;
  font-weight: 700;
  cursor: pointer;
}

.task-summary {
  margin-bottom: 16px;
  color: #42526e;
  font-weight: 600;
}

.task-list ul {
  list-style: none;
  padding: 0;
  margin: 0;
}

.task-list li {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 14px 18px;
  border-radius: 16px;
  background: #ffffff;
  border: 1px solid #e6ebff;
  margin-bottom: 12px;
  transition: transform 0.2s ease;
}

.task-list li.done {
  opacity: 0.66;
  text-decoration: line-through;
}

.task-content label {
  display: flex;
  align-items: center;
  gap: 10px;
  cursor: pointer;
}

.task-content span {
  color: #1f2937;
}

.task-actions button {
  padding: 10px 14px;
  border: none;
  border-radius: 12px;
  background: #f87171;
  color: #ffffff;
  cursor: pointer;
}

.empty-state {
  color: #64748b;
  text-align: center;
  margin-top: 24px;
}
</style>
