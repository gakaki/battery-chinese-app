# 蓝牙电池助手恢复说明

## 结论

原始目录 `wx10a37011c080953f_unpacked/` 不是 GBK/UTF-8 中文乱码，而是微信小程序/uni-app 打包后的运行产物。文本文件本身是有效 UTF-8，中文字符串可读；“乱码感”主要来自 `app-service.js`、`page-frame.html` 里的 webpack 与 WXML/WXSS 编译代码。

## 已恢复内容

- 恢复工程目录：`restored_miniprogram/wx10a37011c080953f/`
- 已拆分 JS：`app.js`、`common/*.js`、`pages/**/*.js`、`components/**/*.js`
- 已恢复 JSON：`app.json`、页面 JSON、组件 JSON、`project.config.json`
- 已恢复 WXSS：`app.wxss`、页面 WXSS、组件 WXSS、uni_modules WXSS
- 已手工重建关键 WXML：
  - `pages/index/index.wxml`：蓝牙列表页，对齐截图首屏
  - `colorui/components/cu-custom.wxml`：自定义导航栏
  - `pages/index/device.wxml`、`record.wxml`、`report.wxml`、`login.wxml`
  - 常用组件 WXML 兜底
- 自动反编译失败时留下的诊断文件已移到：`restored_miniprogram/recovery_artifacts/wxml-ori-js/`

## 校验结果

- `restored_miniprogram/wx10a37011c080953f/**/*.json`：全部可解析
- `restored_miniprogram/wx10a37011c080953f/**/*.js`：`node --check` 语法检查通过
- 浏览器预览页：`preview/index.html`
- 预览截图：`preview/preview-screenshot.png`

## 运行方式

### 浏览器预览

当前预览服务使用：

```bash
python3 -m http.server 8789 --directory preview
```

打开：

```text
http://localhost:8789
```

### 微信开发者工具

如果本机安装微信开发者工具，可导入：

```text
restored_miniprogram/wx10a37011c080953f
```

AppID：

```text
wx10a37011c080953f
```

首屏页面：

```text
pages/index/index
```

## 限制

WXML 自动反编译工具只成功恢复了少量页面，其它页面由可运行兜底模板和截图首屏重建组成。后续如果要完整恢复业务交互，应优先逐页对照 `page-frame.html`、已拆分的 `pages/**/*.js` 和截图继续精修 WXML。
