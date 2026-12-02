---
title: 赠人玫瑰，手有余香
summary: ''
date: 2026-01-05
type: landing

design:
  # Default section spacing
  spacing: '0'

sections:
  # Developer Hero - Gradient background with name, role, social, and CTAs
  - block: cta-card
    content:
      title: 赠人玫瑰，手留余香
      text: |
          <strong>「始于四十」是我以热爱为笔、以真诚为墨，搭建的一方小小天地。从每一篇文字的打磨、每一处内容的更新，每一段视频的记录，都以无数细碎的时光为原料，只为给自己和同路人提供一处可停留、可共鸣、可汲取力量的角落。<br><br>
          若你曾在这里读过一段治愈的文字，获得过一丝前行的启发，或是感受到一份久违的平静，觉得这份陪伴与分享对你有所裨益，不妨「赠人玫瑰」，用一份心意，陪我继续走下去。你的每一份善意，无需厚重，点滴即可——它可能变成一杯深夜写作时的咖啡，一包静待绽放的花种，一本滋养心灵的好书。<br><br>
          所有捐助皆出自愿，不攀不比，不催不扰。于我而言，这不仅是物质的支撑，更是一份懂得与认可，是让我继续以笔墨传温暖、以书香润人心、以脚步量大地的底气。赠人玫瑰，手有余香。愿这份善意在「始于四十」历久相传。<br><br>
          </strong>
          可以使用支付宝，也可以用微信：

          <style>
          .support-qr { display:flex; flex-wrap:wrap; justify-content:center; gap:1.25rem; margin-top:1.75rem; }
          .support-qr .qr-cell { flex:1 1 190px; max-width:230px; }
          .support-qr .qr-cell p { margin:0 !important; display:flex; }
          .support-qr figure { margin:0; width:100%; padding:18px 18px 14px; background:#fff; border:1px solid rgba(15,23,42,.08); border-radius:18px; box-shadow:0 12px 32px rgba(15,23,42,.12); }
          .support-qr figure > div { padding:0 !important; }
          .support-qr figure > div > div { width:100% !important; max-width:none !important; }
          .support-qr figure img { display:block; width:100% !important; max-width:190px !important; height:auto !important; margin:0 auto; }
          .support-qr figcaption { margin-top:.75rem; color:#0f172a; font-size:.875rem; font-weight:600; letter-spacing:.02em; text-align:center; }
          .support-qr figcaption::before { content:""; display:inline-block; width:.5rem; height:.5rem; margin-right:.45rem; border-radius:9999px; vertical-align:.05em; background:#1677ff; }
          .support-qr .qr-cell:nth-child(2) figcaption::before { background:#07c160; }
          </style>

          <div class="support-qr">

          <div class="qr-cell">

          ![支付宝](alipay.png "支付宝")

          </div>

          <div class="qr-cell">

          ![微信支付](wechat.png "微信支付")

          </div>

          </div>
    design:
      card:
        # Card background color (CSS class)
        css_class: 'bg-primary-100 dark:bg-primary-900 text-left'
        css_style: ''

  - block: cta-image-paragraph
    id: solutions
    content:
      items:
        - title: 无用之用亦有大用
          text: 人皆知有用之用，而莫知无用之用也
          feature_icon: check
          features:
            - 以手造物，一雕一琢，于木纹年轮间，感受时光的痕迹。
            - 墨色流转，心随笔行，在黑白方格之间，寻一份从容安宁。
            - 读千古风月，写人间清欢，于文字里安放岁月和迷茫。
            - 浇水培土，赏花看叶，在草木间，养一份悠然心境。
            - 用心发现，用镜头记录，让每一刻温柔，都成为永恒。
          # Upload image to `assets/media/` and reference the filename here
          image: hobby.png
          button:
            text: 时间可以"浪费"在这里
            url: /hobby/
        - title: 知其然知其所以然
          text: 以理性为帆，以好奇为桨，在科普的旅程中，拆解未知、沉淀知识，读懂万物运行的规律，永葆对世界的热忱与求真之心，让每一次探索，都成为成长的力量。
          feature_icon: bolt
          features:
            - 在未知与已知之间，保持永远的好奇与追求。
            - 从 0 与 1 开始，构建逻辑与秩序，理解这个数字时代。
            - 在逻辑的世界里，训练最纯粹的脑力。
            - 读懂信号如何穿越时空，抵达每一个角落。
            - 在噪声与信号之间，提取世界的真相。
          image: science.png
          button:
            text: 借我一双慧眼吧，睁眼看世界
            url: /disquisition/
        - title: 推演中见宏大
          text: 不为应试，只为求真。在数字与定理中，锻炼思维，涵养心性，探寻万物背后的秩序与智慧。
          feature_icon: check
          features:
            - 用有序的结构，描述万物的变化与时空。
            - 于动静之间，读懂世界运行的底层规律。
            - 从点线面开始，构建严谨而优雅的理性大厦。
            - 在不确定中，寻找确定性的规律与智慧。
          # Upload image to `assets/media/` and reference the filename here
          image: math.jpg
          button:
            text: 进入数学天地
            url: /math/
        - title: 勤奋阅读，笔耕不辍。念念不忘，必有回响
          text: 毛姆说：阅读是一座随身携带的避难所。阅读，是与世界对话，与自我和解的修行。以书为友，可明心见性、可增长见闻、可滋养身心，在字里行间，遇见更通透的自己。
          feature_icon: bolt
          features:
            - 一页史书，千年沧桑。回望过往兴衰，品读朝代更迭，从历史的尘埃中汲取智慧，以史为鉴，知兴替、明得失、懂敬畏。
            - 叩问本质，探寻真理。在哲学思辨中解构世界，在沉思中安顿心灵，以哲学为灯，照亮迷茫，读懂存在的意义与人生的底色。
            - 向内探索，与自己温柔相拥。心理学读懂情绪的密码，解锁心灵的桎梏，在自我觉察中接纳不完美，收获从容与力量。
            - 洞察社会肌理，读懂人间百态。看见时代的脉搏，理解群体的选择，在纷繁复杂的世界中，保持清醒与独立的判断。
            - 身心同修，方得长久。学习健康知识，养成良好习惯，善待自己的身体与心灵，方能不负岁月，见证复利奇迹。
          # Upload image to `assets/media/` and reference the filename here
          image: reading.png
          button:
            text: 来，一起看书
            url: /read/
        - title: 海到无边天作岸，山登绝顶我为峰
          text: 脚步所至，皆为风景；步履不停，皆是修行。
          feature_icon: check
          features:
            - 不疾不徐，与自己对话。褪去浮躁、沉淀心性，让慢跑成为日常，把平凡日子跑出专属节奏。
            - 踏遍山河，远离喧嚣。用双脚丈量土地，在徒步中感受自然，收获前行的力量。
            - 向上攀登，不负时光。一步一阶，抵达顶峰，在山河俯瞰间，仰观宇宙之大，俯察品类之盛。
            - 以耐力赴征程，以热爱抵远方。马拉松赛道之上，每一步坚持，都是对自我的超越与致敬。
          # Upload image to `assets/media/` and reference the filename here
          image: sport2.png
          button:
            text: 走，去户外
            url: /move/
        - title: 工欲善其事必先利其器
          text: 大巧不工，重剑无锋
          feature_icon: bolt
          features:
            - Emacs： 古老的数字瑞士军刀。自定义专属工作流，兼顾高效与自由，让每一次操作，都贴合心意。
            - Org： 串联思绪，沉淀智慧。构建专属知网，汇聚零散灵感，让思考有迹可循。
            - 徒步：伴行山河，保驾护航。以专业护行，赴山海之约，让每一次徒步，都安心且从容。
            - 木工：一刨一凿，一刀一锯，皆是匠心所在。
          image: tool.png
          button:
            text: 瞧瞧我的“军火库”
            url: /tool/
---
