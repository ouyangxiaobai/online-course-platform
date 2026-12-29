CREATE TABLE `admin`  (
  `admin_name` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '用户名',
  `admin_password` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '密码',
  `admin_issystem` int(11) NULL DEFAULT 0 COMMENT '权限0教师1管理员',
  PRIMARY KEY (`admin_name`) USING BTREE
) ENGINE = MyISAM CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '管理员表' ROW_FORMAT = DYNAMIC;

CREATE TABLE `course`  (
  `course_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `course_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '名称',
  `course_head` varchar(2048) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '图片',
  PRIMARY KEY (`course_id`) USING BTREE,
  INDEX `course_id`(`course_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 11 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '课程表' ROW_FORMAT = DYNAMIC;

CREATE TABLE `course_chapter`  (
  `chapter_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `course_id` int(11) NULL DEFAULT 0 COMMENT '课程ID',
  `chapter_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '名称',
  `chapter_head` varchar(2048) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '图片',
  PRIMARY KEY (`chapter_id`) USING BTREE,
  INDEX `course_id`(`course_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 16 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '章表' ROW_FORMAT = DYNAMIC;

CREATE TABLE `course_section`  (
  `section_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `course_id` int(11) NULL DEFAULT 0 COMMENT '课程ID',
  `chapter_id` int(11) NULL DEFAULT NULL COMMENT '章节ID',
  `section_head` varchar(2048) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '图片',
  `section_name` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '名称',
  `section_info` varchar(2048) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '简介',
  `section_video_path` varchar(2048) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '视频',
  `section_files` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '文件',
  PRIMARY KEY (`section_id`) USING BTREE,
  INDEX `chapter_id`(`chapter_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 17 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '节表' ROW_FORMAT = DYNAMIC;

CREATE TABLE `exam`  (
  `exam_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `chapter_id` int(11) NULL DEFAULT NULL COMMENT '章ID',
  `exam_title` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '标题',
  `exam_content` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '内容',
  `exam_publish_datetime` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '时间',
  PRIMARY KEY (`exam_id`) USING BTREE,
  INDEX `chapter_id`(`chapter_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 5 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '测评表' ROW_FORMAT = DYNAMIC;

CREATE TABLE `exam_result`  (
  `result_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `exam_id` int(11) NULL DEFAULT NULL COMMENT '测试ID',
  `user_id` int(11) NULL DEFAULT NULL COMMENT '用户ID',
  `result_content` text CHARACTER SET utf8 COLLATE utf8_general_ci NULL COMMENT '结果内容',
  `result_commit_datetime` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '时间',
  `result_state` int(11) NULL DEFAULT 0 COMMENT '状态',
  `result_score` int(11) NULL DEFAULT NULL COMMENT '得分',
  PRIMARY KEY (`result_id`) USING BTREE,
  INDEX `exam_id`(`exam_id`) USING BTREE,
  INDEX `user_id`(`user_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 24 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '测评结果表' ROW_FORMAT = DYNAMIC;

CREATE TABLE `homework`  (
  `homework_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `section_id` int(11) NULL DEFAULT NULL COMMENT '节ID',
  `homework_publish_datetime` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '时间',
  `homework_title` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '标题',
  `homework_content` varchar(2048) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '内容',
  PRIMARY KEY (`homework_id`) USING BTREE,
  INDEX `section_id`(`section_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 6 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '作业表' ROW_FORMAT = DYNAMIC;

CREATE TABLE `homework_answer`  (
  `answer_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `homework_id` int(11) NULL DEFAULT NULL COMMENT '作业ID',
  `user_id` int(11) NULL DEFAULT NULL COMMENT '用户名',
  `answer_content` varchar(2048) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '回答内容',
  `answer_commit_datetime` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '作业作答提交时间',
  `homework_score` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '0' COMMENT '分值',
  `homework_remark` varchar(2048) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '阅' COMMENT '评语',
  PRIMARY KEY (`answer_id`) USING BTREE,
  INDEX `user_id`(`user_id`) USING BTREE,
  INDEX `homework_id`(`homework_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 7 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '作业回复表' ROW_FORMAT = DYNAMIC;

CREATE TABLE `question`  (
  `question_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `user_id` int(11) NOT NULL COMMENT '用户名',
  `section_id` int(11) NULL DEFAULT NULL COMMENT '节ID',
  `question_ask` varchar(2048) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT '' COMMENT '问题',
  `question_ask_datetime` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '时间',
  `question_answer` varchar(2048) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '回答',
  `question_answer_datetime` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '时间',
  PRIMARY KEY (`question_id`) USING BTREE,
  INDEX `user_id`(`user_id`) USING BTREE,
  INDEX `section_id`(`section_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 23 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '答疑表' ROW_FORMAT = DYNAMIC;

CREATE TABLE `user_data`  (
  `user_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '用户唯一标识',
  `user_phone` varchar(11) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户手机号',
  `user_name` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户昵称',
  `user_head` varchar(2000) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户名',
  `user_address` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户名',
  `user_score` float(20, 0) NULL DEFAULT 0 COMMENT '用户名',
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 8 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '用户表' ROW_FORMAT = DYNAMIC;

CREATE TABLE `user_password`  (
  `user_id` int(11) NOT NULL COMMENT '编号',
  `user_password` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL COMMENT '密码',
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE = MyISAM CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '密码表' ROW_FORMAT = DYNAMIC;

CREATE TABLE `user_sign`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT '编号',
  `user_id` int(11) NULL DEFAULT NULL COMMENT '用户名',
  `sign_datetime` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `user_id`(`user_id`) USING BTREE
) ENGINE = MyISAM AUTO_INCREMENT = 24 CHARACTER SET = utf8 COLLATE = utf8_general_ci COMMENT = '考勤表' ROW_FORMAT = DYNAMIC;