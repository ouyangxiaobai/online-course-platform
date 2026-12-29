# 网课教学与考试管理系统

[99源码网 · 项目介绍](https://ym.maptoface.com/archives/52271) · [GitHub](https://github.com/ouyangxiaobai/online-course-platform) · [Gitee](https://gitee.com/asdfasdasdfe/online-course-platform)

课程由章节和学习资料组成，考试和成绩分别通过 ExamController 与 ExamResultController 管理。课程列表、章节维护和考试记录可以作为阅读源码的三条入口。

## 原项目运行截图

以下界面来自项目的运行记录，初始化空库后需另行准备本地测试数据。

### 课程门户

![课程门户](docs/1.png)

### 课程资源

![课程资源](docs/2.png)

### 资料浏览

![资料浏览](docs/3.png)

### 后台课程维护

![后台课程维护](docs/4.png)

## 初始化数据库

[SQL 脚本](schema.sql) 包含 12 张表的结构。请从仓库根目录启动 MySQL 客户端，使用独立的空库。

~~~sql
CREATE DATABASE ssm_platform CHARACTER SET utf8mb4;
USE ssm_platform;
SOURCE schema.sql;
~~~

## 部署应用

配置 [application.properties](src/main/resources/application.properties) 中的 spring.datasource 属性。使用 JDK 8 和 Maven 执行 `mvn clean package`，将 WAR 以 platform.war 部署至 Tomcat 8.5。原配置的上下文为 /platform，端口 8080，启动类为 platformApplication。

建议使用隔离的 JDK 8、Tomcat 8.5 和 MySQL 5.7 环境。按文末清单补齐有权使用的依赖，将业务依赖放入 WEB-INF/lib。Servlet 和 JSP API 由容器提供。

请勿将本机数据库口令提交到仓库。

## 功能检查

创建课程并添加一个章节，上传自有学习材料。在学员端查看资料，提交一份模拟试卷，再从管理端检查成绩。

## 原工程依赖清单

下列文件名从原工程提取，仅用于定位依赖，不包含二进制文件。旧工程可能同时保留同一组件的多个版本，部署前请核对兼容性。

~~~text
codeapes-common.jar
codeapes-web.jar
commons-lang-2.6.jar
org.apache.commons.collections-3.2.1.jar
org.apache.commons.lang-2.6.jar
~~~

## 许可与验证范围

自有代码采用 [MIT](LICENSE) 许可，第三方声明与许可保留。安装步骤根据源码和原目录整理，未完成部署测试。旧版框架仅建议在隔离的本地环境中使用。
