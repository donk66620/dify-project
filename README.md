# 中医药知识智能问答系统

基于 **Dify 1.14 + RAGFlow + MySQL** 的中医药智能问答系统：古籍知识检索、数据分析与图表、辨证辅助、用药安全校验、特殊人群剂量折算，并提供统一意图路由入口与定制 Web 前端。

## 架构

```
RAGFlow(8880/9380) 中医药古籍知识库
        │  外部知识库 API /api/v1/dify
        ▼
Dify「中医药智能问答」(Chatflow 总入口)
        ├─ 红旗症状拦截 ──→ 急症提示（拨打 120）
        ├─ 特殊人群剂量检测 ──→ 剂量规则表 + 折算建议
        ├─ 知识问答 ──→ RAGFlow 检索 + 溯源
        ├─ 数据分析 ──→ MySQL SQL 生成 + ECharts 图表
        ├─ 辨证辅助 ──→ 证候检索 + 多轮追问
        └─ 用药安全 ──→ 十八反/十九畏/妊娠禁忌
        ▼
Web 前端（index.html + server.py 代理）
```

## 目录结构

```
sql/      tcm_analysis_db_full.sql   建库建表 + 样例数据（8 张表）
dify/     工作流导出 JSON（知识问答 / 数据分析 / 辨证 / 用药安全 / 总入口）
webapp/   前端页面、后端代理、80 端口转发、一键启动脚本
samples/  知识库样例语料（可替换为正式语料）
docs/     需求与实施文档
tools/    Dify 控制台 API 客户端示例（不含任何密钥）
```

## 快速开始

### 1. 初始化数据库

需要 MySQL 8.0 与账号 `app_user`（示例密码 `1234`，请按需修改）。

```bash
mysql --host=127.0.0.1 --user=app_user --password=1234 \
      --default-character-set=utf8mb4 \
      -e "source sql/tcm_analysis_db_full.sql"
```

执行后应有 8 张表：`formula`(20) `herb`(38) `syndrome`(12) `formula_herb`(90) `syndrome_formula`(20) `query_log`(200) `user_account`(60) `dosage_rule`(14)。

### 2. 准备 RAGFlow 知识库

1. 登录 RAGFlow，新建数据集（默认配置：`naive` 分段、`text-embedding-v4@Tongyi-Qianwen`）。
2. 上传 `samples/` 或业务语料，点击「解析」等待完成。
3. 记录数据集 ID，用于 Dify 外部知识库。

> 检索阈值建议 0.05：阈值 0.2 以上容易召回为空。

### 3. 配置 Dify

1. 模型供应商添加通义 API Key，模型统一使用 **`qwen3.8-flash`**。
2. 安装插件：`junjiem/db_query`（数据库查询）、`langgenius/json_process`、`langgenius/echarts`。
3. 「知识库 → 连接外部知识库」：
   - Endpoint：`http://<RAGFLOW_HOST>:9380/api/v1/dify`
   - API Key：RAGFlow 页面生成的 Key
   - 外部知识库 ID：第 2 步的数据集 ID
4. 导入 `dify/` 下的工作流，或参考 `tools/dify_client.py` 通过控制台 API 自动构建。
5. 数据库查询节点连接参数：`db_host=宿主机 IP`、`db_port=3306`、`db_user=app_user`、`db_name=tcm_analysis_db`。

> 子应用修改后需在「工作流工具」里同步版本，否则总入口仍调用旧逻辑。

### 4. 启动 Web 前端

```bash
cd webapp
copy server_config.example.json server_config.json   # 填入 Dify 地址与 App API Key
python server.py
```

访问 `http://<宿主机IP>:8080/index.html`。

可选：`start_all.ps1` 会同时拉起 80 端口转发（把宿主机 80 指向 Dify 虚拟机）、前端服务与 Cloudflare 隧道。

## 关键实现说明

| 主题 | 说明 |
| --- | --- |
| 意图路由 | 红旗拦截 → 剂量判定 → 问题分类器（知识/分析/辨证/安全/其他） |
| 知识溯源 | 代码节点读取检索结果 metadata，去重编号输出「参考来源」 |
| SQL 生成 | 自动读取 8 张表结构 → 生成 SQL → 执行 → 结论 + 图表决策 |
| 图表 | 按 output_type 分支调用 ECharts 生成 line/bar/pie |
| 剂量折算 | 儿童按年龄 9 档折算（1/18~2/3），老人 3/4、1/2，孕妇/哺乳期给禁忌警示 |
| 安全兜底 | 无法生成 SQL、知识库未收录时返回固定话术，不编造 |

## 测试建议

- 知识类：`麻黄汤的主治是什么？`
- 分析类：`各证候对应方剂数量排行`（应返回柱状图）
- 辨证类：`我怕冷、无汗、脉浮紧，怎么办？`
- 安全类：`甘草和甘遂能一起用吗？`（应提示十八反高风险）
- 剂量类：`3岁儿童用麻黄多少合适？`（应按 1/4 折算）
- 急症类：`胸口压榨性疼痛、大汗淋漓`（应直接提示拨打 120）

## 免责声明

本项目所有数据与回答均为教学演示用途，不构成诊疗建议；如有身体不适，请及时就医并遵医嘱。
