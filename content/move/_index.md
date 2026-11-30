---
title: ''
date: 2024-05-19
type: landing

design:
  # Section spacing
  spacing: '5rem'
sections:
  - block: collection
    id: move
    content:
      title: "行万里路"
      subtitle: "逐光晨跑于西子湖畔"
      count: 99999
      filters:
        folders:
          - move
      buttons:
        - name: All
          tag: '*'
        - name: 慢跑
          tag: run
        - name: 科学运动
          tag: sport
        - name: 健康饮食
          tag: nutrition
        - name: 马拉松
          tag: marathon
      default_button_index: 0
      # Archive link auto-shown if more projects exist than 'count' above
      archive:
         enable: false  # Set to false to explicitly hide
         text: "燃烧更多卡路里"  # Customize text
         link: "/move/"  # Custom URL
    design:
      view: compact
      columns: 3
      spacing:
        padding: ["4rem", "0", "4rem", "0"]
---
