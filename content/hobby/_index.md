---
title: '闲情逸致'
date: 2024-05-19
type: landing

design:
  # Section spacing
  spacing: '5rem'

# Page sections
sections:
  - block: portfolio
    id: hobby
    content:
      title: "闲情逸致"
      subtitle: "无用之用亦有大用"
      count: 999
      filters:
        folders:
          - hobby
      buttons:
        - name: All
          tag: '*'
        - name: 木工手作
          tag: woodcraft
        - name: 舞文弄墨
          tag: calligraphy
        - name: 诗词曲赋
          tag: poem
        - name: 莳花弄草
          tag: garden
        - name: 光影瞬间
          tag: photo
        - name: 烟火清欢
          tag: food
      default_button_index: 0
      # Archive link auto-shown if more projects exist than 'count' above
      # archive:
      #   enable: false  # Set to false to explicitly hide
      #   text: "Browse All"  # Customize text
      #   link: "/work/"  # Custom URL
    design:
      columns: 3
      spacing:
        padding: ["4rem", "0", "4rem", "0"]
---
