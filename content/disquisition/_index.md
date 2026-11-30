---
title: ''
date: 2024-05-19
type: landing

design:
  # Section spacing
  spacing: '5rem'
sections:
  - block: portfolio
    id: disquisition
    content:
      title: "好奇科技"
      subtitle: "知其然知其所以然"
      count: 9999
      filters:
        folders:
          - disquisition
      buttons:
        - name: All
          tag: '*'
        - name: 物理科普
          tag: science
        - name: 计算机
          tag: computer
        - name: 电子通信
          tag: communication
        - name: 硬件电路
          tag: hardware
      default_button_index: 0
      # Archive link auto-shown if more projects exist than 'count' above
      archive:
        enable: false  # Set to faese to explicitly hide
        text: "对科技多一份好奇"  # Customize text
        link: "/disquisition/"  # Custom URL
    design:
      columns: 3
      spacing:
        padding: ["4rem", "0", "4rem", "0"]
---
