# CHANGELOG

## 最终合包

- 加入44页用户原始AI对话PDF、页码索引、完整D8、约200分钟个人日志、任务书原文、逐项核对及现场/Issue模板。
- 以原件补点名01/02/11、新课05、多选6/6和简答8/10；运行结果按本人安排现场展示。
- 业务代码、SQL、测试、构建资源、启动器与旧日志不变；未重跑业务测试、写云端或推送GitHub。
- 原件/源码/链接/归档/Git bundle/ZIP校验见evidence/最终包核对结果.json。


## v5 - 用户反馈收口与完整成果重交付

- 更新README、D5—D8、当前未完成项、待本人记录、运行说明和用例索引；已完成登录等改为用户反馈成功，不扩大严格边界。
- 新增最新成果与剩余任务.md、用户实测反馈记录-v5.md，收录原ClassFlow-OneClick.cmd。
- 业务源码、DDL、测试、构建页面和旧日志逐字节保留；未重跑业务测试。
- 核验：v4包与旧目录一致，一键启动器5项资源与site一致；文档链接、清单、旧样例及ZIP完整性检查见package-v5-checks.json。
- 未推送GitHub或发布Issue，未生成虚构现场、工时或原始对话。


## v4 - 独立Supabase项目公开配置与本机启动入口

- site/config.js切换live，使用用户提供的项目地址及publishable key；无敏感密钥。
- 新增start-classflow.cmd和先读我-在线登录.md；服务仅绑定本机，复用已构建资源，未改业务源码。启动脚本在用户Windows待验证。
- 用户反馈初始化SQL成功、13表RLS为true、GitHub提供方与返回地址已保存；这些是用户报告，不冒充技术人员远程核验。真实首次OAuth、首管理员及师生同步待完成。


## v3 - 文档与证据整理

- README、D2—D8与使用说明：同步课后反馈追踪、31节点/30叶子口径，明确未验证范围；D4将标准答案表与本人提交记录区分。D1本轮保留原文。
- evidence/verification.json：最新结果指向完整tests-v2.txt，旧27节点保留为历史。
- evidence/用例证据索引.md、evidence/README.md：TC01—TC28逐项映射至测试名称/日志行或浏览器摘要。
- 待本人补充记录.md：集中现场、工时、原始AI附件、身份与最终提交缺口，提供空白记录模板。
- 业务实现、DDL、测试源码、构建脚本及离线演示与v2逐字节一致，未运行新业务测试，未上传GitHub。文件核对结果见evidence/交付核对结果.json。


## 0.1.1 - 课后历史反馈

- src/feedback.js：按本人班级、本人答卷显示最终答案、标准或参考答案、逐项得分与教师评语，区分零分/待评分/未作答。
- src/main.js、site/workbench.css：增加历史反馈与返回入口，按课堂折叠题目，保留展开状态；当前课堂共用反馈内容。
- tests/feedback.test.mjs：4项新增检查；完整本地回归31节点通过、0失败。浏览器已走通一次修改至结束整课后的4/4分查看。
- 真实Supabase、OAuth、现场记录及原始AI导出状态不变。证据见evidence/history-feedback-v2.md。


## 0.1.0 - 本地实现与待接入版本

| 改动文件 | 原因/结果 | 验证 |
| --- | --- | --- |
| src/core.js、src/demo.js | 实现公平点名、跨课累计、一次修改、透明评分的本地演示 | 核心规则与固定评分样例自动化 |
| src/live.js | 官方SDK的GitHub OAuth PKCE、RPC状态与操作适配 | 语法/构建；真实OAuth尚未执行 |
| supabase/migrations/001_classflow.sql | 13张表、事务、RLS、答案/成绩隔离、审批及评分 | PGlite执行同份DDL和真实角色测试 |
| src/main.js、site/workbench.css | 白底蓝色；教师班级列表和左侧导航；学生当前课堂 | 浏览器点名/答题/修改/反馈/批改，375px容器检查 |
| site/classflow.js | 保留原型入口并转独立工作台，移除硬编码上传目标，默认演示不执行外部上传 | node --check；旧考勤/弹幕/练习面板检查 |
| site/classflow-cloud.js | 无教师生产配置的离线兼容接口 | 语法检查；不声称旧WorkBuddy真实云端通过 |
| src/archive.js、scripts/archive.mjs | 脱敏快照、文本拆分和SHA256清单 | 自动化身份字段检查、实际归档输出 |
| scripts/build.mjs、package-lock.json | 本地打包依赖与可离线演示文件 | npm run build通过 |

执行命令及逐项结果以evidence中的最终原始输出为准。本记录没有伪造云端部署、人工时间或课堂验收。


离线单文件构建追加修复：保留第三方源代码中的字面美元替换模式，避免HTML损坏；新增tests/build.test.mjs验证3段完整脚本可解析且不依赖外部脚本/CSS。
