# IconMorph

iOS 越狱插件 - 主屏图标动态效果

## 功能
- 呼吸灯效果：可开关，支持强度、速度调节
- 毛玻璃效果：可开关，支持模糊半径调节
- 图标圆角自定义
- PreferenceLoader 面板 + 自定义滑条
- 支持 Rootless / Roothide

## 编译
```bash
THEOS_PACKAGE_SCHEME=rootless make package
```

## 工程结构
- `Hooks/AxsIconMorphMain.xm` 主 Hook
- `Sources/AxsIconMorphConfig.{h,m}` 配置读取
- `AxsIconMorphPrefs/` PreferenceLoader 面板

生成自 axs-ios-tweaks skill，命名遵循 AxsIconMorph 前缀。
