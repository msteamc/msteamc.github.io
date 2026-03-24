---
title: ''
date: 2024-05-19
type: landing

design:
  # Section spacing
  spacing: '5rem'

# Page sections
sections:
  - block: portfolio
    id: math
    content:
      title: "数理寻踪"
      subtitle: "推演中见宏大"
      count: 99999
      filters:
        folders:
          - math
      buttons:
        - name: All
          tag: '*'
        - name: 奥数
          tag: OM
        - name: 线性代数
          tag: LA
        - name: 微积分
          tag: calculus
        - name: 几何原本
          tag: geometry
        - name: 概率统计
          tag: probability
        - name: 抽象代数
          tag: AL
      default_button_index: 0
      # Archive link auto-shown if more projects exist than 'count' above
    design:
      view: article-grid
      columns: 3
      spacing:
        padding: ["4rem", "0", "4rem", "0"]
---
