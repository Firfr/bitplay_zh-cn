BitPlay 是一个使用 Go 构建的 Web 应用程序，允许您直接从浏览器中的种子流式传输视频内容。它具有简洁的 Web UI，支持 SOCKS5 代理，并与 Prowlarr 和 Jackett 集成以实现无缝种子搜索。
- 直接 Torrent 流： 直接从磁力链接或 torrent 文件流式传输视频文件，而无需先完全下载它们。
- 基于 Web 的用户界面： 通过用户友好的 Web 界面访问和控制 BitPlay。
- Prowlarr 集成： 连接到您的 Prowlarr 实例，直接在 BitPlay 中搜索您配置的索引器。
- Jackett 集成： 作为备选搜索提供程序连接到您的 Jackett 实例。
- 即时字幕转换： 将 SRT 字幕转换为 VTT 格式以实现浏览器兼容性。
- 会话管理： 处理多个 torrent 会话并清理不活动的会话。

## 汉化&修改

当前制作镜像版本(或截止更新日期)：1.0.0

首先感谢原作者的开源。[原项目地址](https://github.com/aculix/bitplay)  
原项目没有中文，我制作了汉化的docker镜像

具体汉化了那些内容，请参考[翻译说明](./翻译说明.md)。

只做了汉化和简单修改，有问题，请到原作者仓库处反馈。

欢迎关注我B站账号 [秦曱凧](https://space.bilibili.com/17547201) (读作 qín yuē zhēng)  

有需要帮忙部署这个项目的朋友,一杯奶茶,即可程远程帮你部署，需要可联系。  
微信号 `E-0_0-`  
闲鱼搜索用户 `明月人间`  
或者邮箱 `firfe163@163.com`  
如果这个项目有帮到你。欢迎start。

有其他的项目的汉化需求，欢迎提issue。或其他方式联系通知。

### 镜像

从阿里云或华为云镜像仓库拉取镜像，注意填写镜像标签，镜像仓库中没有`latest`标签

容器内部端口`3347`。

```bash
swr.cn-north-4.myhuaweicloud.com/firfe/bitplay:1.0.0
```

### docker run 命令部署

```bash
docker run -d \
--name bitplay \
--network bridge \
--restart always \
--log-opt max-size=1m \
--log-opt max-file=1 \
-p 3347:3347 \
-v ./config:/app/config \
swr.cn-north-4.myhuaweicloud.com/firfe/bitplay:1.0.0
```

### compose 文件部署 👍推荐

```yaml
#version: '3'
name: bitplay
services:
  bitplay:
    container_name: bitplay
    image: swr.cn-north-4.myhuaweicloud.com/firfe/bitplay:1.0.0
    network_mode: bridge
    restart: always
    logging:
      options:
        max-size: 1m
        max-file: '1'
    ports:
      - 3347:3347
    volumes:
      - ./config:/app/config 
```

### 效果截图

| ![设置](图片/设置.png) | ![播放](图片/播放.png) |
|-|-|
