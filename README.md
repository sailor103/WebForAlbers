# 中国省份地图 - Albers投影

这是一个使用OpenLayers v9创建的中国省份地图可视化程序，**真正实现了自定义Albers等面积投影**来展示中国各省份的边界。

## 🎯 核心特性

- 🗺️ **真正的自定义投影**: 基于albers_projection.wkt文件实现Albers等面积投影
- 📐 **精确的坐标转换**: 使用数学公式将WGS84坐标转换为Albers投影坐标
- 🎨 **美观的可视化**: 不同省份使用不同颜色进行区分
- 🖱️ **丰富的交互**: 鼠标悬停高亮、点击显示信息
- 📱 **响应式设计**: 适配不同屏幕尺寸
- ✅ **完整测试**: 提供测试页面验证所有功能

## 📊 投影实现

### Albers投影参数

根据`albers_projection.wkt`文件，程序实现了以下投影参数：

- **投影类型**: Albers等面积圆锥投影
- **中央经线**: 105°E
- **第一标准纬线**: 25°N
- **第二标准纬线**: 47°N
- **原点纬度**: 30°N
- **椭球体**: WGS84

### 坐标转换算法

程序实现了完整的Albers投影数学公式：

```javascript
// 投影常数计算
const n = (Math.sin(phi1) + Math.sin(phi2)) / 2;
const C = Math.cos(phi1) * Math.cos(phi1) + 2 * n * Math.sin(phi1);
const rho0 = a * Math.sqrt(C - 2 * n * Math.sin(phi0)) / n;

// 坐标转换
const rho = a * Math.sqrt(C - 2 * n * Math.sin(phi)) / n;
const theta = n * (lambda - lambda0);
const x = x0 + rho * Math.sin(theta);
const y = y0 + rho0 - rho * Math.cos(theta);
```

## 📁 文件结构

```
ShowAlbersInMap/
├── index.html              # 主程序文件（使用自定义Albers投影）
├── index2.html             # Leaflet版本（使用Proj4js）
├── test.html              # 测试页面（验证投影实现）
├── demo.html              # Demo页面（简化版本）
├── demo2.html             # Demo2页面（红色样式版本）
├── province.geojson        # 中国省份地理数据
├── albers_projection.wkt   # 投影定义文件
├── start.sh               # Linux/Mac启动脚本
├── start.bat              # Windows启动脚本
└── README.md              # 说明文档
```

## 🚀 快速开始

### 方法1: 使用启动脚本

**Linux/Mac:**
```bash
chmod +x start.sh
./start.sh
```

**Windows:**
```cmd
start.bat
```

### 方法2: 手动启动

```bash
# 使用Python 3
python3 -m http.server 8000

# 使用Python 2
python -m SimpleHTTPServer 8000

# 使用Node.js
npx http-server

# 使用PHP
php -S localhost:8000
```

### 访问页面

- **主页面**: http://localhost:8000/index.html
- **测试页面**: http://localhost:8000/test.html
- **Demo页面**: http://localhost:8000/demo.html
- **Demo2页面**: http://localhost:8000/demo2.html
- **Leaflet版本**: http://localhost:8000/index2.html

## 🎮 交互操作

- **鼠标悬停**: 高亮显示省份并显示详细信息
- **点击**: 显示省份名称
- **缩放**: 使用鼠标滚轮或地图控件进行缩放
- **平移**: 拖拽地图进行平移

## 🔧 技术实现

### 技术栈对比

| 文件 | 技术栈 | 投影实现 | 特点 |
|------|--------|----------|------|
| `index.html` | OpenLayers v9 | 自定义JavaScript算法 | 完全自定义投影，无外部依赖 |
| `index2.html` | Leaflet v1.9.4 + Proj4js | Proj4js库 | 使用成熟的投影库，功能丰富 |
| `demo.html` | OpenLayers v9 | 自定义JavaScript算法 | 简化版本，快速演示 |
| `demo2.html` | OpenLayers v9 | 自定义JavaScript算法 | 红色样式版本 |

### 核心技术栈

- **OpenLayers v9**: 开源地图库（主版本）
- **Leaflet v1.9.4**: 轻量级地图库（Leaflet版本）
- **Proj4js**: 投影转换库（Leaflet版本）
- **HTML5/CSS3**: 页面结构和样式
- **JavaScript ES6+**: 交互逻辑和投影计算
- **GeoJSON**: 地理数据格式
- **WKT**: 投影参数定义

### 关键实现步骤

1. **自定义投影定义**
   ```javascript
   const customAlbers = new ol.proj.Projection({
       code: 'CUSTOM_ALBERS',
       units: 'm',
       extent: [-20037508.34, -20037508.34, 20037508.34, 20037508.34]
   });
   ```

2. **坐标转换函数**
   ```javascript
   function transformToAlbers(coordinate) {
       // 实现Albers投影数学公式
       // 将WGS84坐标转换为Albers投影坐标
   }
   ```

3. **GeoJSON数据转换**
   ```javascript
   function transformGeoJSON(geojson) {
       // 递归转换所有坐标点
       // 保持GeoJSON结构不变
   }
   ```

4. **地图渲染**
   ```javascript
   const map = new ol.Map({
       target: 'map',
       view: new ol.View({
           projection: customAlbers
       })
   });
   ```

## 📊 数据格式

`province.geojson`文件包含中国各省份的地理边界数据：

```json
{
  "type": "FeatureCollection",
  "features": [
    {
      "type": "Feature",
      "properties": {
        "name": "省份名称",
        "gb": "行政区划代码",
        "short": "简称"
      },
      "geometry": {
        "type": "MultiPolygon",
        "coordinates": [...]
      }
    }
  ]
}
```

## 🌐 浏览器兼容性

- Chrome 60+
- Firefox 55+
- Safari 12+
- Edge 79+

## ⚠️ 注意事项

1. **CORS限制**: 必须通过HTTP服务器访问，不能直接打开HTML文件
2. **数据文件**: 确保`province.geojson`文件在正确的位置
3. **网络连接**: 需要网络连接来加载OpenLayers库
4. **投影精度**: 使用WGS84椭球参数，确保投影精度

## 🎨 自定义配置

### 投影参数调整

可以修改以下参数来自定义投影：

```javascript
const lambda0 = 105 * Math.PI / 180; // 中央经线
const phi1 = 25 * Math.PI / 180;     // 第一标准纬线
const phi2 = 47 * Math.PI / 180;     // 第二标准纬线
const phi0 = 30 * Math.PI / 180;     // 原点纬度
```

### 样式定制

- **颜色方案**: 修改`colors`数组
- **交互行为**: 调整鼠标事件处理逻辑
- **视觉效果**: 自定义高亮和工具提示样式

## 🧪 测试验证

测试页面(`test.html`)提供了完整的功能验证：

1. ✅ OpenLayers库加载测试
2. ✅ 自定义投影创建测试
3. ✅ 坐标转换函数测试
4. ✅ GeoJSON数据加载测试
5. ✅ 地图渲染测试
6. ✅ 交互功能测试

## 📄 许可证

本项目使用MIT许可证。

## 🤝 贡献

欢迎提交Issue和Pull Request来改进这个项目。

## 📞 技术支持

如有问题或建议，请通过GitHub Issues联系。 
