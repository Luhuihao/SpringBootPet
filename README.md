# 🐾 小黑宠物医院管理系统

基于 Spring Boot + MyBatis-Plus + Thymeleaf 的宠物医院管理平台，涵盖宠物浏览、领养购买、医疗处方、订单支付、AI 智能客服等完整业务闭环。界面采用粉嫩奶油色 Q 版风格。

## ✨ 功能亮点

- 🏥 **小黑宠物医院**：轮播广告图 + 统计卡片 + ECharts 饼图
- 🐾 **100+ 宠物品种**：犬/猫/兔/小型萌宠/鸟/爬行两栖/鱼/虫 八大分类
- 📸 **图片上传**：宠物照片上传到数据库 BLOB，FileReader 前端预览，卡片完整显示
- 🏷️ **彩色状态徽章**：健康（绿）、待诊（橙）、治疗中（蓝）
- 💊 **药品处方系统**：30+ 种预置药品 × 10 种病情自动匹配
- 🛒 **领养购买**：残疾宠物免费领养，健康宠物付费购买，订单管理
- 💳 **支付系统**：微信/支付宝二维码模拟支付
- 🤖 **小黑 AI 助手**：悬浮聊天窗口，DeepSeek API 驱动，宠物知识问答
- 🔐 **Spring Security + JWT**：管理员/用户双角色，右上角登录

## 🛠 技术栈

| 层级 | 技术 |
|------|------|
| 后端 | Spring Boot 3.4.1 |
| 安全 | Spring Security + JWT |
| ORM | MyBatis-Plus 3.5.6 |
| 模板 | Thymeleaf |
| 数据库 | MySQL 8 |
| 构建 | Maven |
| 图表 | ECharts 5.6 |
| AI | DeepSeek API |

## 🚀 快速启动

### 1. 创建数据库

执行 `src/main/resources/sql/init.sql`：

```bash
mysql -u root -p < src/main/resources/sql/init.sql
```

### 2. 修改数据库配置

编辑 `src/main/resources/application.yaml`：

```yaml
spring:
  datasource:
    url: jdbc:mysql://localhost:3306/pet_hospital?useUnicode=true&characterEncoding=utf-8&serverTimezone=Asia/Shanghai
    username: root
    password: 你的密码
```

### 3. 启动项目

```bash
mvnw spring-boot:run
# 或在 IntelliJ IDEA 中运行 SpringBootPetApplication
```

### 4. 访问系统

浏览器打开：**http://localhost:8080**

## 🔑 预置账号

| 用户名 | 密码 | 角色 |
|--------|------|------|
| admin | admin123 | 管理员 |
| user1 | 123456 | 普通用户 |

## 📁 项目结构

```
src/main/java/com/example/springbootpet/
├── SpringBootPetApplication.java
├── config/
│   ├── SecurityConfig.java             # Spring Security 配置
│   ├── JwtAuthFilter.java              # JWT 认证过滤器
│   └── MyBatisPlusConfig.java          # MP 分页插件
├── controller/
│   ├── IndexController.java            # 首页 + ECharts 数据
│   ├── PublicController.java           # 公开浏览页
│   ├── AuthController.java             # 登录/注册
│   ├── AdminController.java            # 后台管理（宠物/药品/处方/订单）
│   ├── UserController.java             # 用户端（领养/购买/订单）
│   ├── PetTypeController.java          # 宠物类型 CRUD
│   ├── PetInfoController.java          # 宠物信息 CRUD
│   └── ImageController.java            # 图片回显
├── service/
│   ├── AuthService.java / impl
│   ├── OrderService.java / impl
│   ├── PetTypeService.java / impl
│   └── PetInfoService.java / impl
├── mapper/                             # MyBatis-Plus Mapper
├── entity/                             # 实体类（SysUser/PetType/PetInfo/Medication/Prescription/PetOrder/UserProfile…）
├── dto/                                # 数据传输对象
└── exception/
    └── GlobalExceptionHandler.java

src/main/resources/
├── application.yaml
├── sql/init.sql                        # 建库建表 + 预置药品 + 100+品种 + 示例数据
├── static/
│   ├── css/style.css                   # Q版粉嫩主题样式
│   └── img/                            # 轮播图、AI图标
└── templates/
    ├── fragments/common.html           # 公共布局（顶栏+侧栏+AI助手）
    ├── index.html                      # 首页（轮播图+统计+展示+ECharts+类型分页）
    ├── pets.html                       # 宠物浏览（大类→细分筛选，9只/页）
    ├── pet-detail.html                 # 宠物详情（病史+治疗）
    ├── login.html / register.html      # 登录/注册
    ├── user/                           # 用户端
    │   ├── adopt.html                  # 领养页
    │   ├── purchase.html               # 购买页
    │   ├── order-form.html             # 下单页
    │   ├── orders.html                 # 我的订单
    │   ├── payment.html                # 支付页
    │   └── profile.html                # 个人中心
    └── admin/                          # 管理后台
        ├── pets.html                   # 宠物管理（含大类筛选）
        ├── pet-add.html                # 新增宠物（含图片上传）
        ├── pet-edit.html               # 编辑宠物 + 处方管理
        ├── medications.html            # 药品目录
        └── orders.html                 # 订单管理
```

## 📝 数据库表

| 表名 | 说明 | 主要字段 |
|------|------|---------|
| `sys_user` | 用户 | username, password, role(ADMIN/USER) |
| `pet_type` | 宠物品种（100+） | type_name, category(8大类) |
| `pet_info` | 宠物信息 | pet_name, type_id, photo(MEDIUMBLOB), health_status, medical_history, is_adoptable, is_purchasable, price |
| `user_profile` | 用户资料 | real_name, phone, occupation, address, employment_status |
| `medication` | 药品目录（32种） | name, category, usage_instruction, unit_price |
| `disease_medication` | 病情-药品映射 | disease_name → medication_id |
| `prescription` | 处方 | pet_id, medication_id, dosage, frequency |
| `pet_order` | 订单 | order_no, order_type(ADOPTION/PURCHASE), amount, status |

## 🎯 页面导航

```
http://localhost:8080
├── /                        🏠 首页（轮播图+统计+在院宠物+类型一览）
├── /pets                    浏览宠物（大类→品种两级筛选，每页9只）
├── /pet-detail/{id}         宠物详情
├── /login                   登录 / /register 注册
├── /user/adopt              领养页（免费）
├── /user/purchase           购买页（付费）
├── /user/orders             我的订单
├── /user/payment/{id}       支付页
├── /user/profile            个人中心
├── /admin/pets              后台宠物管理
├── /admin/pets/add          新增宠物
├── /admin/pets/{id}/edit    编辑宠物 + 处方
├── /admin/medications       药品目录
└── /admin/orders            订单管理
```
