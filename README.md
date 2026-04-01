# Binance USDT永续合约监控系统 v10

一个功能全面的实时合约监控平台，支持多维度异动检测、信号强度评分、Funding Rate可视化、真实历史K线回测、Web配置界面和Docker一键部署。

## 主要功能

- 实时WebSocket监控（价格、成交量、Funding Rate）
- 多维度指标：Open Interest、Long/Short Ratio（散户+大户）、Taker Buy/Sell Volume
- 智能信号强度评分（0-100分）+ 可配置过滤规则
- 异动时自动生成Funding Rate图表（PNG + HTML）
- 真实历史K线回测（精确盈亏、夏普比率、最大回撤等）
- Streamlit Web仪表盘（历史记录、统计分析、回测中心、配置管理）
- 多渠道推送（Telegram、Discord、Slack、企业微信）
- 每日自动统计报告（含PDF导出）
- 支持SQLite / PostgreSQL
- Docker一键部署

## 项目结构
binance-monitor-v10

├── binance_ws_monitor_v10.py     # 主监控脚本

├── dashboard.py                  # Streamlit仪表盘

├── docker-compose.yml            # Docker部署配置

├── Dockerfile                    # Docker构建文件

├── requirements.txt              # 依赖列表

├── .env.example                  # 环境变量模板

├── config.json                   # 配置（Dashboard可修改）

├── alerts.db                     # SQLite数据库（自动生成）

└── alerts_data/                  # Funding图表存储目录


## 快速启动（推荐使用Docker）

1. 克隆或创建项目

mkdir binance-monitor-v10 && cd binance-monitor-v10
# 把所有文件复制到此文件夹
2. 配置环境变量

cp .env.example .env
# 编辑 .env 文件，填入你的 Telegram / Discord 等 Token
3. 一键启动（Docker）

docker-compose up -d --build

4. 访问界面Dashboard：http://localhost:8501
PostgreSQL：端口 5432（用户: postgres，密码: postgres123）

本地运行（不使用Docker）

pip install -r requirements.txt
python binance_ws_monitor_v10.py          # 启动监控
streamlit run dashboard.py                # 启动仪表盘

配置说明在 Dashboard → 配置管理 页面可以直接修改监控币种、信号强度阈值等，无需重启代码。
修改后点击“保存配置”，然后重启主监控脚本即可生效。

注意事项高风险提醒：本系统仅供学习和辅助决策，合约交易风险极高，请严格风控。
所有止盈止损和回测结果仅供参考。
建议先用小仓位测试，积累一定历史数据后再依赖回测结果。
Docker部署时，数据库数据会持久化在 postgres_data 卷中。

后续升级方向自动交易执行（连接Binance API下单）
AI信号解读
更多推送渠道
高级回测框架（多策略对比）

系统作者：基于用户需求迭代开发
版本：v10（2026年最终稳定版）祝交易顺利，风险控制第一！

