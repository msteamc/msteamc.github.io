---
# Leave the homepage title empty to use the site title
title: ''
summary: ''
date: 2026-01-05
type: landing

design:
  # Default section spacing
  spacing: '0'

sections:
  # Developer Hero - Gradient background with name, role, social, and CTAs
  - block: dev-hero
    id: hero
    content:
      username: me
      greeting: "嗨，你好！这里的一切"
      show_status: true
      show_scroll_indicator: false
      typewriter:
        enable: true
        prefix: "四十岁后，好戏连台："
        strings:
          - "逐光晨跑在西子湖畔" #跑步
          - "游目骋怀于青山绿水" #爬山
          - "培芳赏翠于闲窗静处" #花草
          - "执刀琢木于方寸案头" #雕刻
          - "执镜留光于晨昏人间" #摄影
          - "探微寻理于数理乾坤" #数学
          - "探知求索于科技潮头" #科技
          - "传书习字于砚田方寸" #书法
          - "读万卷书且行万里路" #书法
        type_speed: 200
        delete_speed: 100
        pause_time: 2500
      cta_buttons:
        - text: 瞧! 我做的
          url: "#hobby"
          icon: arrow-down
        - text: 鸿雁飞书
          url: "#contact"
          icon: envelope
        - text: 赠人玫瑰
          url: "support"
          icon: 💝
    design:
      style: centered
      avatar_shape: circle
      animations: true
      # background:
      #  color:
      #    light: "#fafafa"
      #    dark: "#0a0a0f"
      spacing:
        padding: ["6rem", "0", "4rem", "0"]
  # Filterable Portfolio - Alpine.js powered project filtering

  - block: portfolio
    id: hobby
    content:
      title: "闲情逸致"
      subtitle: "无用之用亦有大用"
      count: 6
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
      archive:
        enable: true  # Set to false to explicitly hide
        text: "生命不息折腾不止"  # Customize text
        link: "/hobby/"  # Custom URL
    design:
      columns: 3
      spacing:
        padding: ["4rem", "0", "4rem", "0"]

  - block: portfolio
    id: disquisition
    content:
      title: "格物致知"
      subtitle: "知其然知其所以然"
      count: 6
      filters:
        folders:
          - science
      buttons:
        - name: All
          tag: '*'
        - name: 物理
          tag: physics
        - name: 计算机
          tag: computer
        - name: 信奥
          tag: IOI
        - name: 无线通信
          tag: communication
        - name: 信息论
          tag: information
        - name: 信号处理
          tag: signal
        - name: 信道编码
          tag: channel
        - name: 哲学思辨
          tag: philosophy
        - name: 心理学
          tag: pschology
        - name: 社会学
          tag: society
        - name: 经济学
          tag: economy
        - name: 人工智能
          tag: ai
        - name: 化学
          tag:  chemistry
        - name: 博弈论
          tag:  game
        - name: 政治经济学
          tag:  politics
      default_button_index: 0
      # Archive link auto-shown if more projects exist than 'count' above
      archive:
        enable: true  # Set to false to explicitly hide
        text: "我想多看看这个世界"  # Customize text
        link: "/disquisition/"  # Custom URL
    design:
      columns: 3
      spacing:
        padding: ["4rem", "0", "4rem", "0"]

  - block: portfolio
    id: math
    content:
      title: "数韵天成"
      subtitle: "推演中见宏大"
      count: 6
      filters:
        folders:
          - math
      buttons:
        - name: All
          tag: '*'
        - name: 奥数
          tag: IMO
        - name: 线性代数
          tag: LA
        - name: 微积分
          tag: calculus
        - name: 几何
          tag: geometry
        - name: 概率统计
          tag: probability
        - name: 抽象代数
          tag: AL
      default_button_index: 0
      # Archive link auto-shown if more projects exist than 'count' above
      archive:
        enable: true  # Set to false to explicitly hide
        text: "数学，世界的语言"  # Customize text
        link: "/math/"  # Custom URL
    design:
      columns: 3
      spacing:
        padding: ["4rem", "0", "4rem", "0"]

  # blog:笔耕不辍
  - block: portfolio
    id: read
    content:
      title: 读万卷书
      subtitle: "勤奋阅读，笔耕不辍。念念不忘，必有回响"
      text: ''
      filters:
        folders:
          - read
        exclude_featured: false
      count: 6
      buttons:
        - name: All
          tag: '*'
        - name: 文学
          tag: literature
        - name: 历史
          tag: history
        - name: 哲学
          tag: philosophy
        - name: 心理学
          tag: pschology
        - name: 社会
          tag: society
        - name: 人物传记
          tag: biography
        - name: 财富
          tag: wealth
        - name: 健康
          tag: health
        - name: 运动
          tag: sport
      order: desc
      archive:
        enable: true  # Set to false to explicitly hide
        text: "来，一起读书"  # Customize text
        link: "/read/"  # Custom URL

    design:
      view: masonry #card,showcase,list,article-grid,masonry
      columns: 3
      spacing:
        padding: ["4rem", "0", "4rem", "0"]

  - block: portfolio
    id: move
    content:
      title: "行万里路"
      subtitle: "海到无边天作岸，山登绝顶我为峰"
      count: 6
      filters:
        folders:
          - move
      buttons:
        - name: All
          tag: '*'
        - name: 慢跑
          tag: run
        - name: 徒步
          tag: hike
        - name: 爬山
          tag: mountain
        - name: 马拉松
          tag: marathon
      default_button_index: 0
      # Archive link auto-shown if more projects exist than 'count' above
      archive:
         enable: true  # Set to false to explicitly hide
         text: "走，去户外"  # Customize text
         link: "/move/"  # Custom URL
    design:
      columns: 3
      spacing:
        padding: ["4rem", "0", "4rem", "0"]


  # 利器
  - block: portfolio
    id: tool
    content:
      title: 器利事成
      subtitle: "工欲善其事必先利其器，趁手工具技巧总结"
      text: ''
      filters:
        folders:
          - tool
      count: 6
      buttons:
        - name: All
          tag: '*'
        - name: Emacs
          tag: emacs
        - name: MacOS
          tag: mac
        - name: Org Roam
          tag: roam
        - name: Emacs Org
          tag: org
        - name: 刻刀
          tag: knife
        - name: 摄影装备
          tag: camera
        - name: 徒步装备
          tag: trek
      default_button_index: 0
      # Archive link auto-shown if more projects exist than 'count' above
      archive:
         enable: true  # Set to false to explicitly hide
         text: "大巧不工，重剑无锋"  # Customize text
         link: "/tool/"  # Custom URL
    design:
      columns: 3
      spacing:
        padding: ["4rem", "0", "4rem", "0"]

  # Contact Section
  - block: contact-info
    id: contact
    content:
      title: 鸿雁飞书
      subtitle: "乐意收到你的消息"
      text: |-
        轻留墨语，岁岁相和；晤言一席，言无不尽。
      email: shiyu40th@gmail.com
      autolink: true
    design:
      columns: '1'
      spacing:
        padding: ["4rem", "0", "4rem", "0"]
---
