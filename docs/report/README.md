# 实验报告（《智能机器人技术》实验一「机器人避障」）

华南理工大学课程实验报告，LaTeX 源码与编译产物。内容基于本仓库代码、答辩 PPT（`docs/ppt/`）与 `backend/exports/` 的批量实验导出数据撰写，数据口径与 `fb4dfba` / `e392819` 版本导出的 CSV 逐位核对过。

## 文件结构

```text
docs/report/
├── main.tex          # 主文件：preamble + 封面 + longtable 报告框（\input 各节）
├── main.pdf          # 编译产物（29 页）
├── build.ps1         # Windows 本地编译脚本（xelatex 两遍）
├── sections/         # 14 个章节片段（s01-aims … s14-summary）
└── figures/          # TikZ 插图片段（fig-*.tex）+ 截图（image4/8/10.png）
```

## 编译

需要 **XeLaTeX**（推荐 TeX Live 2023+ 或 MiKTeX 25+，需 `ctex`、`tikz`、`longtable`、`booktabs`、`caption` 等常用宏包）：

```sh
xelatex -interaction=nonstopmode main.tex   # 跑两遍以解析交叉引用
xelatex -interaction=nonstopmode main.tex
```

或 Windows 下直接运行 `powershell -File build.ps1`。也可以把整个 `report/` 目录上传 [Overleaf](https://www.overleaf.com)，编译器选 **XeLaTeX**。

## 章节与模板的对应

按课程实验报告模板排版（封面 → 实验概述【实验目的及要求】【实验环境】→ 实验内容【实验过程：一、实验步骤 / 二、实验数据 / 三、实验主要过程】→ 小结 → 指导教师评语及成绩），主体为全宽 `longtable` 边框表格，跨页自动续框。

## 实验数据复现

报告「二、实验数据」的全部数字来自后端批量实验导出，可用以下命令复现（种子 1–5）：

```sh
curl -X POST http://127.0.0.1:8000/api/experiments/batch \
  -H "Content-Type: application/json" \
  -d '{"scenario_id": "static-slalom", "algorithms": ["astar", "apf", "hybrid"], "seeds": [1, 2, 3, 4, 5]}'
```

六个场景逐一运行后，`backend/exports/{场景}_{时间戳}/runs.csv` 与报告表 2–表 7 对应。
