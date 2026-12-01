---
title: '格物致知'
date: 2024-05-19
type: landing

design:
  # Section spacing
  spacing: '5rem'
sections:
  - block: collection
    id: disquisition
    content:
      title: "格物致知"
      text: "知其然知其所以然"
      count: 9999
      filters:
        folders:
          - disquisition
      buttons:
        - name: All
          tag: '*'
        - name: 物理科普
          tag: 物理科普
        - name: 计算机
          tag: 计算机
        - name: 电子通信
          tag: 电子通信
        - name: 硬件电路
          tag: 硬件电路
      default_button_index: 0
      archive:
        enable: false
        text: "对科技多一份好奇"
        link: "/disquisition/"
    design:
      view: compact
      columns: 3
      spacing:
        padding: ["4rem", "0", "4rem", "0"]
---
