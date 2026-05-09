import fs from 'fs';
import { execSync } from 'child_process';
import path from 'path';

const scriptPath = path.resolve(process.cwd());
const pidFile = path.join(scriptPath, 'dev-server.pid');

if (!fs.existsSync(pidFile)) {
  console.error('找不到 dev-server.pid 文件，无法停止开发服务器。');
  process.exit(1);
}

const pid = fs.readFileSync(pidFile, 'utf8').trim();
if (!/^[0-9]+$/.test(pid)) {
  console.error('PID 文件内容无效：', pid);
  process.exit(1);
}

try {
  process.kill(Number(pid), 'SIGTERM');
  fs.unlinkSync(pidFile);
  console.log(`已停止开发服务器 (PID ${pid})。`);
} catch (error) {
  console.error(`无法停止进程 PID ${pid}：`, error.message);
  process.exit(1);
}
