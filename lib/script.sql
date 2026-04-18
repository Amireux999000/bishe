create table address_book
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)  null,
    sort_no     int          null comment '排序号',
    user_name   varchar(20)  null comment '姓名',
    avatar      varchar(255) null comment '头像',
    pin_yin     varchar(50)  null comment '姓名拼音',
    dept_name   varchar(50)  null comment '部门名称',
    level_name  varchar(50)  null comment '职务',
    tel         varchar(20)  null comment '电话',
    mobile_no   varchar(20)  null comment '手机号',
    email       varchar(100) null comment '邮箱',
    address     varchar(200) null comment '通讯地址',
    sex         varchar(2)   null comment '性别',
    book_type   varchar(5)   null comment '类型',
    is_share    varchar(2)   null comment '1:共享0:不共享',
    create_time varchar(20)  null comment '创建时间',
    create_user varchar(50)  null comment '创建人',
    org_id      varchar(50)  null comment '组织机构ID'
)
    comment '通讯录' collate = utf8mb4_general_ci
                     row_format = DYNAMIC;

create index address_b_c_u_index
    on address_book (create_user);

create index address_b_r_i_index
    on address_book (record_id);

create table app_config
(
    id          bigint auto_increment
        primary key,
    app_id      varchar(50)  null comment 'APP菜单唯一ID',
    sort_no     int          null comment '排序号',
    name        varchar(50)  null comment '名称',
    component   varchar(50)  null comment '所属模块标识',
    remark      varchar(400) null comment '应用备注说明',
    path        varchar(200) null comment '系统URL',
    icon        varchar(200) null comment '应用图标',
    status      varchar(2)   null comment '1：停用',
    hidden      varchar(2)   null comment '1:不显示',
    parent_id   varchar(50)  null comment '层级',
    meta        varchar(300) null,
    affix       varchar(50)  null,
    create_time varchar(20)  null comment '创建时间',
    create_user varchar(50)  null comment '创建人',
    org_id      varchar(50)  null comment '组织机构ID'
)
    comment 'APP模块配置' collate = utf8mb4_general_ci
                          row_format = DYNAMIC;

create index app_c_a_i_index
    on app_config (app_id);

create table archives_access
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)  null,
    room_id     varchar(50)  null comment '档案库房Id',
    user_name   varchar(50)  null comment '人员姓名',
    card_id     varchar(18)  null comment '身份证号',
    phone       varchar(50)  null comment '联系电话',
    org_name    varchar(200) null comment '工作单位',
    dept_id     varchar(50)  null comment '内部人员部门',
    account_id  varchar(50)  null comment '内部人员账号',
    is_out      varchar(255) null comment '是否为外部人员0:内部人员1:外部人员',
    access_time varchar(20)  null comment '进入时间',
    leave_time  varchar(20)  null comment '离开时间',
    reason      varchar(400) null comment '事由',
    remark      varchar(400) null comment '备注说明',
    access_type varchar(50)  null comment '访问类型',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '档案进出管理' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create table archives_borrowing
(
    id           bigint auto_increment
        primary key,
    record_id    varchar(50)  null,
    archives_id  varchar(50)  null comment '借阅档案ID',
    run_id       varchar(50)  null comment '关联借阅流程',
    to_out       varchar(2)   null comment '0:不出库1:出库',
    title        varchar(100) null comment '借阅标题',
    status       varchar(2)   null comment '0:借阅审批中1:借阅通过2:借阅不通过',
    begin_to_end varchar(50)  null comment '借阅时间段',
    begin_time   varchar(20)  null comment '借阅开始时间',
    end_time     varchar(20)  null comment '借阅结束时间',
    remark       varchar(400) null comment '借阅说明',
    create_time  varchar(20)  null,
    create_user  varchar(50)  null,
    org_id       varchar(50)  null
)
    comment '档案借阅' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create table archives_config
(
    id                   bigint auto_increment
        primary key,
    borrowing_user_role  text         null comment '借阅人员范围',
    borrowing_dept_role  text         null comment '借阅部门范围',
    borrowing_level_role text         null comment '借阅职务范围',
    borrowing_flow_id    varchar(50)  null comment '借阅关联流程',
    borrowing_data_map   varchar(400) null comment '借阅流程字段对应',
    code_rule_id         varchar(50)  null comment '档案编号规则',
    create_time          varchar(20)  null,
    create_user          varchar(50)  null,
    org_id               varchar(50)  null
)
    comment '档案参数设置' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create table archives_destroy
(
    id           bigint auto_increment
        primary key,
    record_id    varchar(255) null,
    title        varchar(200) null comment '销毁标题',
    destroy_user varchar(50)  null comment '销毁人',
    destroy_time varchar(20)  null comment '销毁时间',
    witness_user varchar(50)  null comment '见证人',
    destroy_type varchar(50)  null comment '销毁方式',
    archives_id  varchar(50)  null comment '相关档案ID',
    remark       varchar(400) null comment '备注说明',
    create_time  varchar(20)  null,
    create_user  varchar(50)  null,
    org_id       varchar(50)  null
)
    comment '档案销毁记录' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create table archives_dic
(
    id          bigint auto_increment
        primary key,
    dic_id      varchar(50)            null,
    sort_no     int                    null comment '排序号',
    code        varchar(50)            null comment '分类码的值',
    name        varchar(50)            null comment '分类码名称',
    key_value   varchar(50)            null comment '键值',
    status      varchar(2) default '1' null comment '1:启用0:停用',
    parent_id   varchar(50)            null comment '模块标识',
    create_time varchar(20)            null,
    create_user varchar(50)            null,
    org_id      varchar(50)            null
)
    comment '档案管理字典' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index ar_d_c_i_index
    on archives_dic (dic_id);

create index ar_d_m_index
    on archives_dic (parent_id);

create table archives_enter
(
    id                  bigint auto_increment
        primary key,
    record_id           varchar(50)  null,
    title               varchar(200) null comment '档案标题',
    attach_id           text         null comment '相关附件',
    subject             varchar(200) null comment '摘要',
    status              varchar(2)   null comment '状态0:待归档1:已鉴定',
    archives_enter_type varchar(50)  null comment '档案采集类型',
    archives_source     varchar(50)  null comment '档案来源',
    remark              varchar(400) null comment '备注说明',
    file_quantity       int          null comment '文件数量',
    pages               int          null comment '文件页码',
    create_time         varchar(20)  null,
    create_user         varchar(50)  null,
    org_id              varchar(50)  null
)
    comment '档案登记' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create table archives_frame
(
    id          bigint auto_increment
        primary key,
    frame_id    varchar(50)  null comment '档案架ID',
    sort_no     int          null comment '排序号',
    code_no     varchar(50)  null comment '档案架编号',
    room_id     varchar(50)  null comment '库房ID',
    manager     varchar(50)  null comment '管理员',
    remark      varchar(400) null comment '备注说明',
    status      varchar(2)   null comment '启用状态1:启用0:停用',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '档案架台账' collate = utf8mb4_general_ci
                         row_format = DYNAMIC;

create table archives_inventory
(
    id             bigint auto_increment
        primary key,
    record_id      varchar(50)  null,
    title          varchar(200) null comment '盘点标题',
    inventory_type varchar(50)  null comment '盘点类型',
    inventory_time varchar(20)  null comment '盘点时间',
    inventory_user varchar(50)  null comment '盘点人员',
    frame_id       varchar(50)  null comment '盘点档案架号',
    remark         varchar(400) null comment '备注说明',
    create_time    varchar(20)  null,
    create_user    varchar(50)  null,
    org_id         varchar(50)  null
)
    comment '档案盘点' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create table archives_library
(
    id               bigint auto_increment
        primary key,
    record_id        varchar(50)  null comment '卷库ID',
    sort_no          int          null comment '排序号',
    title            varchar(200) null comment '卷库名称',
    code_no          varchar(50)  null comment '卷库编号',
    manager          varchar(50)  null comment '管理员',
    frame_id         varchar(50)  null comment '关联档案架号',
    begin_time       varchar(20)  null comment '起始时间',
    end_time         varchar(20)  null comment '结束时间',
    classified_level varchar(50)  null comment '涉密等级',
    storage_period   int          null comment '保存年限',
    begin_num        int          null comment '起始编号',
    end_num          int          null comment '结束编号',
    current_num      int          null comment '当前编号',
    status           varchar(2)   null comment '状态1:可用0:封存',
    remark           varchar(400) null comment '备注说明',
    create_time      varchar(20)  null,
    create_user      varchar(50)  null,
    org_id           varchar(50)  null
)
    comment '档案卷库' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create table archives_move
(
    id             bigint auto_increment
        primary key,
    record_id      varchar(50)  null,
    title          varchar(200) null comment '移库标题',
    source_room_id varchar(50)  null comment '原库',
    target_room_id varchar(50)  null comment '目标库',
    archives_id    varchar(50)  null comment '关联档案ID',
    move_time      varchar(20)  null comment '移库时间',
    move_type      varchar(50)  null comment '移库类型',
    move_user      varchar(50)  null comment '移库人',
    remark         varchar(400) null comment '备注说明',
    create_time    varchar(20)  null,
    create_user    varchar(50)  null,
    org_id         varchar(50)  null
)
    comment '档案移库' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create table archives_outbound
(
    id            bigint auto_increment
        primary key,
    record_id     varchar(50)  null,
    title         varchar(200) null comment '档案出库标题',
    archives_id   varchar(50)  null comment '关联档案ID',
    outbound_time varchar(20)  null comment '出库时间',
    outbound_user varchar(20)  null comment '出库人员',
    outbound_type varchar(50)  null comment '出库类型',
    remark        varchar(400) null comment '备注说明',
    create_time   varchar(20)  null,
    create_user   varchar(50)  null,
    org_id        varchar(50)  null
)
    comment '档案出库' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create table archives_patrol
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)  null,
    title       varchar(200) null comment '巡检标题',
    patrol_user varchar(50)  null comment '巡检人',
    patrol_time varchar(20)  null comment '巡检时间',
    room_id     varchar(50)  null comment '档案库房Id',
    patrol_type varchar(50)  null comment '巡检类型',
    remark      varchar(400) null comment '备注说明',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '档案巡检记录' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create table archives_record
(
    id               bigint auto_increment
        primary key,
    record_id        varchar(50)  null,
    title            varchar(200) null comment '档案标题',
    subject          varchar(200) null comment '档案摘要',
    sort_no          int          null comment '排序号',
    sort_id          varchar(50)  null comment '档案分类',
    room_id          varchar(50)  null comment '存放档案室',
    frame_id         varchar(50)  null comment '存放档案架',
    frame_time       varchar(20)  null comment '上架时间',
    frame_status     varchar(2)   null comment '上架状态0:未上架1:已上架',
    code_no          varchar(50)  null comment '档案编号',
    status           varchar(2)   null comment '档案状态0:已鉴定1:已档案2:已上架',
    is_kind          varchar(2)   null comment '是否存在实物1:存在0:不存在2:并存',
    file_quantity    int          null comment '实物份数',
    pages            int          null comment '文件页数',
    ext_name         varchar(100) null comment '电子文件格式',
    attach_id        text         null comment '关联电子附件',
    classified_level varchar(2)   null comment '涉密等级',
    storage_period   int          null comment '保存年限',
    begin_time       varchar(20)  null comment '建档时间',
    disposal_method  varchar(50)  null comment '到期处置方式',
    borrowing_flag   varchar(2)   null comment '借阅标记1:可借出0:不可借出',
    query_flag       varchar(2)   null comment '查询标记1:可查询0:不可查询',
    remark           varchar(400) null comment '备注说明',
    identify_time    varchar(20)  null comment '鉴定时间',
    identify_user    varchar(50)  null comment '鉴定人',
    create_time      varchar(20)  null,
    create_user      varchar(50)  null,
    org_id           varchar(50)  null
)
    comment '档案记录' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create table archives_room
(
    id          bigint auto_increment
        primary key,
    room_id     varchar(50)            null comment '档案库房ID',
    sort_no     int                    null comment '排序号',
    room_number varchar(50)            null comment '档案库房编号',
    address     varchar(200)           null comment '库房地址',
    status      varchar(2) default '1' null comment '启用状态1:启用0:停用',
    manager     varchar(255)           null comment '管理员',
    pic         varchar(255)           null comment '照片',
    remark      varchar(400)           null comment '备注说明',
    create_time varchar(20)            null,
    create_user varchar(50)            null,
    org_id      varchar(50)            null
)
    comment '档案库房' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create table archives_search
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)  null,
    keyword     varchar(255) null comment '关键词',
    sort_id     varchar(50)  null comment '分类ID',
    count       int          null comment '查询次数',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '档案查询关键词' collate = utf8mb4_general_ci
                             row_format = DYNAMIC;

create index kn_s_k_w_index
    on archives_search (keyword);

create index kn_s_r_i_index
    on archives_search (record_id);

create index kn_s_so_i_index
    on archives_search (sort_id);

create table archives_sort
(
    id          bigint auto_increment
        primary key,
    sort_id     varchar(50)            null comment '分类Id',
    sort_no     int                    null comment '排序号',
    name        varchar(100)           null comment '分类名称',
    parent_id   varchar(50)            null comment '层级',
    manager     varchar(50)            null comment '分类管理员',
    status      varchar(2) default '1' null comment '状态1:启用0:停用',
    remark      varchar(400)           null comment '备注说明',
    create_time varchar(20)            null,
    create_user varchar(50)            null,
    org_id      varchar(50)            null
)
    comment '档案分类' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create table archives_temp_hum
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)  null,
    room_id     varchar(50)  null comment '档案库房ID',
    temperature int          null comment '温度',
    humidity    int          null comment '湿度',
    check_user  varchar(50)  null comment '检查人',
    check_time  varchar(20)  null comment '检查时间',
    check_type  varchar(50)  null comment '检查类型',
    remark      varchar(400) null comment '备注说明',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '档案温湿度管理' collate = utf8mb4_general_ci
                             row_format = DYNAMIC;

create table archives_transfer
(
    id            bigint auto_increment
        primary key,
    record_id     varchar(50)  null,
    title         varchar(200) null comment '档案转移标题',
    archives_id   varchar(50)  null comment '关联档案ID',
    transfer_type varchar(50)  null comment '转移类型',
    transfer_user varchar(50)  null comment '转移人员',
    transfer_time varchar(20)  null comment '转移时间',
    reason        varchar(400) null comment '转移原因',
    remark        varchar(400) null comment '备注说明',
    create_time   varchar(20)  null,
    create_user   varchar(50)  null,
    org_id        varchar(50)  null
)
    comment '档案转移' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create table attach
(
    id                  bigint auto_increment
        primary key,
    attach_id           varchar(50)   null comment '附件的唯一标识',
    create_time         varchar(20)   null comment '上传时间',
    create_user         varchar(50)   null comment '上传用户账号',
    file_name           varchar(255)  null comment '附件原始名称',
    new_name            varchar(255)  null comment '系统自己生成的名称',
    ext_name            varchar(10)   null comment '附件的文件扩展名',
    path                varchar(1000) null comment '服务器文件路径',
    modules             varchar(50)   null comment '附件所属系统模块',
    del_flag            varchar(2)    null comment '删除标记0:正常1:删除',
    role_flag           varchar(50)   null comment '权限(暂时没有使用)',
    file_size           int           null comment '文件大小',
    version             varchar(50)   null comment '文件版本',
    encrypt_key         varchar(50)   null comment '附件加密密钥',
    source_attach_id    varchar(50)   null comment '原系文件ID',
    baidu_pan_down_link varchar(400)  null comment '百度云盘下载地址',
    org_id              varchar(50)   null
)
    comment '系统附件' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index attach_a_i_index
    on attach (attach_id);

create index attach_c_u_index
    on attach (create_user);

create table attend
(
    id          bigint auto_increment
        primary key,
    attend_id   varchar(50)  null comment '考勤打卡记录唯一标识',
    config_id   varchar(50)  null comment '考勤规则',
    time        varchar(20)  null comment '打卡时间',
    attend_type varchar(2)   null comment '0:正常打卡,1:补打卡2:迟到3:由事早退:4:早退',
    status      varchar(2)   null comment '1:上班打卡,2:下班打卡',
    source      varchar(10)  null comment 'Pc,wx,dd,app',
    year        varchar(4)   null comment '年',
    month       varchar(2)   null comment '月',
    day         varchar(2)   null comment '日',
    now_time    varchar(20)  null comment '打卡具体时间',
    longitude   varchar(20)  null comment '经度',
    latitude    varchar(20)  null comment '纬度',
    address     varchar(200) null comment '位置',
    remark      varchar(400) null comment '打卡说明',
    create_user varchar(50)  null,
    create_time varchar(20)  null,
    org_id      varchar(50)  null
)
    comment '用户考勤' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index attend_a_i_index
    on attend (attend_id);

create table attend_config
(
    id          bigint auto_increment
        primary key,
    config_id   varchar(50)            null comment '唯一标识',
    sort_no     int                    null comment '排序号',
    title       varchar(50)            null comment '配置标题',
    begin_time  varchar(20)            null comment '上班时间',
    end_time    varchar(20)            null comment '下班时间',
    remark      varchar(400)           null comment '备注',
    status      varchar(2) default '1' null comment '1:启用0:禁用',
    lon         decimal(20, 10)        null comment '精度',
    lat         decimal(20, 10)        null comment '纬度',
    disc        decimal    default 0   null comment '打卡范围单位米',
    address     varchar(200)           null comment '打卡参考点',
    create_user varchar(50)            null comment '创建人',
    create_time varchar(20)            null comment '创建时间',
    org_id      varchar(50)            null
)
    comment '考勤配置' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index attend_c_c_i_index
    on attend_config (config_id);

create table b_111388
(
    id        bigint auto_increment comment '主键'
        primary key,
    flow_id   varchar(50)             null comment '关联流程',
    run_id    varchar(50)             null comment 'bpm流水标识',
    d_39492   varchar(50)             null comment '发文标题',
    d_89462   varchar(50) default '1' null comment '缓急',
    d_58978   varchar(50)             null comment '主题词',
    d_107962  varchar(50) default '1' null comment '保密期限',
    d_81129   varchar(50)             null comment '发文文号',
    d_42485   varchar(50) default '1' null comment '密级',
    d_109360  text                    null comment '签发',
    d_85448   varchar(50)             null comment ' 主送',
    d_104721  varchar(50)             null comment '抄送',
    d_62141   varchar(50)             null comment '发文单位',
    d_14328   varchar(50)             null comment '拟稿人',
    d_41327   varchar(50)             null comment '部门',
    d_72635   varchar(50)             null comment '核稿',
    d_94508   varchar(50)             null comment '核对',
    d_23252   varchar(50)             null comment '份数',
    d_56435   varchar(50)             null comment '印发机关',
    d_67267   varchar(50)             null comment '印发日期',
    d_68478   varchar(50)             null comment '打印人',
    org_id    varchar(50)             null comment '组织机构识别码',
    signature varchar(50)             null comment '记录数字签名'
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index b_111388_run_id
    on b_111388 (run_id);

create table b_12828
(
    id        bigint auto_increment comment '主键'
        primary key,
    flow_id   varchar(50)             null comment '关联流程',
    run_id    varchar(50)             null comment 'bpm流水标识',
    d_46863   varchar(50)             null comment '申请人',
    d_115143  varchar(50)             null comment '录单日期',
    d_28381   varchar(50) default '2' null comment '申请类型',
    d_68205   varchar(50)             null comment '费用事由',
    d_41567   varchar(50)             null comment '所在部门',
    d_72511   varchar(50)             null comment '申请金额',
    d_98273   text                    null comment '备注说明',
    d_37816   text                    null comment '主管审批',
    d_25656   varchar(50)             null comment '主管签名',
    d_21218   text                    null comment 'CEO审批',
    d_61378   varchar(50)             null comment 'CEO签名',
    d_34833   text                    null comment '财务审批',
    d_43632   varchar(50)             null comment '账务签名',
    org_id    varchar(50)             null comment '组织机构识别码',
    signature varchar(50)             null comment '记录数字签名'
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index b_12828_run_id
    on b_12828 (run_id);

create table b_20640
(
    id        bigint auto_increment comment '主键'
        primary key,
    flow_id   varchar(50)             null comment '关联流程',
    run_id    varchar(50)             null comment 'bpm流水标识',
    d_79224   varchar(50)             null comment '合同名称',
    d_66730   varchar(50)             null comment '合同编号',
    d_64434   varchar(50)             null comment '报审部门',
    d_49543   varchar(50)             null comment '报审时间',
    d_68465   varchar(50) default 'A' null comment '合同类型',
    d_52757   varchar(50) default 'A' null comment '收支类型',
    d_66286   text                    null comment '合同摘要',
    d_33566   text                    null comment '产品运营',
    d_18137   varchar(50)             null comment '产品运营签字',
    d_50294   text                    null comment '风险控制',
    d_98830   varchar(50)             null comment '风险控制签字',
    d_92289   text                    null comment '财务部',
    d_103348  varchar(50)             null comment '财务部签字',
    d_103054  text                    null comment '总经理意见',
    d_40775   varchar(50)             null comment '总经理签字',
    d_91030   text                    null comment '董事长意见',
    d_50200   varchar(50)             null comment '董事长签字',
    org_id    varchar(50)             null comment '组织机构识别码',
    signature varchar(50)             null comment '记录数字签名'
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index b_20640_run_id
    on b_20640 (run_id);

create table b_75682
(
    id        bigint auto_increment comment '主键'
        primary key,
    flow_id   varchar(50)             null comment '关联流程',
    run_id    varchar(50)             null comment 'bpm流水标识',
    d_91360   varchar(50)             null comment '报销人员',
    d_52883   varchar(50)             null comment '报销日期',
    d_13832   varchar(50)             null comment '报销部门',
    d_66849   varchar(50) default '0' null comment '单据数量',
    d_40070   text                    null comment '报销事由',
    d_35782   varchar(50) default '0' null comment '报销金额',
    d_27013   varchar(50)             null comment '金额大写',
    d_77274   text                    null comment '部门审批',
    d_108156  varchar(50)             null comment '经理签名',
    d_56886   text                    null comment '分管领导',
    d_75219   varchar(50)             null comment '领导签名',
    d_70806   text                    null comment '财务审批',
    d_62788   varchar(50)             null comment '财务签名',
    org_id    varchar(50)             null comment '组织机构识别码',
    d_89295   text                    null comment 'CEO审批',
    d_43060   varchar(50)             null comment 'CEO签名',
    signature varchar(50)             null comment '记录数字签名'
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index b_75682_run_id
    on b_75682 (run_id);

create table b_8183
(
    id        bigint auto_increment comment '主键'
        primary key,
    flow_id   varchar(50)             null comment '关联流程',
    run_id    varchar(50)             null comment 'bpm流水标识',
    d_71825   varchar(50)             null comment ' 来文文号',
    d_68158   varchar(50)             null comment '收文时间',
    d_59234   varchar(50)             null comment '来文单位',
    d_84018   varchar(50) default '1' null comment '密级',
    d_95618   varchar(50) default '1' null comment '保密期限',
    d_48657   varchar(50) default '1' null comment '紧急',
    d_90886   varchar(50)             null comment '收文标题',
    d_14650   varchar(50)             null comment '主题词',
    d_80835   varchar(50)             null comment '限时时间',
    d_41985   varchar(50)             null comment '份数',
    d_44629   varchar(50)             null comment '页数',
    d_113166  text                    null comment '送签领导',
    d_66216   varchar(50) default '1' null comment '收文类型',
    d_101517  varchar(50)             null comment '收文编号',
    d_73014   text                    null comment '领导批示',
    d_46421   varchar(50)             null comment '领导签名',
    d_35344   text                    null comment '备注',
    org_id    varchar(50)             null comment '组织机构识别码',
    signature varchar(50)             null comment '记录数字签名'
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index b_8183_run_id
    on b_8183 (run_id);

create table b_98528
(
    id        bigint auto_increment comment '主键'
        primary key,
    flow_id   varchar(50)              null comment '关联流程',
    run_id    varchar(50)              null comment 'bpm流水标识',
    d_30552   varchar(50)              null comment '申请人',
    d_83180   varchar(50)              null comment '申请部门',
    d_117109  varchar(50) default '[]' null comment '用印类型',
    d_101639  varchar(50)              null comment '用印数量',
    d_97208   varchar(50)              null comment '申请标题',
    d_23441   text                     null comment '申请事由',
    d_76875   text                     null comment '部门审批',
    d_96310   varchar(50)              null comment '审批意见',
    d_68719   text                     null comment 'CEO审批',
    d_90458   varchar(50)              null comment '审批意见',
    d_13239   text                     null comment '印章管理员',
    d_88464   varchar(50)              null comment '保管员意见',
    org_id    varchar(50)              null comment '组织机构识别码',
    signature varchar(50)              null comment '记录数字签名'
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index b_98528_run_id
    on b_98528 (run_id);

create table b_c_75682_d_90784
(
    id        bigint auto_increment comment '主键'
        primary key,
    flow_id   varchar(50) null comment '关联流程',
    run_id    varchar(50) null comment 'bpm流水标识',
    unique_id varchar(50) null comment '子表行唯一标识',
    sort_no   int         null comment '排序号',
    ftype     text        null comment '费用类型',
    remark    text        null comment '摘要',
    bill      text        null comment '票据数量',
    je        text        null comment '金额',
    org_id    varchar(50) null comment '组织机构识别码'
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index b_c_75682_d_90784_run_id
    on b_c_75682_d_90784 (run_id);

create table b_duty
(
    id        bigint auto_increment comment '主键'
        primary key,
    flow_id   varchar(50)             null comment '关联流程',
    run_id    varchar(50)             null comment 'bpm流水标识',
    d_86833   varchar(50)             null comment '填表日期',
    d_48717   varchar(50) default 'A' null comment '值班类型',
    d_32820   varchar(50)             null comment '登记人',
    d_73579   varchar(50)             null comment '值班部门',
    d_49570   text                    null comment '值班事由',
    d_80406   text                    null comment '部门审批',
    d_112531  varchar(50)             null comment '部门签名',
    d_58011   text                    null comment 'CEO审批',
    d_80478   varchar(50)             null comment 'CEO签名',
    d_99915   text                    null comment '人事审批',
    d_90678   varchar(50)             null comment '人事签名',
    org_id    varchar(50)             null comment '组织机构识别码',
    signature varchar(50)             null comment '记录数字签名'
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index b_duty_run_id
    on b_duty (run_id);

create table b_leave
(
    id        bigint auto_increment comment '主键'
        primary key,
    flow_id   varchar(50)             null comment '关联流程',
    run_id    varchar(50)             null comment 'bpm流水标识',
    d_51281   varchar(50)             null comment '申请人',
    d_53647   varchar(50)             null comment '申请部门',
    d_59871   varchar(50)             null comment '申请时间',
    d_65597   varchar(50) default 'A' null comment '请假类型',
    d_32812   text                    null comment '请假事由',
    d_95317   text                    null comment '部门审批',
    d_19997   varchar(50)             null comment '部门签字',
    d_21370   text                    null comment 'CEO审批',
    d_96396   varchar(50)             null comment 'CEO签名',
    d_106104  text                    null comment '人事审批',
    d_92536   varchar(50)             null comment '人事签名',
    org_id    varchar(50)             null comment '组织机构识别码',
    signature varchar(50)             null comment '记录数字签名'
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index b_leave_run_id
    on b_leave (run_id);

create table b_outattend
(
    id        bigint auto_increment comment '主键'
        primary key,
    flow_id   varchar(50) null comment '关联流程',
    run_id    varchar(50) null comment 'bpm流水标识',
    d_34394   varchar(50) null comment '申请人',
    d_9041    varchar(50) null comment '申请部门',
    d_19528   varchar(50) null comment '申请时间',
    d_20270   varchar(50) null comment '职务',
    d_66126   varchar(50) null comment '外出单位',
    d_83800   varchar(50) null comment '外出时间',
    d_89268   text        null comment '外出事由',
    d_73075   text        null comment '部门审批',
    d_112023  varchar(50) null comment '部门签名',
    d_59870   text        null comment 'CEO审批',
    d_70965   varchar(50) null comment 'CEO答名',
    d_32929   text        null comment '人事审批',
    d_65991   varchar(50) null comment '人事签名',
    org_id    varchar(50) null comment '组织机构识别码',
    signature varchar(50) null comment '记录数字签名'
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index b_outattend_run_id
    on b_outattend (run_id);

create table b_overtime
(
    id        bigint auto_increment comment '主键'
        primary key,
    flow_id   varchar(50) null comment '关联流程',
    run_id    varchar(50) null comment 'bpm流水标识',
    d_114855  varchar(50) null comment '申请人',
    d_47166   varchar(50) null comment '申请部门',
    d_111728  varchar(50) null comment '申请时间',
    d_96913   varchar(50) null comment '职务',
    d_100851  varchar(50) null comment '  加班时间 ',
    d_57410   varchar(50) null comment ' 加班地点',
    d_12652   text        null comment '加班事由',
    d_98773   text        null comment '部门审批',
    d_90790   varchar(50) null comment '部门签名',
    d_57761   text        null comment 'CEO审批',
    d_89322   varchar(50) null comment 'CEO签名',
    d_71113   text        null comment '人事审批',
    d_26848   varchar(50) null comment '人事签名',
    org_id    varchar(50) null comment '组织机构识别码',
    signature varchar(50) null comment '记录数字签名'
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index b_overtime_run_id
    on b_overtime (run_id);

create table b_travel
(
    id        bigint auto_increment comment '主键'
        primary key,
    flow_id   varchar(50)              null comment '关联流程',
    run_id    varchar(50)              null comment 'bpm流水标识',
    d_105528  varchar(50)              null comment '申请人',
    d_33923   varchar(50)              null comment '申请部门',
    d_16598   varchar(50)              null comment '申请时间',
    d_99076   varchar(50)              null comment '职务',
    d_77689   varchar(50)              null comment '出差地点',
    d_81549   varchar(50)              null comment '出差时间',
    d_61278   varchar(50) default '0'  null comment '预计费用',
    d_97370   text                     null comment '出差事由',
    d_62551   text                     null comment '部门审批',
    d_41897   varchar(50)              null comment '部门签名',
    d_41666   text                     null comment 'CEO审批',
    d_27491   varchar(50)              null comment 'CEO签名',
    d_37901   text                     null comment '人事审批',
    d_94004   varchar(50)              null comment '人事签名',
    org_id    varchar(50)              null comment '组织机构识别码',
    d_30552   varchar(50)              null comment '申请人',
    d_83180   varchar(50)              null comment '申请部门',
    d_117109  varchar(50) default '[]' null comment '用印类型',
    d_101639  varchar(50)              null comment '用印数量',
    d_97208   varchar(50)              null comment '申请标题',
    d_23441   text                     null comment '申请事由',
    d_76875   text                     null comment '部门审批',
    d_96310   varchar(50)              null comment '审批意见',
    d_68719   text                     null comment 'CEO审批',
    d_90458   varchar(50)              null comment '审批意见',
    signature varchar(50)              null comment '记录数字签名'
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index b_travel_run_id
    on b_travel (run_id);

create table base_city
(
    id        bigint auto_increment comment 'Id'
        primary key,
    pid       int         null comment '层级',
    city_code varchar(50) null comment '城市编号',
    city_name varchar(50) null comment '城市名称',
    post_code varchar(50) null comment '编政编码',
    area_code varchar(50) null comment '区号'
)
    comment '城市编码' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create table base_file_data
(
    id               varchar(40)                                not null
        primary key,
    createdDateTime  varchar(32)  default '0001-01-01 00:00:00' not null,
    createdTimestamp bigint       default 0                     not null,
    isDeleted        int          default 0                     not null,
    updatedDateTime  varchar(32)  default '0001-01-01 00:00:00' not null,
    updatedTimestamp bigint       default 0                     not null,
    extension        varchar(50)  default ''                    not null,
    fullPath         varchar(800) default ''                    not null,
    fullPathName     varchar(850) default ''                    not null,
    md5              varchar(80)  default ''                    not null,
    nodePath         varchar(300) default ''                    not null,
    originalFullName varchar(300) default ''                    not null,
    originalName     varchar(280) default ''                    not null,
    rootPath         varchar(100) default ''                    not null,
    saveFullName     varchar(300) default ''                    not null,
    saveName         varchar(250) default ''                    not null,
    sha1             varchar(80)  default ''                    not null,
    size             bigint       default 0                     not null,
    type             varchar(10)  default ''                    not null,
    url              varchar(800) default ''                    not null,
    userId           varchar(40)  default ''                    not null
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create table base_group_head_data
(
    id               varchar(40)                                not null
        primary key,
    createdDateTime  varchar(32)  default '0001-01-01 00:00:00' not null,
    createdTimestamp bigint       default 0                     not null,
    isDeleted        int          default 0                     not null,
    updatedDateTime  varchar(32)  default '0001-01-01 00:00:00' not null,
    updatedTimestamp bigint       default 0                     not null,
    extension        varchar(50)  default ''                    not null,
    fullPath         varchar(800) default ''                    not null,
    fullPathName     varchar(850) default ''                    not null,
    md5              varchar(80)  default ''                    not null,
    nodePath         varchar(300) default ''                    not null,
    originalFullName varchar(300) default ''                    not null,
    originalName     varchar(280) default ''                    not null,
    rootPath         varchar(100) default ''                    not null,
    saveFullName     varchar(300) default ''                    not null,
    saveName         varchar(250) default ''                    not null,
    sha1             varchar(80)  default ''                    not null,
    size             bigint       default 0                     not null,
    type             varchar(10)  default ''                    not null,
    url              varchar(800) default ''                    not null,
    groupId          varchar(40)  default ''                    not null,
    userId           varchar(40)  default ''                    not null
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create table base_image_data
(
    id               varchar(40)                                not null
        primary key,
    createdDateTime  varchar(32)  default '0001-01-01 00:00:00' not null,
    createdTimestamp bigint       default 0                     not null,
    isDeleted        int          default 0                     not null,
    updatedDateTime  varchar(32)  default '0001-01-01 00:00:00' not null,
    updatedTimestamp bigint       default 0                     not null,
    extension        varchar(50)  default ''                    not null,
    fullPath         varchar(800) default ''                    not null,
    fullPathName     varchar(850) default ''                    not null,
    md5              varchar(80)  default ''                    not null,
    nodePath         varchar(300) default ''                    not null,
    originalFullName varchar(300) default ''                    not null,
    originalName     varchar(280) default ''                    not null,
    rootPath         varchar(100) default ''                    not null,
    saveFullName     varchar(300) default ''                    not null,
    saveName         varchar(250) default ''                    not null,
    sha1             varchar(80)  default ''                    not null,
    size             bigint       default 0                     not null,
    type             varchar(10)  default ''                    not null,
    url              varchar(800) default ''                    not null,
    userId           varchar(40)  default ''                    not null
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create table base_user_head_data
(
    id               varchar(40)                                not null
        primary key,
    createdDateTime  varchar(32)  default '0001-01-01 00:00:00' not null,
    createdTimestamp bigint       default 0                     not null,
    isDeleted        int          default 0                     not null,
    updatedDateTime  varchar(32)  default '0001-01-01 00:00:00' not null,
    updatedTimestamp bigint       default 0                     not null,
    extension        varchar(50)  default ''                    not null,
    fullPath         varchar(800) default ''                    not null,
    fullPathName     varchar(850) default ''                    not null,
    md5              varchar(80)  default ''                    not null,
    nodePath         varchar(300) default ''                    not null,
    originalFullName varchar(300) default ''                    not null,
    originalName     varchar(280) default ''                    not null,
    rootPath         varchar(100) default ''                    not null,
    saveFullName     varchar(300) default ''                    not null,
    saveName         varchar(250) default ''                    not null,
    sha1             varchar(80)  default ''                    not null,
    size             bigint       default 0                     not null,
    type             varchar(10)  default ''                    not null,
    url              varchar(800) default ''                    not null,
    userId           varchar(40)  default ''                    not null
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create table bi_excel_data
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)  null comment '填报记录唯一标识',
    title       varchar(100) null comment '填报标题',
    manage_id   varchar(50)  null comment '模版ID',
    data_json   longtext     null comment '填报的具体数据',
    version     varchar(50)  null comment '版本号',
    remark      varchar(400) null comment '备注说明',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment 'Excel填报记录' collate = utf8mb4_general_ci
                            row_format = DYNAMIC;

create index bi_e_d_r_i_index
    on bi_excel_data (record_id);

create table bi_excel_manage
(
    id             bigint auto_increment
        primary key,
    manage_id      varchar(50)  null comment '唯一标识',
    title          varchar(100) null comment '标题',
    sort_no        int          null comment '排序号',
    begin_time     varchar(20)  null comment '开始时间',
    end_time       varchar(20)  null comment '结束时间',
    bi_excel_sort  varchar(50)  null comment '所属分类',
    status         varchar(2)   null comment '状态',
    user_role      text         null comment '人员范围',
    dept_role      text         null comment '部门范围',
    level_role     text         null comment '职务范围',
    remark         varchar(400) null comment '备注说明',
    excel_template longtext     null comment '模版内容',
    create_time    varchar(20)  null,
    create_user    varchar(50)  null,
    org_id         varchar(50)  null
)
    comment 'Excel模版管理' collate = utf8mb4_general_ci
                            row_format = DYNAMIC;

create index bi_e_m_m_i_index
    on bi_excel_manage (manage_id);

create table bi_excel_sort
(
    id          bigint auto_increment
        primary key,
    sort_id     varchar(50)  null,
    name        varchar(50)  null comment '分类名称',
    sort_no     int          null comment '排序号',
    parent_id   varchar(50)  null comment '层级',
    remark      varchar(400) null comment '备注说明',
    create_user varchar(50)  null,
    create_time varchar(20)  null,
    org_id      varchar(50)  null
)
    comment 'Excel报表分类' collate = utf8mb4_general_ci
                            row_format = DYNAMIC;

create index bi_e_s_s_i_index
    on bi_excel_sort (sort_id);

create table big_data_api
(
    id          bigint auto_increment
        primary key,
    api_id      varchar(50)  null,
    api_code    varchar(50)  null comment '接口编号',
    title       varchar(50)  null comment '大屏接口名称',
    sort_no     int          null comment '排序号',
    method      varchar(10)  null comment '接口类型',
    params      varchar(200) null comment '接口参数',
    status      varchar(2)   null comment '1:启用0:停用',
    remark      varchar(400) null comment '备注说明',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '大屏数据接口' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create table big_data_chart
(
    id            bigint auto_increment
        primary key,
    record_id     varchar(50)  null,
    title         varchar(50)  null comment '图表名称',
    sort_no       int          null comment '排序号',
    item_id       varchar(50)  null comment '所属分类',
    item_key      varchar(50)  null comment '主标识',
    chart_key     varchar(50)  null comment '图表标识',
    category      varchar(50)  null comment '图表类别',
    category_name varchar(50)  null comment '图表类别名称',
    package_type  varchar(50)  null comment '图表包',
    chart_frame   varchar(50)  null comment '图表框架',
    image         varchar(50)  null comment '示意图',
    default_value text         null comment '默认值',
    remark        varchar(400) null comment '备注说明',
    status        varchar(2)   null comment '1:启用0:停用',
    create_time   varchar(20)  null,
    create_user   varchar(50)  null,
    org_id        varchar(50)  null
)
    comment '大屏图表项' collate = utf8mb4_general_ci
                         row_format = DYNAMIC;

create table big_data_item
(
    id          bigint auto_increment
        primary key,
    item_id     varchar(50)  null,
    sort_no     int          null comment '排序号',
    name        varchar(50)  null comment '图片类型名称',
    parent_id   varchar(50)  null comment '层级',
    remark      varchar(400) null comment '备注说明',
    icon        varchar(100) null comment '图标',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '大屏类型' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create table big_data_pro
(
    id          bigint auto_increment
        primary key,
    pro_id      varchar(50)  null comment '项目记录ID',
    title       varchar(100) null comment '项目名称',
    sort_no     int          null comment '排序号',
    layout_list text         null comment '项目页面布局',
    user_role   text         null comment '访问人员权限',
    dept_role   text         null comment '访问部门权限',
    level_role  text         null comment '访问职务权限',
    remark      varchar(400) null comment '备注说明',
    status      int          null comment '0:停用1:启用',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '大屏项目记录' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create table big_data_source
(
    id             bigint auto_increment
        primary key,
    sort_no        int          null,
    db_source_id   varchar(50)  null,
    db_source_name varchar(200) null,
    db_source_type varchar(30)  null,
    db_link        varchar(200) null,
    db_user_name   varchar(100) null,
    db_pass_word   varchar(100) null,
    remark         varchar(400) null,
    create_user    varchar(50)  null,
    create_time    varchar(20)  null,
    org_id         varchar(50)  null
)
    comment '大屏三方数据源' collate = utf8mb4_general_ci
                             row_format = DYNAMIC;

create table big_story
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)  null,
    title       varchar(255) null comment '事件标题',
    subheading  varchar(255) null comment '副标题',
    event_type  varchar(50)  null comment '大纪事类型',
    main_pic    varchar(200) null comment '大纪事主图',
    content     text         null comment '事件内容',
    attach_id   text         null comment '相关附件',
    happen_year varchar(20)  null comment '年度',
    happen_time varchar(20)  null comment '事件发生时间',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '大记事' collate = utf8mb4_general_ci
                     row_format = DYNAMIC;

create index BIG_S_RECORD_ID_INDEX
    on big_story (record_id);

create table book_mark
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)  null,
    content     varchar(520) null,
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '工作便签' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create table bpm_child_step
(
    id               bigint auto_increment
        primary key,
    step_id          varchar(50) null comment '所属流程步骤Id',
    flow_id          varchar(50) null comment '所属流程Id',
    child_flow_id    varchar(50) null comment '关联的子流程ID',
    data_mapping     text        null comment '父流程数据映射到子流程中去',
    end_opt          varchar(2)  null comment '子流程结束后执行',
    copy_public_file varchar(2)  null comment '是否拷贝公共附件',
    create_time      varchar(20) null,
    create_user      varchar(50) null,
    org_id           varchar(50) null
)
    comment '子流程步骤扩展' collate = utf8mb4_general_ci
                             row_format = DYNAMIC;

create index bpm_c_p_c_f_i_index
    on bpm_child_step (child_flow_id);

create index bpm_c_p_p_i_index
    on bpm_child_step (step_id);

create table bpm_collect
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)            null comment '收藏ID',
    run_id      varchar(50)            null comment '相关流程Id',
    by_name     varchar(200)           null comment '流程别名',
    remark      varchar(400)           null comment '备注',
    box_id      varchar(50)            null comment '收藏分类',
    model       varchar(2) default '0' null comment '0:工作流程1:公文',
    create_time varchar(20)            null,
    create_user varchar(50)            null,
    org_id      varchar(50)            null
)
    comment '流程收藏' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index b_c_r_i_index
    on bpm_collect (run_id);

create index b_c_r_record
    on bpm_collect (record_id);

create table bpm_collect_box
(
    id          bigint auto_increment
        primary key,
    box_id      varchar(50)            null,
    sort_no     int                    null comment '排序号',
    box_name    varchar(50)            null comment '收藏分类名称',
    parent_id   varchar(50)            null comment '层级标识',
    model       varchar(2) default '0' null comment '0:工作流程1:公文',
    is_doc      varchar(2)             null comment '1:发文2:收文',
    create_time varchar(20)            null,
    create_user varchar(50)            null,
    org_id      varchar(50)            null
)
    comment '流程收藏分类' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index b_c_b_i_index
    on bpm_collect_box (box_id);

create index b_c_b_name
    on bpm_collect_box (box_name);

create table bpm_comm_idea
(
    id          bigint auto_increment
        primary key,
    idea_id     varchar(50)            null comment '常用会签意见唯一标识',
    sort_no     int                    null comment '排序号',
    idea_text   varchar(200)           null comment '意见内容',
    status      varchar(2) default '1' null comment '状态1:有效0:失效',
    create_time varchar(20)            null,
    create_user varchar(50)            null,
    org_id      varchar(50)            null
)
    comment '常用会签意见' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create table bpm_data_capture
(
    id           bigint auto_increment
        primary key,
    record_id    varchar(50)  null,
    title        varchar(100) null comment '流程数据采集标题',
    sort_no      int          null comment '排序号',
    flow_id      varchar(50)  null comment '流程Id',
    data_map     varchar(400) null comment '流程数据对应关系',
    target_table varchar(50)  null comment '目标数据表名称',
    status       varchar(2)   null comment '0:禁用1:启用',
    remark       varchar(400) null comment '备注说明',
    create_time  varchar(20)  null,
    create_user  varchar(50)  null,
    org_id       varchar(50)  null
)
    comment '流程数据采集配置' collate = utf8mb4_general_ci
                               row_format = DYNAMIC;

create table bpm_delegate
(
    id          bigint auto_increment
        primary key,
    delegate_id varchar(50)            null comment '唯一标识',
    flow_id     varchar(50)            null comment 'BPM流程标识',
    begin_time  varchar(20)            null comment '开始时间',
    end_time    varchar(20)            null comment '结束时间',
    from_id     varchar(50)            null comment '委托人',
    to_id       varchar(50)            null comment '受托人',
    msg_type    varchar(50)            null comment '消息提醒方式',
    status      varchar(2)             null comment '当前状态1:有效0:失效',
    remark      varchar(200)           null comment '说明',
    model       varchar(2) default '0' null comment '0:工作流程1:公文',
    create_user varchar(50)            null comment '创建人',
    create_time varchar(20)            null comment '创建时间',
    org_id      varchar(50)            null
)
    comment '流程委托设置' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index bpm_d_b_t_index
    on bpm_delegate (begin_time);

create index bpm_d_d_i_index
    on bpm_delegate (delegate_id);

create index bpm_d_e_t_index
    on bpm_delegate (end_time);

create index bpm_d_f_i_index
    on bpm_delegate (from_id);

create index bpm_d_f_in_index
    on bpm_delegate (flow_id);

create index bpm_d_t_i_index
    on bpm_delegate (to_id);

create table bpm_engine
(
    id           bigint auto_increment
        primary key,
    engine_id    varchar(50)            null,
    sort_no      int                    null,
    title        varchar(255)           null comment '业务逻辑说明',
    flow_id      varchar(50)            null comment 'BPM分类',
    step_id      varchar(50)            null comment '步骤ID',
    db_source_id varchar(50)            null comment '数据源',
    remark       varchar(400)           null comment '备注',
    sql_str      text                   null comment '执行SQL',
    status       varchar(2)             null comment '是否停用，0：停用 1：启用',
    model        varchar(2) default '0' null comment '0:工作流程1:公文',
    create_time  varchar(20)            null,
    create_user  varchar(50)            null,
    org_id       varchar(50)            null
)
    comment '流程引擎' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index bmp_en_e_i_index
    on bpm_engine (engine_id);

create index bpm_b_f_i_index
    on bpm_engine (flow_id);

create table bpm_flow
(
    id                bigint auto_increment
        primary key,
    flow_id           varchar(50)            null comment '流程ID',
    sort_no           int                    null comment '排序号',
    flow_name         varchar(100)           null comment '流程名称',
    form_id           varchar(50)            null comment '表单id',
    flow_sort         varchar(50)            null comment '流程层级关联ID',
    free_to_other     varchar(2)             null comment '委托规则',
    doc_num_rule      varchar(100)           null comment '工作流中是否可以使用附件',
    begin_doc_num     varchar(200)           null comment '工作流文号',
    end_to_send       varchar(1000)          null comment '流程结束是传阅人员',
    query_role        text                   null comment '查询权限',
    manage_role       text                   null comment '管理权限',
    remark            varchar(400)           null comment '备注说明',
    print_field       varchar(500)           null comment '可打印字段',
    read_flag         varchar(5)             null,
    attach_role       varchar(5)             null comment '附件权限',
    print_flag        varchar(1)             null comment '打印标记',
    status            varchar(2)             null comment '0：启用中1：停用',
    print_template    varchar(2)             null comment '是否启用打印模板',
    temp_org_id       varchar(50)            null comment '是否启用虑拟组织',
    user_level_flag   varchar(2)             null comment '是否启用行政级别审批',
    water_mark        varchar(2)             null comment '是否开记水印',
    prefix_water_mark varchar(50)            null comment '水印前缀',
    exp_role          varchar(10)            null comment '导出权限',
    is_revoke         varchar(2)             null comment '是否可中途撤销0:不可以撤销1:可以撤销',
    flow_type         varchar(2) default '0' null comment '0:正常流程,1:自由灵活',
    idea_text_flag    varchar(2) default '0' null comment '0:回退时会签意见不必填1:回退时会签意见必填',
    model             varchar(2) default '0' null comment '0:工作流程1:公文',
    is_doc            varchar(2) default '0' null comment '0:bpm1:发文2:收文',
    auto_sealed       varchar(2) default '0' null comment '是否自动归档0:手动1:自动',
    create_time       varchar(20)            null comment '流程创建时间',
    create_user       varchar(50)            null comment '流程的创建人',
    org_id            varchar(50)            null
)
    comment '流程基本信息' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index bpm_f_fl_i_index
    on bpm_flow (flow_id);

create table bpm_form
(
    id            bigint auto_increment,
    form_id       varchar(50)            null comment '表单ID',
    sort_no       int                    null comment '排序号',
    form_title    varchar(50)            null comment '表单名称',
    table_name    varchar(50)            not null comment '数据库表名',
    widget_list   longtext               null comment '表单字段列表',
    field_list    text                   null comment '字段列表',
    form_config   text                   null comment '表单配置',
    version       varchar(50)            null comment '表单版本',
    data_log_flag varchar(2)             null comment '是否开启表单数据日志',
    form_type     varchar(2)             null comment '0:自创建表单1:系统内置表单',
    remark        varchar(300)           null comment '备注说明',
    attach_id     varchar(50)            null comment '工作流WORD模版',
    html_template text                   null comment '自定义工作详情模版',
    model         varchar(2) default '0' null comment '0:工作流程1:公文',
    create_time   varchar(20)            null comment '创建时间',
    create_user   varchar(20)            null comment '创建时',
    org_id        varchar(50)            null comment '组织机构ID',
    primary key (id, table_name)
)
    comment '流程表单' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index bpm_f_f_i_index
    on bpm_form (form_id);

create table bpm_form_template
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(255) null,
    sort_no     int          null comment '排序号',
    model       varchar(2)   null comment '流程类型',
    title       varchar(100) null comment '表单标题',
    form_json   text         null comment '表单内容',
    status      varchar(2)   null comment '状态1:启用0:禁用',
    remark      varchar(400) null comment '备注说明',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '流程表单模版记录' collate = utf8mb4_general_ci
                               row_format = DYNAMIC;

create table bpm_form_version
(
    id            bigint auto_increment
        primary key,
    version_id    varchar(50)  null comment '表单版本唯一标识号',
    title         varchar(100) null comment '表单名称',
    form_id       varchar(50)  null comment '关联表单Id',
    widget_list   text         null comment '表单组件列表',
    field_list    text         null comment '表单字段列表',
    form_config   text         null comment '表单详情',
    remark        varchar(150) null comment '备注说明',
    attach_id     varchar(50)  null comment '导出模版相关附件',
    html_template text         null comment '打印导出html模版',
    create_time   varchar(20)  null comment '创建时间',
    create_user   varchar(50)  null comment '创建人',
    org_id        varchar(50)  null
)
    comment '流程表单版本记录' collate = utf8mb4_general_ci
                               row_format = DYNAMIC;

create index bpm_f_v_f_i_index
    on bpm_form_version (form_id);

create index bpm_f_v_v_i_index
    on bpm_form_version (version_id);

create table bpm_from_org
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)  null,
    org_type    varchar(2)   null comment '类型',
    from_org    varchar(200) null comment '组织名称',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '收发文单位' collate = utf8mb4_general_ci
                         row_format = DYNAMIC;

create table bpm_interface
(
    id              bigint auto_increment
        primary key,
    sort_no         int                    null,
    interface_id    varchar(50)            null,
    title           varchar(200)           null comment '接口名称',
    status          varchar(2)             null comment '0:停用1:启用',
    flow_id         varchar(50)            null comment '关联流程',
    step_id         varchar(50)            null comment '相关步骤',
    after_or_before varchar(2)             null comment '执行时机',
    api_url         varchar(400)           null comment '接口url地址',
    request_type    varchar(2)             null comment '请求协议 http https',
    method_type     varchar(2)             null comment '请求方式Post Get',
    remark          varchar(400)           null comment '备注说明',
    model           varchar(2) default '0' null comment '0:工作流程1:公文',
    create_time     varchar(20)            null,
    create_user     varchar(50)            null,
    org_id          varchar(50)            null
)
    comment '流程第三方接口' collate = utf8mb4_general_ci
                             row_format = DYNAMIC;

create index bpm_b_r_r_i_index
    on bpm_interface (interface_id);

create table bpm_link
(
    id           bigint auto_increment
        primary key,
    record_id    varchar(50) null,
    run_id       varchar(50) null comment '当前流程唯一标识',
    link_bpm_str text        null,
    create_time  varchar(20) null,
    create_user  varchar(50) null,
    org_id       varchar(50) null
)
    comment '流程关联记录' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index b_l_ri
    on bpm_link (run_id);

create table bpm_link_user
(
    id                 bigint auto_increment
        primary key,
    record_id          varchar(50)  null,
    run_id             varchar(50)  null comment '流程唯一标识',
    next_user          varchar(50)  null comment '流程当前办理人员',
    pre_step_id        varchar(50)  null comment '前驱步骤ID',
    send_to_user       text         null comment '流程抄送人员',
    remind_next_user   varchar(10)  null comment '提醒流程下一步审批人员',
    remind_create_user varchar(10)  null comment '提醒流程创建人',
    remind_participant varchar(10)  null comment '提醒流程参与人员',
    msg_content        varchar(400) null comment '消息内容',
    create_time        varchar(20)  null comment '创建时间',
    create_user        varchar(50)  null comment '创建人',
    org_id             varchar(50)  null
)
    comment '顺序步骤流程表' collate = utf8mb4_general_ci
                             row_format = DYNAMIC;

create index b_l_u_r_index
    on bpm_link_user (run_id);

create table bpm_list
(
    id               bigint auto_increment
        primary key,
    run_id           varchar(50)            null comment '流水号',
    flow_title       varchar(100)           null comment '流程标题',
    end_time         varchar(50)            null comment '流程结束时间',
    end_step_id      varchar(50)            null comment '执行结束的步骤ID',
    del_flag         varchar(2)             null comment '逻辑 删除 标识',
    follow           text                   null comment '关注人员',
    urgency          varchar(2)             null comment '紧急程度',
    op_user_str      text                   null comment '参与人员',
    status           varchar(2)             null comment '结束状态',
    flow_id          varchar(50)            null comment '流程ID',
    run_attach       text                   null comment '流程的共公附件',
    parent_run_id    varchar(50)            null comment '用于子流程处理，父流程ID',
    parent_step_id   varchar(50)            null comment '父流程的步骤ID',
    form_version     varchar(50)            null comment '表单版本',
    model            varchar(2) default '0' null comment '0:工作流程1:公文',
    is_doc           varchar(2) default '0' null comment '1:发文2:收文',
    classified_level varchar(2)             null comment '涉密等级',
    from_org         varchar(200)           null comment '发文单位',
    create_time      varchar(50)            null comment '流程发起时间',
    create_user      varchar(50)            null comment '流程发起人',
    org_id           varchar(50)            null
)
    comment '流程主表' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index bpm_l_c_t_index
    on bpm_list (create_time);

create index bpm_l_e_t_index
    on bpm_list (end_time);

create index bpm_l_f_i_index
    on bpm_list (flow_id);

create index bpm_l_r_i_index
    on bpm_list (run_id);

create table bpm_number
(
    id            bigint auto_increment
        primary key,
    record_id     varchar(50)  null,
    sort_no       int          null comment '排序号',
    model         varchar(2)   null comment '0:流程1:收发文',
    title         varchar(100) null comment '文号规则名称',
    rule          varchar(100) null comment '文号规则',
    start_num     int          null comment '文号起始号',
    current_num   int          null comment '当前序号',
    format_length int          null comment '文号编号长度',
    remark        varchar(400) null comment '备注',
    create_time   varchar(20)  null,
    create_user   varchar(50)  null,
    org_id        varchar(50)  null
)
    comment '流程文号表' collate = utf8mb4_general_ci
                         row_format = DYNAMIC;

create index b_n_c_i_index
    on bpm_number (record_id);

create table bpm_plugins
(
    id          bigint auto_increment
        primary key,
    plugins_id  varchar(50)            null comment '插件唯一标识',
    sort_no     int                    null comment '排序号',
    title       varchar(50)            null comment '插件名称',
    pack_name   varchar(500)           null comment '注册用于表示,在那个业务场景下',
    class_name  varchar(50)            null comment '插件的类名',
    method      varchar(50)            null comment '方法名',
    status      varchar(2)             null comment '0:正常,1:停用',
    remark      varchar(400)           null comment '备注',
    model       varchar(2) default '0' null comment '0:工作流程1:公文',
    is_sys      varchar(2)             null comment '是否为系统内置1:系统内置0:用户自建',
    create_time varchar(20)            null,
    create_user varchar(50)            null,
    org_id      varchar(50)            null
)
    comment '流程插件表' collate = utf8mb4_general_ci
                         row_format = DYNAMIC;

create index bpm_p_r_p_i_index
    on bpm_plugins (plugins_id);

create table bpm_quick
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50) null,
    flow_id     text        null comment '流程Id',
    create_time varchar(20) null,
    create_user varchar(50) null,
    org_id      varchar(50) null
)
    comment '快捷流程记录' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create table bpm_read_field_role
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)  null,
    flow_id     varchar(50)  null comment '流程Id',
    sort_no     int          null comment '排序号',
    account_id  varchar(50)  null comment '人员账号',
    hide_field  text         null comment '隐藏字段',
    status      varchar(2)   null comment '0:禁用1:启用',
    remark      varchar(400) null comment '备注说明',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '流程查看时字段权限' collate = utf8mb4_general_ci
                                 row_format = DYNAMIC;

create table bpm_report
(
    id           bigint auto_increment
        primary key,
    sort_no      int                    null comment '排序号',
    report_id    varchar(50)            null comment '报表唯一标识',
    title        varchar(100)           null comment '报表标题',
    flow_id      varchar(50)            null comment '关联流程ID',
    table_head   text                   null comment '统计表的表头与字段对应关系',
    query_fields text                   null comment '查询字符',
    total_flag   varchar(2)             null comment '统计方式',
    user_role    text                   null comment '人员权限',
    dept_role    text                   null comment '部门权限',
    level_role   text                   null comment '职务权限',
    remark       varchar(400)           null comment '备注说明',
    status       varchar(2) default '1' null comment '1:启用0:停用',
    export_flag  varchar(2)             null comment '是否可以导出',
    model        varchar(2) default '0' null comment '0:工作流程1:公文',
    create_time  varchar(20)            null,
    create_user  varchar(50)            null,
    org_id       varchar(50)            null
)
    comment '流程报表' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index BPM_B_T_FLOW_ID_INDEX
    on bpm_report (flow_id);

create index BPM_B_T_TEMPLATE_ID_INDEX
    on bpm_report (report_id);

create table bpm_run_field_role
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50) null,
    run_id      varchar(50) null comment '流程唯一标识',
    hide_field  text        null comment '隐藏字段',
    create_time varchar(20) null comment '创建时间',
    create_user varchar(50) null comment '创建人',
    org_id      varchar(50) null
)
    comment '流程查看人员时隐藏字段权限' collate = utf8mb4_general_ci
                                         row_format = DYNAMIC;

create table bpm_run_log
(
    id          bigint auto_increment
        primary key,
    log_id      varchar(50)  null,
    log_type    varchar(5)   null,
    flow_id     varchar(50)  null,
    form_id     varchar(50)  null,
    run_id      varchar(50)  null,
    step_run_id varchar(50)  null,
    step_id     varchar(50)  null,
    remark      varchar(400) null,
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '流程运行日志' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index bpm_r_l_c_t_index
    on bpm_run_log (create_time);

create index bpm_r_l_f_i_index
    on bpm_run_log (flow_id);

create index bpm_r_l_f_in_index
    on bpm_run_log (form_id);

create index bpm_r_l_l_i_index
    on bpm_run_log (log_id);

create index bpm_r_l_p_i_index
    on bpm_run_log (step_id);

create index bpm_r_l_r_i_index
    on bpm_run_log (run_id);

create index bpm_r_l_r_p_i_index
    on bpm_run_log (step_run_id);

create table bpm_seal_sign
(
    id             bigint auto_increment
        primary key,
    seal_sign_id   varchar(50)            null,
    sort_no        int                    null comment '排序号',
    title          varchar(100)           null comment '签名标题',
    seal_sign_byte text                   null,
    password       varchar(50)            null comment '签名使用密码',
    sign           varchar(200)           null,
    account_id     varchar(50)            null,
    status         varchar(2)             null comment '1:启用0:禁用',
    remark         varchar(200)           null comment '备注说明',
    model          varchar(2) default '0' null comment '0:工作流程1:公文',
    create_time    varchar(20)            null,
    create_user    varchar(50)            null,
    org_id         varchar(50)            null
)
    comment '流程签章表' collate = utf8mb4_general_ci
                         row_format = DYNAMIC;

create index bpm_s_s_s_s_i_index
    on bpm_seal_sign (seal_sign_id);

create table bpm_sealed_list
(
    id               bigint auto_increment
        primary key,
    old_id           bigint       null comment '流水号',
    sealed_year      varchar(20)  null comment '年度',
    sealed_list_id   varchar(255) null comment '记录Id',
    run_id           varchar(50)  null comment '流水号',
    model            varchar(2)   null comment '0:工作流程1:公文',
    flow_title       varchar(200) null comment '流程标题',
    end_time         varchar(50)  null comment '流程结束时间',
    del_flag         varchar(2)   null comment '逻辑 删除 标识',
    follow           text         null comment '关注人员',
    urgency          varchar(2)   null comment '紧急程度',
    op_user_str      text         null comment '参与人员',
    op_user_name     text         null comment '参与人员姓名',
    status           varchar(2)   null comment '结束状态',
    flow_id          varchar(50)  null comment '流程ID',
    attach           text         null comment '流程的共公附件',
    parent_run_id    varchar(50)  null comment '用于子流程处理，父流程ID',
    parent_step_id   varchar(50)  null comment '父流程的步骤ID',
    end_step_id      varchar(50)  null comment '结束步骤Id',
    form_version     varchar(50)  null comment '表单版本',
    is_doc           varchar(2)   null comment '1发文2:收文',
    create_user_name varchar(50)  null comment '创建人',
    classified_level varchar(2)   null comment '涉密等级',
    sealed_time      varchar(20)  null comment '封存时间',
    sealed_user      varchar(50)  null comment '封存人',
    create_time      varchar(50)  null comment '流程发起时间',
    create_user      varchar(50)  null comment '流程发起人',
    org_id           varchar(50)  null
)
    comment '流程档归主表' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index bpm_s_c_t_index
    on bpm_sealed_list (create_time);

create index bpm_s_e_t_index
    on bpm_sealed_list (end_time);

create index bpm_s_f_i_index
    on bpm_sealed_list (flow_id);

create index bpm_s_r_i_index
    on bpm_sealed_list (run_id);

create table bpm_sealed_step
(
    id                bigint auto_increment
        primary key,
    sealed_step_id    varchar(50) null comment '记录Id',
    flow_id           varchar(50) null comment '流程Id',
    sealed_year       varchar(20) null comment '存档年度',
    step_run_id       varchar(50) null comment '执行步骤的唯一标识',
    run_id            varchar(50) null comment '流程流水号',
    step_id           varchar(50) null comment '系统设计的步骤号',
    step_name         varchar(50) null,
    op_flag           varchar(2)  null comment '0允许转交一步，1直接完成',
    account_id        varchar(20) null comment '操作都账号',
    account_user_name varchar(50) null,
    rec_time          varchar(20) null comment '接收时间',
    end_time          varchar(20) null comment '步骤办结时间',
    pass_status       varchar(2)  null comment '0不通过，1通过',
    status            varchar(2)  null comment '步骤状态',
    idea_text         text        null comment '审批时的主观意见',
    follow            varchar(2)  null comment '是否关注',
    wait_type         varchar(2)  null comment '0:前加签,1:后加签',
    wait_process      varchar(50) null comment '等待办理完成的步骤RUN_PRCS_ID',
    step_attach       text        null comment '附件ID',
    send_id           varchar(50) null comment '转交的步骤ID',
    gather_parent_id  varchar(50) null comment '并发父亲节点RUN_PROCESS_ID',
    create_type       varchar(5)  null comment '0:前加签,1:后加签,2:回退,3:收回4:管理员转交,10：业务系统创建',
    create_user       varchar(50) null comment '创建人',
    create_user_name  varchar(50) null,
    create_time       varchar(20) null comment '待办步骤创建时间',
    sealed_time       varchar(20) null comment '封存时间',
    sealed_user       varchar(50) null comment '封存人',
    signature         varchar(50) null comment '记录数字签名',
    org_id            varchar(50) null
)
    comment '流程归档步骤表' collate = utf8mb4_general_ci
                             row_format = DYNAMIC;

create index bpm_s_p_a_i_index
    on bpm_sealed_step (account_id);

create index bpm_s_p_c_t_index
    on bpm_sealed_step (create_time);

create index bpm_s_p_e_t_index
    on bpm_sealed_step (end_time);

create index bpm_s_p_p_i_index
    on bpm_sealed_step (step_id);

create index bpm_s_p_r_i_index
    on bpm_sealed_step (run_id);

create index bpm_s_p_r_p_i_index
    on bpm_sealed_step (step_run_id);

create index bpm_s_p_r_t_index
    on bpm_sealed_step (rec_time);

create table bpm_send_to
(
    id          bigint auto_increment
        primary key,
    send_to_id  varchar(50) null comment '记录唯一标识',
    run_id      varchar(50) null comment 'BPM流程ID',
    status      varchar(2)  null comment '0:未查阅1已查阅',
    account_id  varchar(50) null comment '接收人',
    rev_time    varchar(20) null comment '查阅时间',
    model       varchar(2)  null comment '0:工作流程1:公文',
    create_time varchar(20) null,
    create_user varchar(50) null,
    org_id      varchar(50) null
)
    comment '流程抄送表' collate = utf8mb4_general_ci
                         row_format = DYNAMIC;

create index bpm_s_t_a_i_index
    on bpm_send_to (account_id);

create index bpm_s_t_c_t_index
    on bpm_send_to (create_time);

create index bpm_s_t_r_i_index
    on bpm_send_to (run_id);

create index bpm_s_t_s_i_index
    on bpm_send_to (send_to_id);

create table bpm_sort
(
    id          bigint auto_increment
        primary key,
    sort_id     varchar(50)            null comment '分类的维一标识',
    name        varchar(50)            null comment '分类名称',
    manager_id  varchar(50)            null,
    parent_id   varchar(50)            null comment '父级分类',
    sort_no     int                    null comment '排序号',
    sys_flag    varchar(2)             null comment '0:用户自建，1:系统内置',
    model       varchar(2) default '0' null comment '0:工作流程1:公文',
    create_time varchar(20)            null,
    create_user varchar(50)            null,
    org_id      varchar(50)            null
)
    comment '流程分类' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index bpm_b_l_i_index
    on bpm_sort (parent_id);

create index bpm_s_b_s_i_index
    on bpm_sort (sort_id);

create table bpm_step
(
    id                   bigint auto_increment
        primary key,
    step_id              varchar(50)                null comment '步骤唯一标识',
    flow_id              varchar(50)                null comment 'BPM流程维一标识',
    sort_no              int                        null comment '排序字段',
    step_name            varchar(50)                null comment '步骤名称',
    ico                  varchar(50)                null comment '图标',
    next_step            text                       null comment '下一步骤集合',
    step_type            varchar(50)                null comment '步骤类型1:开始2:结束,3为普通..',
    step_left            varchar(10)                null comment 'X坐标',
    step_top             varchar(10)                null comment 'Y坐标',
    add_step             varchar(2)                 null comment '是否可以加签:0不允许,1:前加签,2:后加签,3:前后加签',
    attach_role          varchar(2)                 null comment '会签附件权限',
    public_file_role     varchar(2)                 null comment '附件权限',
    user_role            text                       null comment '经办人员',
    dept_role            text                       null comment '经办部门',
    level_role           text                       null comment '经办行政级别',
    writer_field         text                       null comment '可写字段',
    child_table_role     text                       null comment '子表权限',
    child_table_row_role text                       null comment '子表列权限',
    concurrent_flag      varchar(2)                 null comment '并发标记',
    gather_flag          varchar(2)                 null comment '0:随意1:合并2:强制',
    auto_user_model      varchar(50)   default '1'  null comment '自动选人方式',
    rule_type            varchar(50)                null comment '自动选人规则',
    default_auto_other   varchar(500)               null comment '其它自动默认',
    default_auto         varchar(50)                null comment '自动默认',
    child_flow           varchar(50)                null comment '关联的子流程ID',
    wait_step_id         varchar(500)               null comment '等待的步骤(多个)',
    parent_wait          varchar(2)                 null comment '是否等待0:不等待,1:等待指定步骤完成2:全部步骤完成',
    public_file          varchar(100)               null comment '公共附件权限',
    go_back              varchar(2)                 null comment '是否可以回退',
    follow               varchar(2)                 null comment '是否可以关注',
    pass_time            decimal(5, 2) default 0.00 null comment '办理时限',
    hide_field           varchar(500)               null comment '隐藏字段',
    sms_config           varchar(200)               null comment '步骤转交时的提醒方式',
    idea_yes_or_no       varchar(2)                 null comment '客观意见',
    before_class         varchar(200)               null comment '步骤执行前的插件类',
    before_param         varchar(500)               null comment 'BPM插件参数',
    after_class          varchar(200)               null comment '步骤执行完成后的插件类名',
    after_param          varchar(500)               null comment 'BPM插件参数',
    op_rule              varchar(2)                 null comment '0,明确主办人1，先接收为主办，2后接收为主办',
    change_title         varchar(1)                 null comment '是不是可以修改BPM标题',
    auto_send_type       varchar(1)                 null comment '步骤结束后提醒方式',
    auto_send_user       varchar(255)               null comment '步骤结束提醒人员',
    send_to_role         varchar(2)                 null comment '当前步骤是否有权限抄送0:无权限1:有权限',
    remark               varchar(100)               null comment '备注说明',
    approval             varchar(2)                 null comment '审批意见是否可以查看',
    approval_flag        varchar(2)                 null comment '1：可以会签 0：禁止会签2：强制会签',
    pass_end_flag        varchar(2)                 null comment '按审批意见结束流程0：否，1：是',
    user_level           varchar(50)                null comment '行政级别',
    remind_create_user   varchar(200)               null comment '提醒发起人权限',
    remind_participant   varchar(200)               null comment '提醒流程参与权限',
    remind_next_user     varchar(200)               null comment '提醒下一步流程办理人',
    change_user          varchar(2)    default '1'  null comment '是否可以改变经办人',
    same_jump            varchar(2)    default '0'  null comment '0:正常执行1:允许跳跃',
    x_upload_role        varchar(2)    default '1'  null comment '表单附件非编辑状态权限设置',
    do_rule              varchar(2)    default '0'  null comment '0:正常执行1:主办先办2:经办先办',
    state                varchar(10)   default '1'  null comment '1启用,0禁用',
    bpm_link_flag        varchar(2)    default '0'  null comment '0:禁用流程关联1:可见流程关联2:可编辑流程关联',
    create_user          varchar(50)                null comment '创建人',
    create_time          varchar(20)                null comment '创建时间',
    org_id               varchar(50)                null
)
    comment '流程步骤设置' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index bom_s_s_i_index
    on bpm_step (step_id);

create index bpm_s_flow_i_index
    on bpm_step (flow_id);

create table bpm_step_condition
(
    id             bigint auto_increment
        primary key,
    condition_id   varchar(50)  null comment '条件ID',
    flow_id        varchar(50)  null comment '流程ID',
    from_id        varchar(50)  null comment '流程步骤ID',
    to_id          varchar(50)  null comment '下一步ID',
    label          varchar(50)  null comment '条件名称',
    step_condition varchar(100) null comment '条件规则',
    condition_item text         null comment '条件子项',
    remark         varchar(200) null comment '说明',
    create_time    varchar(20)  null comment '创建时间',
    create_user    varchar(50)  null comment '创建人',
    org_id         varchar(50)  null
)
    comment '流程步骤条件' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create table bpm_step_preset
(
    id                 bigint auto_increment
        primary key,
    record_id          varchar(50)  null,
    run_id             varchar(50)  null comment '流程标识',
    pre_step_id        varchar(50)  null comment '前驱步骤ID',
    step_id            varchar(50)  null comment '关联步骤ID',
    op_user            varchar(50)  null comment '主办人员',
    other_user         varchar(50)  null comment '经办人员',
    send_to_user       text         null comment '抄送人员',
    remind_next_user   varchar(10)  null comment '提醒下一步人员',
    remind_create_user varchar(10)  null comment '提醒流程创建人员',
    remind_participant varchar(50)  null comment '提醒流程参与人员',
    msg_content        varchar(400) null comment '消息内容',
    create_time        varchar(20)  null,
    create_user        varchar(50)  null,
    org_id             varchar(50)  null
)
    comment '流程步骤预设' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create table bpm_step_run
(
    id               bigint auto_increment
        primary key,
    step_run_id      varchar(50)            null comment '执行步骤的唯一标识',
    flow_id          varchar(50)            null comment '关联流程Id',
    run_id           varchar(50)            null comment '流程流水号',
    step_id          varchar(50)            null comment '系统设计的步骤号',
    op_flag          varchar(2)             null comment '0允许转交一步，1直接完成',
    account_id       varchar(20)            null comment '操作都账号',
    rec_time         varchar(20)            null comment '接收时间',
    end_time         varchar(20)            null comment '步骤办结时间',
    pass_status      varchar(2)             null comment '0不通过，1通过',
    status           varchar(2)             null comment '步骤状态',
    idea_text        text                   null comment '审批时的主观意见',
    follow           varchar(2)             null comment '是否关注',
    wait_type        varchar(2)             null comment '0:前加签,1:后加签',
    wait_step        varchar(50)            null comment '等待办理完成的步骤RUN_PRCS_ID',
    step_attach      text                   null comment '附件ID',
    send_id          varchar(50)            null comment '转交的步骤ID',
    gather_parent_id varchar(50)            null comment '并发父亲节点RUN_PROCESS_ID',
    model            varchar(2) default '0' null comment '0:工作流程1:公文',
    link_step_id     varchar(50)            null comment '顺序步骤ID',
    pre_step_id      varchar(50)            null comment '预设步骤ID',
    create_type      varchar(5)             null comment '0:前加签,1:后加签,2:回退,3:收回4:管理员转交,10：业务系统创建',
    create_user      varchar(50)            null comment '创建人',
    create_time      varchar(20)            null comment '待办步骤创建时间',
    signature        varchar(50)            null comment '记录数字签名',
    org_id           varchar(50)            null
)
    comment '流程步骤运行记录' collate = utf8mb4_general_ci
                               row_format = DYNAMIC;

create index bpm_r_p_a_i_index
    on bpm_step_run (account_id);

create index bpm_r_p_c_t_index
    on bpm_step_run (create_time);

create index bpm_r_p_e_t_index
    on bpm_step_run (end_time);

create index bpm_r_p_p_i_index
    on bpm_step_run (step_id);

create index bpm_r_p_r_i_index
    on bpm_step_run (run_id);

create index bpm_r_p_r_p_i_index
    on bpm_step_run (step_run_id);

create index bpm_r_p_r_t_index
    on bpm_step_run (rec_time);

create table bpm_step_run_reply
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)  null,
    run_id      varchar(50)  null comment '流程唯一标识',
    step_run_id varchar(50)  null comment '流程运行步骤ID',
    content     varchar(400) null comment '步骤会签意见回复',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '流程会签回复' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index b_s_r_r_r_i
    on bpm_step_run_reply (run_id);

create index b_s_r_r_r_s
    on bpm_step_run_reply (step_run_id);

create table bpm_template
(
    id            bigint auto_increment
        primary key,
    template_id   varchar(50)            null,
    sort_no       int                    null comment '排序号',
    flow_id       varchar(50)            null comment '关联流程',
    step_id       varchar(50)            null comment '关联步骤',
    template_name varchar(100)           null comment '模版名称',
    status        varchar(2)             null comment '可用状态',
    attach_id     varchar(50)            null comment '模版文件',
    data_binding  text                   null comment '字段对应关系',
    remark        varchar(400)           null comment '备注说明',
    model         varchar(2) default '0' null comment '0:工作流程1:公文',
    create_user   varchar(50)            null,
    create_time   varchar(20)            null,
    org_id        varchar(50)            null
)
    comment '流程套红模版' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index bpm_t_f_i_index
    on bpm_template (flow_id);

create index bpm_t_t_i_index
    on bpm_template (template_id);

create table bpm_transfer_config
(
    id          bigint auto_increment
        primary key,
    sort_no     int                    null,
    record_id   varchar(50)            null,
    send_type   varchar(2)             null comment '0:公文上报1:公文下发',
    account_id  varchar(50)            null comment '对应操作人员账号',
    to_org_id   varchar(50)            null comment '接收者机构ID',
    flow_id     varchar(50)            null comment '流程ID',
    remark      varchar(400)           null comment '备注说明',
    model       varchar(2) default '0' null comment '0:流程1:收发文',
    create_time varchar(20)            null comment '创建时间',
    create_user varchar(50)            null comment '创建人',
    org_id      varchar(50)            null comment '对应的组织机构'
)
    comment '公文传输配置' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index doc_s_c_a_i_index
    on bpm_transfer_config (account_id);

create index doc_s_c_c_i_index
    on bpm_transfer_config (record_id);

create index doc_s_c_f_i_index
    on bpm_transfer_config (flow_id);

create table bpm_transfer_record
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)  null,
    title       varchar(200) null comment '公文标题',
    doc_num     varchar(50)  null comment '文号',
    from_org_id varchar(50)  null comment '发送组织机构',
    to_org_id   varchar(50)  null comment '接收组织机构',
    account_id  varchar(50)  null comment '接收人',
    send_type   varchar(2)   null comment '传输类型',
    status      varchar(2)   null comment '接收状态',
    attach_id   text         null comment '正文',
    rev_time    varchar(20)  null comment '接收时间',
    remark      varchar(400) null comment '备注',
    model       varchar(2)   null comment '流程类型',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '公文传输记录' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index doc_s_r_a_i_index
    on bpm_transfer_record (account_id);

create index doc_s_r_c_t_index
    on bpm_transfer_record (create_time);

create index doc_s_r_r_i_index
    on bpm_transfer_record (record_id);

create table bpm_transfer_rule
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50) null,
    sort_no     int         null comment '排序号',
    flow_id     varchar(50) null comment '流程id',
    data_map    text        null comment '数据映射关系',
    send_type   varchar(50) null,
    create_time varchar(20) null,
    create_user varchar(50) null,
    org_id      varchar(50) null
)
    comment '流程传输规则' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create table budget_account
(
    id                bigint auto_increment
        primary key,
    budget_account_id varchar(50)            null,
    sort_no           int                    null comment '排序号',
    title             varchar(255)           null comment '科目名称',
    parent_id         varchar(50)            null comment '层级标识',
    status            varchar(2) default '1' null comment '1:启用,0禁用',
    account_type      varchar(2)             null comment '科目类型1：支出2：收入',
    remark            varchar(300)           null comment '备注说明',
    create_time       varchar(20)            null,
    create_user       varchar(50)            null,
    org_id            varchar(50)            null
)
    comment '预算科目' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index budget_a_b_c_i_index
    on budget_account (budget_account_id);

create index budget_a_l_i_index
    on budget_account (parent_id);

create table budget_adjustment
(
    id             bigint auto_increment
        primary key,
    record_id      varchar(50)    null comment '记录ID',
    project_id     varchar(50)    null comment '预算项目ID',
    title          varchar(50)    null comment '标题',
    adjust_type    varchar(2)     null comment '1:增加预算2:减少预算',
    old_total_cost decimal(10, 2) null comment '原本预算',
    new_total_cost decimal(10, 2) null comment '调整后的预算',
    apply_user     varchar(50)    null comment '申请人',
    approval_user  varchar(50)    null comment '审批人',
    approval_time  varchar(20)    null comment '审批时间',
    status         varchar(2)     null comment '0：审批中，1：审批通过，2：审批未通过',
    attach_id      text           null comment '相关附件',
    remark         varchar(400)   null comment '申请摘要',
    create_time    varchar(20)    null,
    create_user    varchar(50)    null,
    org_id         varchar(50)    null
)
    comment '预算调整' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index budget_a_p_i_index
    on budget_adjustment (project_id);

create index budget_a_r_i_index
    on budget_adjustment (record_id);

create table budget_config
(
    id                       bigint auto_increment
        primary key,
    config_id                varchar(50) null,
    cost_update_type         varchar(2)  null comment '更新方式',
    flow_id_update           varchar(50) null comment '更新流程',
    cost_applay_type         varchar(2)  null comment '申请方式',
    flow_id_cost             varchar(50) null comment '申请流程',
    cost_approval_user       text        null comment '费用申请审批人',
    adjustment_type          varchar(2)  null comment '1:项目预算可直接修改2:项目预算修改需要审批',
    adjustment_approval_user text        null comment '调整审批人员列表',
    create_time              varchar(20) null,
    create_user              varchar(50) null,
    org_id                   varchar(50) null
)
    comment '预算配置' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index budget_c_c_i_index
    on budget_config (config_id);

create table budget_cost
(
    id             bigint auto_increment
        primary key,
    sort_no        int            null,
    record_id      varchar(50)    null comment '费用记录唯一标识',
    title          varchar(200)   null comment '标题',
    project_id     varchar(50)    null comment '关联项目Id',
    budget_account varchar(50)    null comment '预算科目',
    run_id         varchar(50)    null comment '关联流程',
    happen_time    varchar(50)    null comment '发生时间',
    total_cost     decimal(10, 2) null comment '总费用',
    remark         varchar(400)   null comment '备注说明',
    attach_id      text           null comment '相关附件',
    create_time    varchar(20)    null,
    create_user    varchar(50)    null,
    org_id         varchar(50)    null
)
    comment '预算费用明细' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index budget_c_p_i_index
    on budget_cost (project_id);

create index budget_c_r_i_index
    on budget_cost (record_id);

create index budget_c_run_i_index
    on budget_cost (run_id);

create table budget_cost_apply
(
    id             bigint auto_increment
        primary key,
    record_id      varchar(50)    null,
    title          varchar(200)   null comment '申请标题',
    project_id     varchar(50)    null comment '相关项目ID',
    apply_user     varchar(50)    null comment '申请人',
    approval_user  varchar(20)    null comment '审批人',
    approval_time  varchar(20)    null comment '审批时间',
    status         varchar(2)     null comment '0:审批中，1:审批通过 2:审批未通过',
    total_cost     decimal(10, 2) null comment '申请预算金额',
    attach_id      text           null comment '相关附件',
    remark         varchar(400)   null comment '申请事由',
    budget_account varchar(50)    null comment '费用相关账务科目',
    pay_time       varchar(20)    null comment '支出时间',
    create_time    varchar(20)    null,
    create_user    varchar(50)    null,
    org_id         varchar(50)    null
)
    comment '预算费用申请' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index budget_c_a_a_u_index
    on budget_cost_apply (approval_user);

create index budget_c_a_c_t_index
    on budget_cost_apply (create_time);

create index budget_c_a_p_i_index
    on budget_cost_apply (project_id);

create index budget_c_a_r_i_index
    on budget_cost_apply (record_id);

create table budget_project
(
    id             bigint auto_increment
        primary key,
    project_id     varchar(50)    null,
    project_code   varchar(50)    null comment '预算项目编号',
    sort_no        int            null comment '排序号',
    title          varchar(255)   null comment '项目名称',
    level_id       text           null comment '项目等级',
    charge_user    varchar(50)    null comment '负责人',
    remark         text           null comment '备注说明',
    project_type   varchar(50)    null comment '项目类型',
    attach_id      text           null comment '相关文件',
    total_cost     decimal(10, 2) null comment '金额',
    begin_time     varchar(20)    null comment '开始时间',
    join_user      text           null comment '参与人',
    end_time       varchar(20)    null comment '结束时间',
    cash_from      varchar(200)   null comment '资金出处',
    budget_account varchar(50)    null comment '预算科目',
    parent_id      varchar(50)    null comment '层级ID',
    create_time    varchar(20)    null,
    create_user    varchar(50)    null,
    org_id         varchar(50)    null
)
    comment '预算记录' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index budget_p_p_i_index
    on budget_project (project_id);

create fulltext index budget_p_p_id_index
    on budget_project (parent_id);

create table calendar
(
    id            bigint auto_increment
        primary key,
    calendar_id   varchar(50)  null,
    start_time    varchar(20)  null comment '开始时间',
    end_time      varchar(20)  null comment '结束时间',
    title         varchar(200) null comment '事件标题',
    account_id    varchar(50)  null comment '关联账号',
    group_id      varchar(50)  null comment '所属组',
    calendar_type varchar(2)   null comment '类型',
    share_status  varchar(2)   null comment '领导是否可见1:可见',
    event_level   varchar(50)  null comment '事件级别',
    status        varchar(2)   null comment '0未提醒，1已提醒',
    advance       varchar(2)   null comment '提前提醒',
    sms_time      varchar(20)  null comment '消息提醒时间',
    url           varchar(200) null comment '关联的URL',
    module        varchar(50)  null comment '关联模块',
    record_id     varchar(50)  null comment '关联记录Id',
    msg_type      varchar(100) null comment '消息提醒方式',
    remark        varchar(210) null comment '备注说明',
    create_user   varchar(50)  null,
    create_time   varchar(20)  null,
    org_id        varchar(50)  null
)
    comment '日程安排' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index CALENDAR_END_TIME_INDEX
    on calendar (end_time);

create index CALENDAR_START_TIME_INDEX
    on calendar (start_time);

create index calendar_e_t_index
    on calendar (account_id);

create index calendar_s_t_index
    on calendar (calendar_id);

create table config_server_address
(
    id               bigint auto_increment
        primary key,
    createddatetime  varchar(32)  null comment '创建时间（格式：2019-01-01 00:00:00）',
    createdtimestamp bigint       null comment '创建时间戳（毫秒）',
    isdeleted        int          null comment '是否逻辑删除：0：否、1：是',
    updateddatetime  varchar(32)  null comment '修改时间（格式：2019-01-01 00:00:00）',
    updatedtimestamp bigint       null comment '修改时间戳（毫秒）',
    address          varchar(500) null comment '外网地址，通过内网地址找到外网配置返回给用户',
    addresstype      varchar(40)  null comment '地址类型：IPv4、IPv6、URL',
    feature          varchar(100) null comment '特征',
    host             varchar(40)  null comment '内网地址',
    isenabled        varchar(2)   null comment '是否启用：0：否、1：是',
    port             int          null comment '端口',
    protocol         varchar(40)  null comment '协议类型：TCP、UDP、FTP、HTTP',
    servertypecode   varchar(100) null comment '服务类型编码'
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index config_s_a_index
    on config_server_address (servertypecode);

create table config_server_type
(
    id               bigint auto_increment
        primary key,
    createddatetime  varchar(32)   null comment '创建时间（格式：2019-01-01 00:00:00）',
    createdtimestamp bigint        null comment '创建时间戳（毫秒）',
    isdeleted        int           null comment '是否逻辑删除：0：否、1：是',
    updateddatetime  varchar(32)   null comment '修改时间（格式：2019-01-01 00:00:00）',
    updatedtimestamp bigint        null comment '修改时间戳（毫秒）',
    code             varchar(100)  null comment '服务编码',
    description      varchar(1000) null comment '服务描述',
    isenabled        varchar(2)    null comment '是否启用：0：否、1：是',
    name             varchar(100)  null comment '服务名',
    constraint index_code
        unique (code)
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index index_name
    on config_server_type (name);

create table contract
(
    id                 bigint auto_increment
        primary key,
    contract_id        varchar(50)    null comment '合同id',
    sort_no            int            null comment '排序',
    contract_code      varchar(50)    null comment '合同编号',
    sign_time          varchar(20)    null comment '签订时间',
    sign_address       varchar(255)   null comment '签订地址',
    title              varchar(255)   null comment '合同标题',
    contract_type      varchar(50)    null comment '合同类型',
    pay_type           varchar(2)     null comment '结算方式 1.进度付款2.滚动付款3.款到发货4.货到付款',
    cash_type          varchar(2)     null comment '结算币种 1.人民币2.美元3.其它',
    sort_id            varchar(50)    null comment '合同类型id',
    start_time         varchar(20)    null comment '履行期限开始',
    end_time           varchar(20)    null comment '履行期限终止',
    content            text           null comment '合同条款',
    customer_name      varchar(50)    null comment '需方id',
    register_addr      varchar(100)   null comment '需方地址',
    legal_person       varchar(50)    null comment '需方法人',
    customer_sign_user varchar(50)    null comment '需方签订人',
    mobile             varchar(20)    null comment '需方电话',
    bank               varchar(50)    null comment '需方开户行',
    bank_account       varchar(30)    null comment '需方账号',
    tax_no             varchar(30)    null comment '需方税号',
    my_org_name        varchar(30)    null comment '供方名称',
    my_org_add         varchar(30)    null comment '供方地址',
    my_legal_person    varchar(50)    null comment '供方法人',
    my_sign_user       varchar(50)    null comment '供方签订人',
    my_sign_mobile     varchar(20)    null comment '供方联系电话',
    my_bank            varchar(50)    null comment '供方开户行',
    my_bank_account    varchar(30)    null comment '供方账号',
    my_tax_no          varchar(30)    null comment '供方税号',
    create_time        varchar(20)    null comment '录入合同时间',
    create_user        varchar(50)    null comment '录入合同人',
    attach_id          text           null comment '附件',
    total              decimal(10, 2) null,
    real_total         decimal(10, 2) null,
    org_id             varchar(50)    null comment '机构id'
)
    comment '合同记录' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index contract_c_c_index
    on contract (contract_code);

create index contract_c_i_index
    on contract (contract_id);

create index contract_c_n_index
    on contract (customer_name);

create index contract_s_t_index
    on contract (sign_time);

create table contract_bill
(
    id            bigint auto_increment
        primary key,
    bill_id       varchar(50)  null comment '记录唯一标识',
    bill_code     varchar(100) null comment '发票编号',
    contract_id   varchar(50)  null comment '关联合同ID',
    contract_json varchar(300) null comment '发票内容',
    bill_type     varchar(2)   null comment '发票类型',
    total         double       null comment '金额',
    is_open       varchar(2)   null comment '开票,收票',
    remark        varchar(400) null comment '备注说明',
    attach_id     text         null comment '相关附件',
    bill_time     varchar(20)  null comment '开据日期',
    status        varchar(2)   null comment '状态',
    create_time   varchar(20)  null,
    create_user   varchar(50)  null,
    org_id        varchar(50)  null
)
    comment '合同发票记录' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index contract_b_b_i_index
    on contract_bill (bill_id);

create index contract_b_c_i_index
    on contract_bill (contract_id);

create table contract_config
(
    id               bigint auto_increment
        primary key,
    config_id        varchar(50) null comment '权限ID',
    financial_staff  text        null comment '财务人员',
    shipper          text        null comment '发货人员',
    lending_examiner text        null comment '借阅审批人员',
    borrow_person    text        null comment '可借阅人员',
    org_id           varchar(50) null
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index contract_p_p_i_index
    on contract_config (config_id);

create table contract_delivery
(
    id              bigint auto_increment
        primary key,
    record_id       varchar(50)  null comment '记录唯一标识',
    contract_id     varchar(50)  null comment '关联合同ID',
    contract_json   varchar(300) null comment '发货内容',
    send_user       varchar(50)  null comment '发货人',
    tracking_number varchar(50)  null comment '快递单号',
    tracking_comp   varchar(200) null comment '快递公司',
    consignee       varchar(50)  null comment '收货人',
    address         varchar(255) null comment '收货地址',
    iphone          varchar(50)  null comment '收货人电话',
    send_date       varchar(20)  null comment '发货时间',
    remark          varchar(400) null comment '备注说明',
    attach_id       text         null comment '发货单图片',
    create_time     varchar(20)  null comment '创建时间',
    create_user     varchar(50)  null comment '创建人',
    org_id          varchar(50)  null
)
    comment '合同发货' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index contract_s_c_i_index
    on contract_delivery (contract_id);

create index contract_s_r_i_index
    on contract_delivery (record_id);

create table contract_payable
(
    id            bigint auto_increment
        primary key,
    payable_id    varchar(50)   null comment '记录唯一标识',
    contract_id   varchar(50)   null comment '关联合同ID',
    contract_json varchar(300)  null comment '关联合同',
    payabled      double(10, 0) null comment '应付款金额',
    payabled_time varchar(20)   null comment '应付日期',
    un_payabled   double(10, 0) null comment '应付金额',
    payable_time  varchar(255)  null comment '应付时间',
    remark        varchar(400)  null comment '备注说明',
    attach_id     text          null comment '付款凭证',
    account_id    varchar(50)   null comment '责任人',
    create_time   varchar(20)   null,
    create_user   varchar(50)   null,
    org_id        varchar(50)   null
)
    comment '合同应付款' collate = utf8mb4_general_ci
                         row_format = DYNAMIC;

create index contract_p_co_i_index
    on contract_payable (contract_id);

create index contract_p_pa_i_index
    on contract_payable (payable_id);

create table contract_payable_record
(
    id                bigint auto_increment
        primary key,
    record_id         varchar(50)  null,
    payable_id        varchar(50)  null comment '关联应付款记录ID',
    amount            decimal      null comment '金额',
    payer             varchar(50)  null comment '付款款人',
    payable_time      varchar(20)  null comment '付款时间',
    remark            varchar(400) null comment '备注',
    payee_type        varchar(50)  null comment '支付方式',
    pay_received_type varchar(50)  null comment '收付款种类',
    voucher_no        varchar(50)  null comment '付款凭证',
    create_time       varchar(20)  null,
    create_user       varchar(50)  null,
    org_id            varchar(50)  null
)
    comment '合同付款记录' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index contract_p_r_p_i_index
    on contract_payable_record (payable_id);

create index contract_p_r_r_i_index
    on contract_payable_record (record_id);

create table contract_receivables
(
    id               bigint auto_increment
        primary key,
    receivables_id   varchar(50)  null,
    contract_id      varchar(50)  null comment '关联合同Id',
    contract_json    varchar(300) null comment '合同内容',
    un_received      double       null comment '应收款金额',
    receivables_time varchar(20)  null comment '应收款到期时间',
    attach_id        text         null comment '相关附件',
    remark           varchar(400) null comment '备注说明',
    received         double       null comment '收到具体的款',
    received_time    varchar(20)  null comment '收到款的时间',
    account_id       varchar(50)  null comment '责任人',
    create_time      varchar(20)  null,
    create_user      varchar(50)  null,
    org_id           varchar(50)  null
)
    comment '合同应收款' collate = utf8mb4_general_ci
                         row_format = DYNAMIC;

create index contract_r_c_i_index
    on contract_receivables (contract_id);

create index contract_r_r_i_index
    on contract_receivables (receivables_id);

create table contract_receivables_record
(
    id                bigint auto_increment
        primary key,
    record_id         varchar(50)  null comment '记录唯一标识',
    receivables_id    varchar(50)  null comment '应收款ID',
    amount            decimal      null comment '金额',
    payee             varchar(50)  null comment '收款人',
    payee_time        varchar(20)  null comment '收款时间',
    remark            varchar(400) null comment '备注说明',
    payee_type        varchar(50)  null comment '收款方式',
    pay_received_type varchar(50)  null comment '收付款种类',
    voucher_no        varchar(50)  null comment '收款凭证',
    create_time       varchar(20)  null,
    create_user       varchar(50)  null,
    org_id            varchar(50)  null
)
    comment '合同收付记录' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index contract_r_r_r_i_index
    on contract_receivables_record (record_id);

create index contract_r_r_r_id_index
    on contract_receivables_record (receivables_id);

create table contract_sort
(
    id          bigint auto_increment
        primary key,
    sort_id     varchar(50)  null,
    sort_no     int          null comment '排序号',
    sort_name   varchar(50)  null comment '分类名称',
    remark      varchar(400) null comment '分类说明',
    parent_id   varchar(50)  null comment '层级',
    create_user varchar(50)  null,
    create_time varchar(20)  null,
    org_id      varchar(50)  null
)
    comment '合同分类' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index contract_s_s_i_index
    on contract_sort (sort_id);

create index contract_s_s_l_index
    on contract_sort (parent_id);

create table crm_care
(
    id            bigint auto_increment
        primary key,
    record_id     varchar(50)    null,
    title         varchar(100)   null comment '标题',
    care_type     varchar(50)    null comment '关怀类型',
    link_man_id   varchar(50)    null comment '客户联系人',
    customer_id   varchar(50)    null comment '关联客户ID',
    care_time     varchar(20)    null comment '关怀时间',
    care_funds    decimal(10, 2) null comment '金额',
    approved_user varchar(50)    null comment '审批人',
    approved_time varchar(20)    null comment '审批时间',
    remark        varchar(400)   null comment '备注说明',
    attach_id     text           null comment '相关附件',
    status        varchar(2)     null comment '审批状态',
    create_time   varchar(20)    null,
    create_user   varchar(50)    null,
    org_id        varchar(50)    null
)
    comment '客户关怀' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create table crm_contract_record
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)  null,
    sort_no     int          null,
    customer_id varchar(50)  null,
    link_man_id varchar(50)  null comment '记录ID',
    remark      varchar(400) null comment '联系内容',
    send_file   varchar(2)   null comment '是否发送资料',
    attach_id   text         null comment '联系人ID',
    record_type varchar(2)   null comment '联系提醒时间',
    next_visit  varchar(20)  null comment '下次回访时间',
    link_type   varchar(300) null comment '联系类型',
    create_user varchar(50)  null comment '创建人员',
    create_time varchar(20)  null comment '记录时间',
    msg_type    varchar(255) null,
    org_id      varchar(300) null
)
    comment 'Crm客户联系记录' collate = utf8mb4_general_ci
                              row_format = DYNAMIC;

create index crm_c_r_c_i_index
    on crm_contract_record (customer_id);

create index crm_c_r_l_m_i_index
    on crm_contract_record (link_man_id);

create index crm_c_r_r_i_index
    on crm_contract_record (record_id);

create table crm_customer
(
    id               bigint auto_increment
        primary key,
    customer_id      varchar(50)  null,
    sort_no          int          null,
    customer_code    varchar(50)  null comment '客户编号',
    cn_name          varchar(100) null comment '客户中文名称',
    en_name          varchar(100) null comment '客户英文名称',
    customer_type    varchar(50)  null comment '企业类型',
    crm_level        varchar(2)   null comment '客户等级',
    business_addr    varchar(300) null comment '经营地址',
    sel_stage        varchar(255) null comment '当前阶段',
    industry         varchar(50)  null comment '企业类型',
    industry1        varchar(50)  null,
    tags             text         null comment '标签',
    nature           varchar(2)   null comment '企业性质',
    legal_person     varchar(20)  null comment '法人',
    register_addr    varchar(300) null comment '注册地址',
    register_date    varchar(20)  null comment '注册时间',
    time_of_vaildity varchar(20)  null comment '营经期限',
    register_capital varchar(20)  null comment '注册资本',
    credit_code      varchar(20)  null comment '统一信息代码',
    web_site         varchar(100) null comment '企业网站',
    roles            varchar(2)   null comment '客户角色',
    source           varchar(2)   null comment '客户来源',
    focus_product    varchar(255) null comment '关注产品',
    tel              varchar(100) null comment '电话',
    fax              varchar(100) null comment '传真',
    e_mail           varchar(50)  null comment '电子邮件',
    status           varchar(2)   null comment '客户经营状态',
    business_status  varchar(50)  null,
    remark           varchar(400) null comment '客户简介',
    user_portrait    varchar(50)  null,
    customer_product text         null,
    opponent         text         null,
    intention        varchar(2)   null,
    create_user      varchar(50)  null,
    create_time      varchar(20)  null,
    keep_user        varchar(50)  null comment '当前销售员',
    org_id           varchar(300) null
)
    comment '客户记录' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index crm_c_c_i_index
    on crm_customer (customer_id);

create table crm_dic
(
    id          bigint auto_increment
        primary key,
    dic_id      varchar(50)            null,
    sort_no     int                    null comment '排序号',
    code        varchar(50)            null comment '分类码的值',
    name        varchar(50)            null comment '分类码名称',
    key_value   varchar(50)            null comment '键值',
    status      varchar(2) default '1' null comment '1:启用0:停用',
    parent_id   varchar(50)            null comment '模块标识',
    create_time varchar(20)            null,
    create_user varchar(50)            null,
    org_id      varchar(50)            null
)
    comment 'CRM字典' collate = utf8mb4_general_ci
                      row_format = DYNAMIC;

create index crm_d_c_i_index
    on crm_dic (dic_id);

create index crm_d_m_index
    on crm_dic (parent_id);

create table crm_inquiry
(
    id              bigint auto_increment
        primary key,
    inquiry_id      varchar(50)  null comment '记录唯一标识',
    customer_id     varchar(50)  null comment '关联客户ID',
    inquiry_code    varchar(50)  null comment '询价单编号',
    title           varchar(100) null comment '标题',
    end_time        varchar(20)  null comment '结束时间',
    pay_type        varchar(2)   null comment '付款方式',
    tel             varchar(50)  null comment '联系电话',
    cash_type       varchar(2)   null comment '货币类型',
    link_man        varchar(50)  null comment '联系人',
    send_add        varchar(200) null comment '收货地址',
    invoice_flag    varchar(2)   null comment '发票',
    tax_flag        varchar(2)   null comment '是否含税',
    customer_nature varchar(50)  null comment '客户类型',
    pack_charges    varchar(2)   null comment '是否要包装',
    remark          varchar(400) null comment '备注说明',
    form_json       text         null comment '询单明细',
    attach_id       text         null comment '相关文件',
    status          varchar(2)   null comment '1:终止0:进行中,2:已完成',
    create_user     varchar(50)  null,
    create_time     varchar(20)  null,
    org_id          varchar(50)  null
)
    comment '询价单' collate = utf8mb4_general_ci
                     row_format = DYNAMIC;

create index crm_i_c_i_index
    on crm_inquiry (customer_id);

create index crm_i_i_i_index
    on crm_inquiry (inquiry_id);

create table crm_link_man
(
    id             bigint auto_increment
        primary key,
    link_man_id    varchar(50)  null,
    sort_no        int          null comment '排序号',
    customer_id    varchar(50)  null comment '关联客户',
    link_name      varchar(50)  null comment '姓名',
    sex            varchar(2)   null comment '性别',
    post           varchar(50)  null comment '职务',
    dept_name      varchar(50)  null comment '部门',
    tel            varchar(50)  null comment '固定电话',
    mobile         varchar(50)  null comment '移动电话',
    decision_maker varchar(2)   null comment '是否为决策人',
    email          varchar(200) null comment '电子邮件',
    fax            varchar(50)  null comment '电子传真',
    address        varchar(100) null comment '通讯记录',
    birthday       varchar(20)  null comment '出生日期',
    hobby          varchar(255) null comment '爱好',
    lead_name      varchar(50)  null comment '领导姓名',
    remark         varchar(400) null,
    create_user    varchar(50)  null,
    create_time    varchar(20)  null,
    org_id         varchar(50)  null
)
    comment 'Crm客户联系人' collate = utf8mb4_general_ci
                            row_format = DYNAMIC;

create index crm_l_m_c_i_index
    on crm_link_man (customer_id);

create index crm_l_m_l_m_i_index
    on crm_link_man (link_man_id);

create table crm_order
(
    id           bigint auto_increment
        primary key,
    order_id     varchar(50)    null,
    order_code   varchar(50)    null comment '订单编号',
    title        varchar(100)   null comment '订单标题',
    link_man_id  varchar(50)    null comment '关联联系人',
    customer_id  varchar(50)    null comment '关联客户ID',
    quotation_id varchar(50)    null comment '关联报价单',
    tel          varchar(50)    null comment '联系电话',
    pay_day      varchar(20)    null comment '付款日期',
    pay_type     varchar(50)    null comment '付款方式',
    remark       varchar(400)   null comment '备注说明',
    amount       decimal(10, 2) null comment '金额',
    attach_id    text           null comment '相关附件',
    status       varchar(2)     null comment '状态',
    create_time  varchar(20)    null,
    create_user  varchar(50)    null,
    org_id       varchar(50)    null
)
    comment 'Crm客户订单' collate = utf8mb4_general_ci
                          row_format = DYNAMIC;

create table crm_order_mx
(
    id            bigint auto_increment
        primary key,
    record_id     varchar(50)    null,
    order_id      varchar(50)    null comment '订单ID',
    product_id    varchar(50)    null comment '产品ID',
    model         varchar(50)    null comment '型号',
    product_name  varchar(100)   null comment '产品名称',
    material_code varchar(100)   null comment '物料编码',
    count         decimal(10, 2) null comment '数量',
    unit          varchar(50)    null comment '单位',
    total         decimal(10, 2) null comment '小计',
    delivery      varchar(20)    null comment '发货期',
    guide_price   decimal(10, 2) null comment '单价',
    remark        varchar(400)   null comment '备注说明',
    create_time   varchar(20)    null,
    create_user   varchar(50)    null,
    org_id        varchar(50)    null
)
    comment '订单明细' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create table crm_product
(
    id            bigint auto_increment
        primary key,
    product_id    varchar(50)    null,
    sort_no       int            null comment '排序号',
    name          varchar(50)    null comment '产品名称',
    model         varchar(50)    null comment '规格型号',
    sort_id       varchar(50)    null comment '所属分类',
    material_code varchar(50)    null comment '物料编码',
    brand         varchar(50)    null comment '品牌',
    price         decimal(10, 2) null comment '价格',
    guide_price   decimal(10, 2) null comment '指导价格',
    remark        varchar(400)   null comment '备注说明',
    status        varchar(2)     null comment '0:可销售1:禁止销售',
    create_time   varchar(20)    null,
    create_user   varchar(50)    null,
    org_id        varchar(50)    null
)
    comment 'Crm产品记录' collate = utf8mb4_general_ci
                          row_format = DYNAMIC;

create index crm_m_p_p_i_index
    on crm_product (product_id);

create table crm_product_sort
(
    id          bigint auto_increment
        primary key,
    sort_id     varchar(50) null,
    sort_no     int         null comment '排序号',
    sort_name   varchar(50) null comment '分类名称',
    parent_id   varchar(50) null comment '层级',
    create_user varchar(50) null,
    create_time varchar(20) null,
    org_id      varchar(50) null
)
    comment '产品分类' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index crm_p_p_i_index
    on crm_product_sort (parent_id);

create index crm_p_s_i_index
    on crm_product_sort (sort_id);

create table crm_quotation
(
    id             bigint auto_increment
        primary key,
    quotation_id   varchar(50)    null comment '报价价ID',
    quotation_code varchar(50)    null comment '报价单编号',
    inquiry_id     varchar(50)    null comment '关联询价单',
    title          varchar(200)   null comment '报价单标题',
    total_price    decimal(10, 2) null comment '总价',
    tax            decimal(10, 2) null comment '是否含税',
    status         varchar(2)     null comment '审批状态,0:审批中1：通过2：未通过',
    remark         varchar(400)   null comment '备注说明',
    approved_user  varchar(50)    null comment '审批人',
    approved_time  varchar(20)    null comment '审批时间',
    close_time     varchar(20)    null comment '截止日期',
    attach_id      text           null comment '相关附件',
    form_json      text           null comment '报价产品明细',
    create_time    varchar(20)    null,
    create_user    varchar(50)    null,
    org_id         varchar(50)    null
)
    comment 'Crm报价单' collate = utf8mb4_general_ci
                        row_format = DYNAMIC;

create index crm_q_i_i_index
    on crm_quotation (inquiry_id);

create index crm_q_q_i_index
    on crm_quotation (quotation_id);

create table crm_role
(
    id          bigint auto_increment
        primary key,
    role_id     varchar(50) null,
    manager     text        null comment '销售经理',
    salesman    text        null comment '客户分配',
    sender      text        null comment '业务人员',
    create_time varchar(20) null,
    create_user varchar(50) null,
    org_id      varchar(50) null
)
    comment 'CRM配置' collate = utf8mb4_general_ci
                      row_format = DYNAMIC;

create index crm_r_i_index
    on crm_role (role_id);

create table data_upload_handle
(
    id          bigint auto_increment
        primary key,
    process_id  varchar(50)  null,
    record_id   varchar(50)  null comment '关联信息记录',
    content     varchar(450) null comment '处理意见',
    attach_id   text         null comment '相关附件',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '数据上报处理结果' collate = utf8mb4_general_ci
                               row_format = DYNAMIC;

create index data_u_h_c_t_index
    on data_upload_handle (create_time);

create index data_u_h_p_i_index
    on data_upload_handle (process_id);

create index data_u_h_r_i_index
    on data_upload_handle (record_id);

create table data_upload_info
(
    id              bigint auto_increment
        primary key,
    record_id       varchar(50)  null,
    title           varchar(100) null,
    data_type       varchar(2)   null comment '信息类型',
    dept_id         varchar(50)  null comment '上报部门',
    from_account_id varchar(50)  null comment '上报人',
    approved_type   varchar(2)   null comment '处理方式',
    approved_user   varchar(50)  null comment '处理人',
    send_time       varchar(20)  null comment '上报时间',
    to_user         varchar(50)  null comment '接收人',
    msg_type        varchar(255) null comment '提醒方式',
    attach_id       text         null comment '相关附件',
    content         text         null comment '信息内容',
    subheading      varchar(100) null comment '信息摘要',
    status          varchar(2)   null comment '处理标记0:处理中1:已处理',
    create_time     varchar(20)  null,
    create_user     varchar(50)  null,
    org_id          varchar(50)  null
)
    comment '数据上报' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index data_u_i_c_t_index
    on data_upload_info (create_time);

create index data_u_i_r_i_index
    on data_upload_info (record_id);

create table dd_config
(
    id                  bigint auto_increment
        primary key,
    config_id           varchar(50)  null,
    dingding_corp_id    varchar(255) null,
    dingding_agent_id   varchar(255) null,
    dingding_app_key    varchar(255) null,
    dingding_app_secret varchar(255) null,
    create_time         varchar(20)  null,
    create_user         varchar(50)  null,
    org_id              varchar(50)  null
)
    comment '钉钉配置' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index dd_c_c_i_index
    on dd_config (config_id);

create table diary
(
    id          bigint auto_increment
        primary key,
    diary_id    varchar(100) null,
    diary_day   varchar(20)  null comment '日志日期',
    title       varchar(50)  null comment '日志标题',
    subheading  varchar(100) null comment '摘要',
    content     text         null comment '内容',
    attach_id   text         null comment '相关附件',
    attach_role varchar(20)  null comment '附件权限',
    diary_type  varchar(2)   null comment '日志类型',
    user_role   text         null comment '分享人员',
    dept_role   text         null comment '分享部门',
    level_role  text         null comment '分享职务',
    follow_user text         null comment '关注人员',
    msg_type    varchar(255) null comment '消息提醒方式',
    create_time varchar(20)  null,
    create_user varchar(20)  null,
    org_id      varchar(50)  null
)
    comment '工作日志记录' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index diary_c_t_index
    on diary (create_time);

create index diary_c_u_index
    on diary (create_user);

create index diary_d_i_index
    on diary (diary_id);

create table diary_comments
(
    id          bigint auto_increment
        primary key,
    comm_id     varchar(100) null comment '评论记录唯一标识',
    diary_id    varchar(100) null comment '日志Id',
    content     text         null comment '评论内容',
    create_time varchar(50)  null,
    create_user varchar(20)  null,
    org_id      varchar(50)  null
)
    comment '日志评论' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index diary_c_c_i_index
    on diary_comments (comm_id);

create index diary_c_d_i_index
    on diary_comments (diary_id);

create table diary_config
(
    id           bigint auto_increment
        primary key,
    config_id    varchar(50) null,
    lock_day     int         null comment '锁定天数',
    comm_status  int         null comment '是否评论',
    share_status int         null comment '是否默认共享',
    template     text        null comment '工作日志模版',
    create_time  varchar(20) null,
    create_user  varchar(50) null,
    org_id       varchar(50) null
)
    comment '工作日志配置' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index diary_p_d_p_i_index
    on diary_config (config_id);

create table discuss
(
    id            bigint auto_increment
        primary key,
    record_id     varchar(50)  null,
    title         varchar(200) null comment '版块名称',
    sort_no       int          null comment '排序号',
    discuss_type  varchar(20)  null comment '版块类型',
    user_role     text         null comment '开放人员范围',
    dept_role     text         null comment '开放部门范围',
    level_role    text         null comment '开放职务范围',
    edition       varchar(50)  null comment '版主',
    need_approval varchar(2)   null comment '是否需要审批',
    remark        varchar(400) null comment '备注说明',
    read_role     varchar(2)   null comment '查看权限',
    status        varchar(2)   null comment '是否开启1:启用0:停用',
    create_time   varchar(20)  null,
    create_user   varchar(50)  null,
    org_id        varchar(50)  null
)
    comment '讨论区版块' collate = utf8mb4_general_ci
                         row_format = DYNAMIC;

create index discuss_r_i_index
    on discuss (record_id);

create table discuss_notice
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)  null,
    title       varchar(200) null comment '通知标题',
    notice_type varchar(5)   null comment '通知类型',
    remark      varchar(400) null comment '通知说明',
    status      varchar(2)   null comment '通知状态',
    reader      text         null comment '查看人员',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '讨论区通知' collate = utf8mb4_general_ci
                         row_format = DYNAMIC;

create index discuss_n_c_t_index
    on discuss_notice (create_time);

create index discuss_n_c_u_index
    on discuss_notice (create_user);

create index discuss_n_r_i_index
    on discuss_notice (record_id);

create table discuss_record
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)  null,
    discuss_id  varchar(50)  null comment '所属版块',
    title       varchar(200) null comment '标题',
    subheading  varchar(200) null comment '摘要',
    account_id  varchar(50)  null comment '发帖人',
    content     text         null comment '内容',
    level_id    varchar(50)  null comment '楼层',
    status      varchar(2)   null comment '状态',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '讨论区发帖' collate = utf8mb4_general_ci
                         row_format = DYNAMIC;

create index discuss_d_i_index
    on discuss_record (discuss_id);

create index discuss_d_l_i_index
    on discuss_record (level_id);

create index discuss_r_r_i_index
    on discuss_record (record_id);

create table duty_record
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)  null,
    sort_no     int          null comment '排序号',
    title       varchar(100) null comment '值班标题',
    status      varchar(2)   null comment '0待确认1已确认',
    sort_id     varchar(50)  null comment '所属分类',
    account_id  varchar(50)  null comment '值班人',
    begin_time  varchar(20)  null comment '值班开始时间',
    end_time    varchar(20)  null comment '值班结束时间',
    tel         varchar(50)  null comment '联系电话',
    msg_type    varchar(100) null,
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '值班记录' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create table duty_sort
(
    id          bigint auto_increment
        primary key,
    sort_id     varchar(50)  null,
    sort_no     int          null comment '排序号',
    sort_name   varchar(50)  null comment '分类名称',
    remark      varchar(300) null comment '备注说明',
    status      varchar(2)   null comment '1启用0停用',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '值班分类' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create table dynamics_comment
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)   null,
    parent_id   varchar(50)   null comment '关联动态记录ID',
    content     varchar(1000) null comment '评论内容',
    create_time varchar(20)   null,
    create_user varchar(50)   null,
    org_id      varchar(50)   null
)
    comment '单位动态评论' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create table dynamics_record
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)   null,
    title       varchar(200)  null comment '动态标题',
    content     varchar(1000) null comment '动态内容',
    attach_id   text          null comment '相关图片',
    comm_flag   varchar(2)    null comment '0:禁止评论1:中以评论',
    create_time varchar(20)   null,
    create_user varchar(50)   null,
    org_id      varchar(50)   null
)
    comment '单位动态' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create table email
(
    id        bigint auto_increment
        primary key,
    email_id  varchar(50)  null,
    to_id     varchar(50)  null comment '邮件接收人',
    read_flag varchar(1)   null comment '邮件读取标记',
    del_flag  varchar(1)   null comment '邮件删除标记0：正常，1:删除',
    box_id    varchar(50)  null comment '收件箱ID',
    body_id   varchar(50)  null comment '邮件内容ID',
    read_time varchar(20)  null comment '邮件查看时间',
    star      varchar(2)   null comment '标星',
    tags      varchar(255) null comment '标签',
    org_id    varchar(50)  null
)
    comment '内部邮件' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index email_b_i_index
    on email (body_id);

create index email_box_i_index
    on email (box_id);

create index email_e_i_index
    on email (email_id);

create index email_r_t_index
    on email (read_time);

create index email_t_i_index
    on email (to_id);

create table email_body
(
    id             bigint auto_increment
        primary key,
    body_id        varchar(50)  null,
    from_id        varchar(50)  null comment '发送人',
    to_id          text         null comment '接收人',
    copy_to_id     varchar(50)  null comment '抄送人',
    subject        varchar(100) null comment '邮件主题',
    subheading     varchar(255) null comment '摘要',
    content        text         null comment '邮件内容',
    send_time      varchar(20)  null comment '发送时间',
    attach_id      text         null comment '相关附件',
    send_flag      varchar(10)  null comment '发送标记',
    read_flag      text         null comment '查看标记',
    web_email_flag varchar(10)  null comment '外网发送标识',
    web_email_to   varchar(50)  null comment '外网邮件地址',
    web_email_copy text         null comment '外网邮件抄送',
    del_flag       varchar(2)   null comment '删除标记',
    msg_type       varchar(50)  null comment '消息提醒方式',
    org_id         varchar(50)  null
)
    comment '内部邮件详情' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index email_b_b_id_index
    on email_body (body_id);

create index email_b_f_i_index
    on email_body (from_id);

create index email_b_s_t_index
    on email_body (send_time);

create table email_box
(
    id          bigint auto_increment
        primary key,
    box_id      varchar(50) null,
    sort_no     int         null comment '排序号',
    box_name    varchar(50) null comment '文件夹名称',
    account_id  varchar(50) null comment '所属人员',
    create_time varchar(20) null comment '创建时间',
    create_user varchar(50) null comment '创建人',
    org_id      varchar(50) null
)
    comment '内部邮件文件夹' collate = utf8mb4_general_ci
                             row_format = DYNAMIC;

create index email_b_a_i_index
    on email_box (account_id);

create index email_b_b_i_index
    on email_box (box_id);

create table email_config
(
    id         bigint auto_increment
        primary key,
    config_id  varchar(50)  null,
    pop3       varchar(50)  null comment 'pop3服务器域名',
    smtp       varchar(50)  null comment 'smtp服务器域名',
    email      varchar(50)  null comment 'email账号',
    pass_word  varchar(50)  null comment 'email账号密码',
    pop_port   varchar(255) null comment 'Pop3服务端口',
    port       varchar(5)   null comment 'smtp端口',
    net_type   varchar(2)   null comment '0：正常，1：SSL方式',
    account_id varchar(50)  null comment 'email关联系统账号',
    sign       text         null comment '邮件签名',
    org_id     varchar(50)  null
)
    comment '内部邮件配置' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index email_c_a_i_index
    on email_config (account_id);

create index email_c_c_i_index
    on email_config (config_id);

create table email_forward_config
(
    id             bigint auto_increment
        primary key,
    config_id      varchar(50) null comment '配置记录标识',
    opt_type       varchar(2)  null comment '未启用',
    opt_account_id varchar(50) null comment '消息接收人',
    create_time    varchar(20) null comment '创建时间',
    create_user    varchar(50) null comment '创建人',
    org_id         varchar(50) null
)
    comment '信息互通配置' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index email_f_c_c_i_index
    on email_forward_config (config_id);

create table email_forward_record
(
    id              bigint auto_increment
        primary key,
    record_id       varchar(50)  null comment '记录唯一标识',
    subject         varchar(50)  null comment '消息标题',
    subheading      varchar(100) null comment '摘要',
    content         text         null comment '内容',
    attach_id       text         null comment '附件',
    to_org_id       varchar(255) null comment '接收组织ID',
    to_account_id   varchar(50)  null comment '接收人账号',
    from_org_id     varchar(50)  null comment '发送组织',
    from_account_id varchar(50)  null comment '发送人',
    status          varchar(2)   null comment '状态',
    create_time     varchar(50)  null,
    create_user     varchar(50)  null,
    org_id          varchar(50)  null
)
    comment '消息互通记录' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index email_f_r_r_i_index
    on email_forward_record (record_id);

create table emergency
(
    id             bigint auto_increment
        primary key,
    record_id      varchar(50)  null,
    title          varchar(200) null comment '事件标题',
    emergency_type varchar(50)  null comment '事件类型',
    user_role      text         null comment '人员权限',
    dept_role      text         null comment '部门权限',
    level_role     text         null comment '职务权限',
    end_time       varchar(20)  null comment '终止时间',
    remark         varchar(400) null comment '事件内容',
    create_time    varchar(20)  null,
    create_user    varchar(50)  null,
    org_id         varchar(50)  null
)
    comment '紧急事件' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create table entertain
(
    id             bigint auto_increment
        primary key,
    record_id      varchar(50)  null,
    title          varchar(50)  null comment '事件标题',
    entertain_type varchar(50)  null comment '0:早餐1:中餐2:晚餐3:宵夜',
    status         varchar(2)   null comment '审批状态',
    entertain_time varchar(50)  null comment '招待日期',
    remark         varchar(400) null comment '备注说明',
    dining_type    varchar(50)  null comment '用餐类型',
    user_count     int          null comment '接待人数',
    create_time    varchar(20)  null,
    entertain_user varchar(50)  null comment '接待人',
    create_user    varchar(50)  null,
    org_id         varchar(50)  null
)
    comment '招待管理' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create table exam_grade
(
    id           bigint auto_increment
        primary key,
    record_id    varchar(50)   null,
    exam_test_id varchar(50)   null comment '关联考试ID',
    account_id   varchar(50)   null comment '参考人',
    begin_time   varchar(20)   null comment '开始时间',
    end_time     varchar(20)   null comment '结束时间',
    result       text          null comment '考试结果',
    grade        decimal(5, 2) null comment '成绩',
    status       varchar(2)    null comment '状态',
    create_time  varchar(20)   null,
    create_user  varchar(50)   null,
    org_id       varchar(50)   null
)
    comment '考试成绩' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index exam_g_r_i_index
    on exam_grade (record_id);

create table exam_question_record
(
    id             bigint auto_increment
        primary key,
    record_id      varchar(50)  null,
    sort_no        int          null comment '排序号',
    title          varchar(200) null comment '名称',
    sort_id        varchar(50)  null comment '所属分类',
    questions_list text         null comment '试题',
    remark         varchar(400) null comment '备注说明',
    status         varchar(2)   null comment '0:启用1:停用',
    create_time    varchar(20)  null,
    create_user    varchar(50)  null,
    org_id         varchar(50)  null
)
    comment '考试试卷' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index exam_q_r_r_i_index
    on exam_question_record (record_id);

create table exam_questions
(
    id             bigint auto_increment
        primary key,
    record_id      varchar(50)   null,
    sort_no        int           null comment '排序号',
    title          varchar(200)  null comment '题干',
    remark         varchar(400)  null comment '备注说明',
    exam_type      varchar(2)    null comment '类型',
    sort_id        varchar(50)   null comment '所属分类',
    questions_list text          null comment '题支',
    grade          decimal(5, 2) null comment '分数',
    answer         text          null comment '答案',
    create_time    varchar(20)   null,
    create_user    varchar(50)   null,
    org_id         varchar(50)   null
)
    comment '考试题库' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index exam_q_r_i_index
    on exam_questions (record_id);

create table exam_sort
(
    id          bigint auto_increment
        primary key,
    sort_id     varchar(50)  null,
    sort_no     int          null,
    name        varchar(255) null,
    parent_id   varchar(50)  null,
    remark      varchar(400) null,
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '试题分类' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index exam_s_s_i_index
    on exam_sort (sort_id);

create table exam_test
(
    id                 bigint auto_increment
        primary key,
    record_id          varchar(50)   null,
    title              varchar(200)  null comment '考试标题',
    question_record_id varchar(400)  null comment '关联试卷ID',
    is_open            varchar(2)    null comment '1:开卷',
    dept_id            varchar(50)   null comment '主考部门',
    user_role          text          null comment '参考人员',
    dept_role          text          null comment '参考部门',
    level_role         text          null comment '参考职务',
    remark             varchar(400)  null comment '备注说明',
    duration           decimal(5, 2) null comment '考试时长',
    pass_mark          decimal(5, 2) null comment '及格分数',
    begin_time         varchar(20)   null comment '开考时间',
    end_time           varchar(20)   null comment '结束时间',
    attach_id          text          null comment '考试资料',
    attach_role        varchar(2)    null comment '文件权限',
    status             varchar(2)    null comment '0:生效1:不生效',
    msg_type           varchar(50)   null comment '消息提醒方式',
    create_time        varchar(50)   null,
    create_user        varchar(50)   null,
    org_id             varchar(50)   null
)
    comment '考试记录' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index exam_t_r_i_index
    on exam_test (record_id);

create table exam_test_sort
(
    id          bigint auto_increment
        primary key,
    sort_id     varchar(50)  null,
    sort_no     int          null,
    name        varchar(100) null,
    parent_id   varchar(50)  null,
    remark      varchar(400) null,
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '试题分类' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index exam_t_s_s_i_index
    on exam_test_sort (sort_id);

create table expense_account
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)            null,
    title       varchar(100)           null comment '报销费用名称',
    sort_no     int                    null comment '排序号',
    parent_id   varchar(50)            null comment '层级ID',
    remark      varchar(400)           null comment '备注说明',
    status      varchar(2) default '0' null comment '0:禁用1:启用',
    create_time varchar(20)            null,
    create_user varchar(50)            null,
    org_id      varchar(50)            null
)
    comment '费用报销科目' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create table expense_com_config
(
    id           bigint auto_increment
        primary key,
    record_id    varchar(50)                 null,
    title        varchar(100)                null comment '费用预算名称',
    amount       decimal(10, 2) default 0.00 null comment '费用金额',
    balance      decimal(10, 2) default 0.00 null comment '余额',
    remark       varchar(400)                null comment '备注说明',
    expense_year varchar(10)                 null comment '费用预算年度',
    status       varchar(2)                  null comment '0:禁用1:启用',
    create_time  varchar(20)                 null,
    create_user  varchar(50)                 null,
    org_id       varchar(50)                 null
)
    comment '公司年度费用预算' collate = utf8mb4_general_ci
                               row_format = DYNAMIC;

create table expense_dept_config
(
    id           bigint auto_increment
        primary key,
    record_id    varchar(50)                 null,
    title        varchar(100)                null comment '预算费用标题',
    dept_id      varchar(50)                 null comment '部门Id',
    amount       decimal(10, 2) default 0.00 null comment '预算金额',
    balance      decimal(10, 2) default 0.00 null comment '余额',
    remark       varchar(400)                null comment '备注说明',
    status       varchar(2)                  null comment '0:禁用1:启用',
    expense_year varchar(20)                 null comment '年份',
    create_time  varchar(20)                 null,
    create_user  varchar(50)                 null,
    org_id       varchar(50)                 null
)
    comment '部门费用预算配置' collate = utf8mb4_general_ci
                               row_format = DYNAMIC;

create table expense_user_config
(
    id           bigint auto_increment
        primary key,
    record_id    varchar(50)                 null,
    title        varchar(100)                null comment '预算费用标题',
    account_id   varchar(50)                 null comment '用户账号',
    amount       decimal(10, 2) default 0.00 null comment '预算金额',
    balance      decimal(10, 2) default 0.00 null comment '余额',
    remark       varchar(400)                null comment '备注说明',
    status       varchar(2)                  null comment '0:禁用1:启用',
    expense_year varchar(20)                 null comment '年份',
    create_time  varchar(20)                 null,
    create_user  varchar(50)                 null,
    org_id       varchar(50)                 null
)
    comment '人员费用预算配置' collate = utf8mb4_general_ci
                               row_format = DYNAMIC;

create table file_law_log
(
    id          int auto_increment
        primary key,
    log_id      varchar(50) null,
    record_id   varchar(50) null,
    create_time varchar(20) null,
    create_user varchar(50) null,
    org_id      varchar(50) null
)
    comment '制度文件查看日志' collate = utf8mb4_general_ci
                               row_format = DYNAMIC;

create table file_law_record
(
    id            bigint auto_increment
        primary key,
    record_id     varchar(50)  null,
    sort_no       int          null comment '排序号',
    title         varchar(100) null comment '规章制度标题',
    subheading    varchar(200) null comment '制度摘要',
    content       text         null comment '文件内容',
    attach_id     text         null comment '相关附件',
    version       varchar(50)  null comment '版本',
    sort_id       varchar(50)  null comment '制度分类',
    status        varchar(2)   null comment '制度状态0:待审批1:审批通过2:审批不通过',
    reader        text         null comment '查阅人员',
    click_count   int          null comment '查看次数',
    approval_time varchar(20)  null comment '审批时间',
    approval_user varchar(50)  null comment '审批人',
    create_time   varchar(20)  null comment '创建时间',
    create_user   varchar(50)  null comment '创建人',
    org_id        varchar(50)  null
)
    comment '制度文件记录' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index file_l_r_i_index
    on file_law_record (record_id);

create table file_law_sort
(
    id          bigint auto_increment
        primary key,
    sort_id     varchar(50)  null,
    sort_no     int          null,
    name        varchar(50)  null,
    parent_id   varchar(50)  null,
    remark      varchar(350) null,
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '制度管理分类' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index file_l_s_s_i_index
    on file_law_sort (sort_id);

create table file_map_item
(
    id               bigint auto_increment
        primary key,
    item_id          varchar(50)  null,
    sort_no          int          null,
    title_name       varchar(100) null comment '文件夹名称',
    sort_id          varchar(50)  null comment '所在目录',
    out_user_role    text         null comment '外网用户',
    out_dept_role    text         null comment '外网部门',
    out_level_role   text         null comment '外网行政级别',
    exc_out_user     text         null comment '外网排除人员',
    in_user_role     text         null comment '内网用户',
    in_dept_role     text         null comment '内网部门',
    in_level_role    text         null comment '内网行政级别',
    exc_in_user      text         null comment '内网排除人员',
    file_create_user text         null comment '创建人员',
    file_manage_user text         null comment '管理人员',
    remark           varchar(400) null,
    create_user      varchar(50)  null,
    create_time      varchar(20)  null,
    org_id           varchar(50)  null
)
    comment '文档地图分类' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index file_m_i_i_i_index
    on file_map_item (item_id);

create table file_map_log
(
    id          bigint auto_increment
        primary key,
    file_id     varchar(50)  null comment '文档Id',
    remark      varchar(400) null comment '事件内容',
    event_type  varchar(50)  null,
    create_time varchar(20)  null,
    create_user varchar(20)  null,
    org_id      varchar(50)  null
)
    comment '文档地图日志' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create table file_map_record
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)  null,
    sort_no     int          null comment '排序号',
    item_id     varchar(50)  null comment '关联分类',
    file_name   varchar(200) null comment '文件名称',
    click_count int          null comment '查看次数',
    attach_id   varchar(50)  null comment '相关附件',
    version     varchar(50)  null comment '版本',
    file_status varchar(2)   null comment '文件状态0有效1作废',
    reader      text         null comment '查看人员',
    attach_role varchar(2)   null comment '附件权限',
    remark      varchar(400) null comment '备注说明',
    create_user varchar(50)  null,
    create_time varchar(20)  null,
    org_id      varchar(50)  null
)
    comment '文档地图文件记录' collate = utf8mb4_general_ci
                               row_format = DYNAMIC;

create index file_m_r_i_i_index
    on file_map_record (item_id);

create index file_m_r_r_i_index
    on file_map_record (record_id);

create table file_map_sort
(
    id          bigint auto_increment
        primary key,
    sort_id     varchar(50)  null,
    sort_no     int          null,
    name        varchar(255) null,
    parent_id   varchar(50)  null,
    remark      varchar(350) null,
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '文档地图分类' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index file_m_s_s_i_index
    on file_map_sort (sort_id);

create table fixed_assets
(
    id             bigint auto_increment
        primary key,
    assets_id      varchar(50)  null comment '资产ID',
    assets_name    varchar(255) null comment '资产名称',
    assets_code    varchar(50)  null comment '资产编号',
    sort_id        varchar(50)  null comment '资产分类ID',
    sort_no        int          null comment '排序号',
    attach_id      text         null comment '附件',
    remark         varchar(400) null comment '备注',
    own_dept       varchar(50)  null comment '当前所在部门',
    model          varchar(255) null comment '型号',
    brand          varchar(100) null comment '品牌',
    unit           varchar(50)  null comment '计量单位',
    purchase_price varchar(10)  null comment '采购价格',
    depreciation   varchar(2)   null comment '折旧方式',
    purchase_time  varchar(20)  null comment '采购时间',
    status         varchar(2)   null comment '0:空闲,1:已在使用2:报废',
    storage_id     varchar(50)  null comment '存放仓库',
    create_time    varchar(20)  null,
    create_user    varchar(50)  null,
    org_id         varchar(50)  null
)
    comment '固定资产记录' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index fixed_a_a_i_index
    on fixed_assets (assets_id);

create index fixed_a_s_i_index
    on fixed_assets (sort_id);

create table fixed_assets_allocation
(
    id           bigint auto_increment
        primary key,
    record_id    varchar(50) null comment '记录ID',
    assets_id    varchar(50) null comment '资产ID',
    old_own_dept varchar(50) null comment '原始部门',
    new_own_dept varchar(50) null comment '调拨到的新部门',
    remark       text        null comment '备注',
    create_time  varchar(20) null comment '调拨时间',
    create_user  varchar(50) null comment '调拨人',
    org_id       varchar(50) null
)
    comment '固定资产调拨' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index fixed_a_a_a_i_index
    on fixed_assets_allocation (assets_id);

create index fixed_a_a_r_i_index
    on fixed_assets_allocation (record_id);

create table fixed_assets_apply
(
    id            bigint auto_increment
        primary key,
    apply_id      varchar(50)  null comment '申请ID',
    title         varchar(200) null comment '申请标题',
    assets_id     varchar(50)  null comment '资产Id',
    used_user     varchar(50)  null comment '使用人',
    used_dept     varchar(50)  null comment '使用部门',
    remark        varchar(200) null comment '备注说明',
    status        varchar(2)   null comment '状态',
    approval_user varchar(50)  null comment '审批人',
    approval_time varchar(20)  null comment '审批时间',
    idea_text     varchar(200) null comment '审批意见',
    create_user   varchar(50)  null,
    create_time   varchar(20)  null,
    org_id        varchar(50)  null
)
    comment '固定资产申请' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index fixed_a_a_a_id_index
    on fixed_assets_apply (assets_id);

create index fixed_a_a_ay_i_index
    on fixed_assets_apply (apply_id);

create table fixed_assets_repair
(
    id                  bigint auto_increment
        primary key,
    repair_id           varchar(50)  null,
    assets_id           varchar(50)  null comment '资产ID',
    assets_code         varchar(50)  null comment '资产编号',
    problem_description varchar(500) null comment '问题描述',
    status              varchar(2)   null comment '状态',
    fixed_user          varchar(50)  null comment '维护人',
    fixed_time          varchar(20)  null comment '维护时间',
    remark              varchar(200) null comment '备注说明',
    details             varchar(500) null comment '详情',
    applicant           varchar(50)  null comment '报修人',
    attach_id           text         null comment '相关附件',
    create_time         varchar(20)  null,
    create_user         varchar(50)  null,
    org_id              varchar(50)  null
)
    comment '固定资产维护' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index FIXED_A_R_ASSETS_ID_INDEX
    on fixed_assets_repair (assets_id);

create index FIXED_A_R_REPAIR_ID_INDEX
    on fixed_assets_repair (repair_id);

create table fixed_assets_sort
(
    id          bigint auto_increment
        primary key,
    sort_id     varchar(50)  null comment '分类Id',
    sort_no     int          null comment '排序号',
    sort_name   varchar(50)  null comment '分类名称',
    remark      varchar(400) null comment '分类说明',
    parent_id   varchar(50)  null comment '层级',
    create_user varchar(50)  null,
    create_time varchar(20)  null,
    org_id      varchar(50)  null
)
    comment '固定资产分类' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index fixed_a_s_p_i_index
    on fixed_assets_sort (parent_id);

create index fixed_a_s_s_i_index
    on fixed_assets_sort (sort_id);

create table fixed_assets_storage
(
    id           bigint auto_increment
        primary key,
    storage_id   varchar(50)  null,
    sort_no      int          null comment '排序号',
    storage_name varchar(50)  null comment '仓库名称',
    position     varchar(200) null comment '仓库位置',
    manager      varchar(50)  null comment '仓库管理员',
    tel          varchar(50)  null comment '电话',
    remark       varchar(400) null comment '备注说明',
    status       varchar(2)   null comment '仓库状态',
    create_time  varchar(20)  null,
    create_user  varchar(50)  null,
    org_id       varchar(50)  null
)
    comment '固定资产仓库' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index fixed_a_s_st_i_index
    on fixed_assets_storage (storage_id);

create table hr_care_record
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)    null,
    subject     varchar(100)   null comment '关怀主题',
    sort_no     int            null comment '排序号',
    user_id     varchar(50)    null comment '被关怀人员',
    join_user   varchar(400)   null comment '参与人',
    care_type   varchar(5)     null comment '关怀类型',
    care_time   varchar(20)    null comment '关怀时间',
    care_funds  decimal(11, 2) null comment '金额',
    care_result varchar(400)   null comment '关怀原因',
    remark      varchar(400)   null comment '备注说明',
    attach_id   text           null comment '相关附件',
    create_time varchar(20)    null,
    create_user varchar(50)    null,
    org_id      varchar(50)    null
)
    comment '人员关怀' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index hr_c_r_r_i_index
    on hr_care_record (record_id);

create table hr_contract
(
    id             bigint auto_increment
        primary key,
    contract_id    varchar(50)  null comment '人事合同Id',
    sort_no        int          null comment '排序号',
    user_id        varchar(50)  null comment '用户ID',
    sign_type      varchar(2)   null comment '签订类型',
    enterprise     varchar(10)  null comment '单位',
    contract_code  varchar(50)  null comment '合同编号',
    contract_type  varchar(2)   null comment '合同类型',
    specialization varchar(2)   null comment '合同期限属性',
    sign_time      varchar(20)  null comment '合同签订日期',
    end_time       varchar(20)  null comment '合同终止日期',
    start_time     varchar(20)  null comment '合同生效日期',
    msg_type       varchar(255) null comment '消息提醒方式',
    reminder       varchar(2)   null comment '到题是否提醒',
    send_to_user   text         null comment '到期提醒人',
    work_job       varchar(10)  null comment '岗位',
    attach_id      text         null comment '合同附件',
    remark         varchar(400) null,
    create_time    varchar(20)  null,
    create_user    varchar(50)  null,
    org_id         varchar(50)  null
)
    comment '人事合同' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index hr_c_c_i_index
    on hr_contract (contract_id);

create index hr_c_u_i_index
    on hr_contract (user_id);

create table hr_department
(
    id          bigint auto_increment
        primary key,
    dept_id     varchar(50)  null comment '部门id',
    sort_no     int          null comment '部门排序号',
    dept_name   varchar(100) null comment '部门名称',
    level_id    text         null comment '部门层级',
    parent_id   varchar(50)  null comment '父级id',
    dept_tel    varchar(20)  null comment '部门电话',
    dept_email  varchar(50)  null comment '部门邮件',
    dept_fax    varchar(20)  null comment '部门传真',
    dept_lead   varchar(20)  null comment '部门领导，领导账号',
    remark      varchar(400) null comment '部门职能',
    status      varchar(2)   null comment '状态',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null comment '组织机构id'
)
    comment '人力资源部门' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index hr_d_d_i_index
    on hr_department (dept_id);

create table hr_dic
(
    id          bigint auto_increment
        primary key,
    dic_id      varchar(50)            null,
    sort_no     int                    null comment '排序号',
    code        varchar(50)            null comment '分类码的值',
    name        varchar(50)            null comment '分类码名称',
    key_value   varchar(50)            null comment '键值',
    status      varchar(2) default '1' null comment '1:启用0:停用',
    parent_id   varchar(50)            null comment '模块标识',
    create_time varchar(20)            null,
    create_user varchar(50)            null,
    org_id      varchar(50)            null
)
    comment '人力资源字典' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index hr_d_c_i_index
    on hr_dic (dic_id);

create index hr_d_m_index
    on hr_dic (parent_id);

create table hr_evaluate
(
    id             bigint auto_increment
        primary key,
    record_id      varchar(50)   null,
    user_id        varchar(50)   null,
    attitude_level decimal(5, 2) null comment '工作态度',
    learn_level    decimal(5, 2) null comment '学习态度',
    skill_level    decimal(5, 2) null comment '工作技能',
    remark         varchar(400)  null comment '备注说明',
    status         varchar(2)    null comment '综合评价',
    create_time    varchar(255)  null,
    create_user    varchar(255)  null,
    org_id         varchar(50)   null
)
    comment '人力资源综合评价' collate = utf8mb4_general_ci
                               row_format = DYNAMIC;

create index hr_e_r_i_index
    on hr_evaluate (record_id);

create index hr_e_u_i_index
    on hr_evaluate (user_id);

create table hr_incentive
(
    id               bigint auto_increment
        primary key,
    sort_no          int          null comment '排序号',
    incentive_id     varchar(50)  null comment '奖惩记录ID',
    incentive_type   varchar(2)   null comment '奖惩类型',
    incentive_item   varchar(3)   null comment '奖惩原因',
    user_id          varchar(50)  null comment '关联用户ID',
    incentive_amount double       null comment '奖惩金额',
    attach_id        text         null comment '相关附件',
    remark           varchar(400) null comment '备注说明',
    incentive_time   varchar(20)  null comment '奖惩时间',
    create_time      varchar(20)  null,
    create_user      varchar(50)  null,
    org_id           varchar(50)  null
)
    comment '人力资奖惩记录' collate = utf8mb4_general_ci
                             row_format = DYNAMIC;

create index hr_i_i_i_index
    on hr_incentive (incentive_id);

create index hr_i_u_i_index
    on hr_incentive (user_id);

create table hr_kpi_item
(
    id          bigint auto_increment
        primary key,
    item_id     varchar(50)  null comment '指标ID',
    sort_no     int          null comment '排序号',
    title       varchar(100) null comment '指标标题',
    kpi_type    varchar(50)  null comment '类型',
    item_json   text         null comment '指标内容',
    remark      varchar(400) null comment '备注说明',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '人力考核指标集' collate = utf8mb4_general_ci
                             row_format = DYNAMIC;

create index hr_k_i_i_i_index
    on hr_kpi_item (item_id);

create table hr_kpi_plan
(
    id          bigint auto_increment
        primary key,
    sort_no     int          null,
    plan_id     varchar(50)  null,
    title       varchar(100) null comment '考核标题',
    begin_time  varchar(20)  null comment '考核开始时间',
    end_time    varchar(20)  null comment '考核结束时间',
    kpi_rule    varchar(2)   null comment '考核规则',
    item_id     varchar(50)  null comment '考核项Id',
    charge_user varchar(50)  null comment '考核人',
    user_role   text         null comment '被考核人',
    dept_role   text         null comment '被考核人',
    level_role  text         null comment '被考核人',
    attach_id   text         null comment '相关附件',
    msg_type    varchar(50)  null comment '消息提醒方式',
    remark      varchar(400) null comment '备注说明',
    status      varchar(2)   null comment '0:未生效，1：生效中，2：终止',
    create_user varchar(50)  null,
    create_time varchar(20)  null,
    org_id      varchar(50)  null
)
    comment '考核计划' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index hr_k_p_b_t_inex
    on hr_kpi_plan (begin_time);

create index hr_k_p_e_t_index
    on hr_kpi_plan (end_time);

create index hr_k_p_p_i_index
    on hr_kpi_plan (plan_id);

create table hr_kpi_plan_record
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)    null,
    plan_id     varchar(50)    null comment '关联计划ID',
    item_id     varchar(50)    null comment '关联考核指标',
    score       decimal(10, 2) null comment '分数',
    status      varchar(2)     null comment '0:未考核，1:已考核',
    account_id  varchar(50)    null comment '被考核人',
    charge_user varchar(50)    null comment '考核人',
    remark      varchar(1200)  null comment '说明',
    create_time varchar(20)    null,
    create_user varchar(50)    null,
    org_id      varchar(50)    null
)
    comment '人力资源考核详情' collate = utf8mb4_general_ci
                               row_format = DYNAMIC;

create index hr_k_r_i_i_index
    on hr_kpi_plan_record (item_id);

create index hr_k_r_p_i_index
    on hr_kpi_plan_record (plan_id);

create index hr_k_r_r_i_index
    on hr_kpi_plan_record (record_id);

create table hr_learn_record
(
    id             bigint auto_increment
        primary key,
    record_id      varchar(50)  null,
    sort_no        int          null comment '排序号',
    user_id        varchar(50)  null comment '关联用户',
    school_name    varchar(100) null comment '学校',
    begin_time     varchar(20)  null comment '开始时间',
    end_time       varchar(20)  null comment '结束时间',
    major          varchar(100) null comment '专业',
    highset_degree varchar(5)   null comment '学历',
    honor          varchar(400) null comment '获奖情况',
    cerificate     varchar(400) null comment '证书',
    cerifier       varchar(20)  null comment '证明人',
    remark         varchar(400) null comment '备注',
    attach_id      text         null comment '相关附件',
    create_time    varchar(20)  null,
    create_user    varchar(50)  null,
    org_id         varchar(50)  null
)
    comment '学习经历' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index hr_l_r_r_i_index
    on hr_learn_record (record_id);

create table hr_leave_record
(
    id               bigint auto_increment
        primary key,
    record_id        varchar(50)    null,
    sort_no          int            null,
    user_id          varchar(50)    null comment '关联用户',
    leave_type       varchar(50)    null comment '离职类型',
    apply_time       varchar(20)    null comment '申请离职日期',
    plan_time        varchar(20)    null comment '拟离职日期',
    fact_time        varchar(20)    null comment '实际离职日期',
    last_salary_time varchar(20)    null comment '工资截止日期',
    salary           decimal(10, 2) null comment '离职当月薪资',
    trace            varchar(400)   null comment '离职去向',
    leave_condition  varchar(400)   null comment '离职手续',
    remark           varchar(400)   null comment '备注说明',
    attach_id        text           null comment '相关附件',
    create_time      varchar(20)    null,
    create_user      varchar(50)    null,
    org_id           varchar(50)    null
)
    comment '人事离职记录' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index hr_lv_r_r_i_index
    on hr_leave_record (record_id);

create index hr_lv_r_u_i_index
    on hr_leave_record (user_id);

create table hr_licence
(
    id            bigint auto_increment
        primary key,
    sort_no       int          null comment '排序号',
    licence_id    varchar(50)  null,
    name          varchar(100) null comment '证照名称',
    user_id       varchar(50)  null comment '关联用户',
    licence_code  varchar(100) null comment '证件编号',
    begin_time    varchar(20)  null comment '生效日期',
    end_time      varchar(20)  null comment '截止日期',
    notified_body varchar(200) null comment '发证机构',
    licence_type  varchar(10)  null comment '证照类型',
    send_to_user  varchar(50)  null comment '提醒人',
    msg_type      varchar(50)  null comment '提醒方式',
    remark        varchar(400) null comment '备注说明',
    attach_id     text         null comment '相关附件',
    reminder      varchar(2)   null comment '到期提醒人',
    create_time   varchar(20)  null,
    create_user   varchar(50)  null,
    org_id        varchar(50)  null
)
    comment '人力资源证照表' collate = utf8mb4_general_ci
                             row_format = DYNAMIC;

create index hr_l_l_i_index
    on hr_licence (licence_id);

create index hr_l_u_i_index
    on hr_licence (user_id);

create table hr_personnel_transfer
(
    id                 bigint auto_increment
        primary key,
    transfer_id        varchar(50)  null,
    title              varchar(100) null comment '文件标题',
    user_id            varchar(50)  null,
    sort_no            int          null,
    transfer_type      varchar(5)   null comment '调动类型',
    transfer_time      varchar(20)  null comment '调动日期',
    start_time         varchar(20)  null comment '调动生效日期',
    comp_name          varchar(255) null comment '调动前单位名称',
    transfer_comp      varchar(50)  null comment '调动前单位',
    level_name         varchar(50)  null comment '调动前职务',
    transfer_level     varchar(50)  null comment '调动后职务',
    dept_name          varchar(50)  null,
    transfer_dept      varchar(50)  null,
    transfer_condition varchar(400) null comment '调动手续办理',
    attach_id          text         null,
    remark             varchar(400) null,
    create_time        varchar(20)  null,
    create_user        varchar(50)  null,
    org_id             varchar(50)  null
)
    comment '人力资源人事调动' collate = utf8mb4_general_ci
                               row_format = DYNAMIC;

create index hr_p_t_t_i_index
    on hr_personnel_transfer (transfer_id);

create index hr_p_t_u_i_index
    on hr_personnel_transfer (user_id);

create table hr_recruit_needs
(
    id            bigint auto_increment
        primary key,
    record_id     varchar(50)  null,
    sort_no       int          null comment '排序号',
    title         varchar(100) null comment '标题',
    dept_name     varchar(50)  null comment '需求部门',
    user_count    int          null comment '人数',
    skills        varchar(200) null comment '特长',
    major         varchar(50)  null comment '专业',
    work_job      varchar(5)   null comment '工种',
    sex           varchar(2)   null comment '性别',
    last_time     varchar(20)  null comment '到岗时间',
    birth_day     varchar(20)  null comment '出生日期',
    education     varchar(50)  null comment '学历',
    status        varchar(2)   null comment '状态：0：已提交1：已纳人招聘计划',
    approved_time varchar(20)  null comment '审批时间',
    occupation    varchar(5)   null comment '员工类型',
    plan_id       varchar(50)  null comment '关联计划ID',
    remark        varchar(400) null comment '备注说明',
    attach_id     text         null comment '相关附件',
    create_time   varchar(20)  null,
    create_user   varchar(50)  null,
    org_id        varchar(50)  null
)
    comment '人力资源招聘计划' collate = utf8mb4_general_ci
                               row_format = DYNAMIC;

create index hr_r_n_d_i_index
    on hr_recruit_needs (dept_name);

create index hr_r_n_r_i_index
    on hr_recruit_needs (record_id);

create table hr_recruit_plan
(
    id            bigint auto_increment
        primary key,
    plan_id       varchar(50)  null comment '招聘计划ID',
    sort_no       int          null comment '排序号',
    title         varchar(100) null comment '计划标题',
    begin_time    varchar(20)  null comment '开始时间',
    end_time      varchar(20)  null comment '结束',
    plan_end_time varchar(20)  null comment '需求填报时间',
    approved_user varchar(50)  null comment '审批人',
    attach_id     text         null comment '相关附件',
    remark        varchar(400) null comment '备注说明',
    create_time   varchar(20)  null,
    create_user   varchar(50)  null,
    org_id        varchar(50)  null
)
    comment '人力招聘计划' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index hr_r_p_p_i_index
    on hr_recruit_plan (plan_id);

create table hr_recruit_task
(
    id          bigint auto_increment
        primary key,
    task_id     varchar(50)    null comment '招聘任务ID',
    plan_id     varchar(50)    null comment '关联招聘计划ID',
    user_name   varchar(50)    null comment '人员姓名',
    link_tel    varchar(50)    null comment '联系电话',
    work_date   varchar(20)    null comment '到岗日期',
    salary      decimal(10, 2) null comment '薪资',
    work_job    varchar(50)    null comment '工种',
    remark      varchar(400)   null comment '备注说明',
    attach_id   text           null comment '相关附件',
    create_time varchar(20)    null,
    create_user varchar(50)    null,
    org_id      varchar(50)    null
)
    comment '人力资源招聘记录' collate = utf8mb4_general_ci
                               row_format = DYNAMIC;

create index hr_r_t_p_i_index
    on hr_recruit_task (plan_id);

create index hr_r_t_t_i_index
    on hr_recruit_task (task_id);

create table hr_reinstatement
(
    id                      bigint auto_increment
        primary key,
    record_id               varchar(50)  null,
    sort_no                 int          null comment '排序号',
    user_id                 varchar(50)  null comment '复职人员',
    reinstatement_type      varchar(5)   null comment '复职类型',
    apply_time              varchar(20)  null comment '申请日期',
    plan_time               varchar(20)  null comment '拟复职日期',
    salary_time             varchar(20)  null comment '工资恢复日期',
    reinstatement_condition varchar(400) null comment '复职手续办理',
    remark                  varchar(400) null comment '备注说明',
    attach_id               text         null comment '相关附件',
    create_time             varchar(20)  null,
    create_user             varchar(50)  null,
    org_id                  varchar(50)  null
)
    comment '人力资源人员复职' collate = utf8mb4_general_ci
                               row_format = DYNAMIC;

create index hr_r_r_i_index
    on hr_reinstatement (record_id);

create table hr_salary_record
(
    id                bigint auto_increment
        primary key,
    record_id         varchar(50)    null,
    sort_no           int            null comment '排序号',
    user_id           varchar(50)    null comment '关联用户',
    year              varchar(5)     null comment '年份',
    month             varchar(5)     null comment '月份',
    post_salary       decimal(10, 2) null comment '岗位工资',
    level_salary      decimal(10, 2) null comment '薪级工资',
    food_salary       decimal(10, 2) null comment '粮油补贴',
    post_salary_other decimal(10, 2) null comment '特殊岗位津贴',
    transport_salary  decimal(10, 2) null comment '交通补贴',
    post_allowance    decimal(10, 2) null comment '岗位津贴',
    sum_amount        decimal(10, 2) null comment '应发合计',
    pensoin           decimal(10, 2) null comment '退休金',
    unemployment      decimal(10, 2) null comment '失业',
    medical           decimal(10, 2) null comment '医保',
    accumulation_fund decimal(10, 2) null comment '公积金',
    tax               decimal(10, 2) null comment '个人所得税',
    cost_other        decimal(10, 2) null comment '其它费用',
    real_cost         decimal(10, 2) null comment '实扣费用',
    real_salary       decimal(10, 2) null comment '实发工资',
    msg_type          varchar(200)   null comment '消息提醒方式',
    remark            varchar(400)   null comment '备注说明',
    create_time       varchar(20)    null,
    create_user       varchar(50)    null,
    org_id            varchar(50)    null
)
    comment '人力资源薪资' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index hr_s_r_r_i_index
    on hr_salary_record (record_id);

create index hr_s_r_u_i_index
    on hr_salary_record (user_id);

create table hr_title_evaluation
(
    id                bigint auto_increment
        primary key,
    record_id         varchar(50)  null comment '职称评定记录ID',
    sort_no           int          null comment '排序号',
    user_id           varchar(50)  null comment '关联人员ID',
    post_name         varchar(50)  null comment '获取职称',
    get_type          varchar(5)   null comment '获取方式',
    apply_time        varchar(20)  null comment '申报时间',
    receive_time      varchar(20)  null comment '获取时间',
    next_post_name    varchar(50)  null comment '下次申报职称',
    next_apply_time   varchar(20)  null comment '下次申报时间',
    employ_post       varchar(50)  null comment '聘用职务',
    employ_comp       varchar(50)  null comment '聘用单位',
    employ_begin_time varchar(20)  null comment '聘用开始时间',
    employ_end_time   varchar(20)  null comment '聘用结束时间',
    attach_id         text         null comment '相关附件',
    remark            varchar(400) null comment '备注说明',
    create_time       varchar(20)  null,
    create_user       varchar(50)  null,
    org_id            varchar(50)  null
)
    comment '人力资源职称评定' collate = utf8mb4_general_ci
                               row_format = DYNAMIC;

create index hr_t_e_r_i_index
    on hr_title_evaluation (record_id);

create index hr_t_e_u_i_index
    on hr_title_evaluation (user_id);

create table hr_train_record
(
    id                  bigint auto_increment
        primary key,
    record_id           varchar(50)  null,
    sort_no             int          null,
    title               varchar(100) null,
    train_code          varchar(50)  null comment '培训计划编号',
    channel             varchar(5)   null comment '培训渠道',
    course_type         varchar(255) null comment '培训形式',
    hold_dept           varchar(50)  null comment '主办部门',
    charge_person       varchar(50)  null comment '负责人',
    user_count          int          null comment '参加培训人数',
    address             varchar(255) null comment '培训地址',
    institution_name    varchar(100) null comment '培训机构名称',
    institution_user    varchar(50)  null comment '培训机构联系人',
    institution_contact varchar(100) null comment '培训机构联系人',
    course_name         varchar(100) null comment '课程名称',
    course_time         int          null comment '总课时',
    begin_time          varchar(20)  null comment '开课日期',
    end_time            varchar(20)  null comment '结束日期',
    founds              decimal      null comment '总经费',
    approved_user       varchar(50)  null comment '审批人',
    join_dept           text         null comment '参加部门',
    join_user           text         null comment '参加人员',
    join_user_level     text         null comment '参加职务',
    train_requires      text         null comment '培训要求',
    description         text         null comment '培训说明',
    status              varchar(2)   null comment '0审批中1审批通过2审批未通过',
    approved_time       varchar(20)  null comment '审批时间',
    idea_text           varchar(400) null comment '审批意见',
    attach_id           text         null,
    remark              varchar(400) null,
    create_time         varchar(20)  null,
    create_user         varchar(50)  null,
    org_id              varchar(50)  null
)
    comment '人力次源人事培训' collate = utf8mb4_general_ci
                               row_format = DYNAMIC;

create index hr_t_r_r_i_index
    on hr_train_record (record_id);

create table hr_user
(
    id                   bigint auto_increment
        primary key,
    sort_no              int            null comment '排序号',
    account_id           varchar(50)    null comment 'OA账号',
    user_id              varchar(50)    null comment 'ID号',
    dept_id              varchar(50)    null comment '部门',
    user_level           varchar(50)    null comment '职务',
    user_name            varchar(20)    null,
    user_name_en         varchar(20)    null comment '英文名字',
    work_no              varchar(50)    null comment '工号',
    staff_no             varchar(50)    null comment '人员编号',
    before_user_name     varchar(20)    null comment '曾用户',
    sex                  varchar(2)     null comment '性别',
    staff_card_no        varchar(18)    null comment '身份证号',
    birth_day            varchar(10)    null comment '出生日期',
    annual_leave         decimal(10, 2) null comment '年休假',
    animal               varchar(2)     null comment '生肖',
    native_place         varchar(20)    null comment '籍贯',
    address              varchar(50)    null comment '现住地址',
    blood_type           varchar(5)     null comment '血型',
    nationalty           varchar(20)    null comment '民族',
    marital_status       varchar(2)     null comment '婚姻状况',
    health               varchar(50)    null comment '健康状况',
    political_status     varchar(10)    null comment '政治面貌',
    join_party_time      varchar(10)    null comment '入党时间',
    staff_type           varchar(10)    null comment '户口类别',
    staff_address        varchar(50)    null comment '户口所在地',
    work_type            varchar(10)    null,
    wages_level          varchar(50)    null comment '工资级别',
    occupation           varchar(50)    null comment '员工类型',
    employed_time        varchar(10)    null comment '入职时间',
    work_status          varchar(10)    null comment '在职状态',
    work_job             varchar(10)    null comment '岗位',
    phone                varchar(50)    null comment '联系电话',
    attend_type          varchar(50)    null comment '考勤排班类型',
    technical_title      varchar(10)    null comment '职称',
    work_level           varchar(10)    null comment '职称级别',
    mobile_no            varchar(15)    null comment '手机号',
    wx_no                varchar(50)    null comment '微信号码',
    email                varchar(50)    null comment '电子邮件',
    home_address         varchar(50)    null comment '家庭地址',
    qq                   varchar(20)    null,
    other_contact        varchar(50)    null comment '其他联系方式',
    bank                 varchar(50)    null comment '开户行',
    bank_account         varchar(50)    null comment '银行账户',
    highset_shool        varchar(10)    null comment '学历',
    highset_degree       varchar(10)    null comment '学位',
    graduation_time      varchar(10)    null comment '毕业时间',
    graduation_shool     varchar(50)    null comment '毕业学校',
    major                varchar(50)    null comment '专业',
    skills               varchar(80)    null comment '特长',
    other_language       varchar(20)    null comment '外语语种',
    other_language_level varchar(80)    null comment '外语水平',
    cretificate          varchar(400)   null comment '职务情况',
    surety               varchar(400)   null comment '担保记录',
    insure               varchar(400)   null comment '社保缴纳情况',
    body_examim          varchar(400)   null comment '体检记录',
    remark               varchar(400)   null comment '备注',
    avatar               varchar(200)   null comment '工作照',
    attach_id            text           null comment '相关附件',
    create_time          varchar(20)    null,
    create_user          varchar(50)    null,
    org_id               varchar(50)    null comment '机构码'
)
    comment '人力资源用户表' collate = utf8mb4_general_ci
                             row_format = DYNAMIC;

create index hr_u_i_a_i_index
    on hr_user (account_id);

create index hr_u_i_u_i_index
    on hr_user (user_id);

create table hr_welfare_record
(
    id           bigint auto_increment
        primary key,
    record_id    varchar(50)  null,
    sort_no      int          null comment '排序号',
    user_id      varchar(50)  null comment '关联用户Id',
    title        varchar(100) null comment '标题',
    remark       varchar(400) null comment '备注说明',
    welfare_type varchar(2)   null comment '福利类型',
    amount       decimal      null comment '金额',
    year         varchar(4)   null comment '年度',
    month        varchar(2)   null comment '月份',
    create_time  varchar(20)  null,
    create_user  varchar(50)  null,
    org_id       varchar(50)  null
)
    comment '人力资源人员福利' collate = utf8mb4_general_ci
                               row_format = DYNAMIC;

create index hr_w_r_r_i_index
    on hr_welfare_record (record_id);

create index hr_w_r_u_i_index
    on hr_welfare_record (user_id);

create table hr_work_record
(
    id               bigint auto_increment
        primary key,
    record_id        varchar(50)  null,
    sort_no          int          null comment '排序号',
    user_id          varchar(50)  null comment '关联用户ID',
    post             varchar(50)  null comment '担任职务',
    dept_name        varchar(50)  null comment '所在部门',
    cerifier         varchar(20)  null comment '证明人',
    begin_time       varchar(20)  null comment '开始时间',
    end_time         varchar(20)  null comment '结束时间',
    industry         varchar(50)  null comment '行业类别',
    nature           varchar(5)   null comment '公司类型',
    comp_name        varchar(100) null comment '公司名称',
    job_content      varchar(400) null comment '工作内容',
    reason_for_leave varchar(400) null comment '离职原因',
    achievement      varchar(400) null comment '工作成就',
    remark           varchar(400) null comment '备注说明',
    attach_id        text         null comment '相关附件',
    create_time      varchar(20)  null,
    create_user      varchar(50)  null,
    org_id           varchar(50)  null
)
    comment '人力资源工作经历' collate = utf8mb4_general_ci
                               row_format = DYNAMIC;

create index hr_w_r_re_i_index
    on hr_work_record (record_id);

create index hr_w_u_i_index
    on hr_work_record (user_id);

create table hr_work_skills
(
    id                bigint auto_increment
        primary key,
    record_id         varchar(50)  null,
    sort_no           int          null comment '排序号',
    user_id           varchar(50)  null comment '关联人员ID',
    name              varchar(50)  null comment '技能名称',
    skills_level      varchar(5)   null comment '技能等级',
    skills_cerificate varchar(2)   null comment '0：无证书，1：有证书',
    begin_time        varchar(20)  null comment '生效时间',
    end_time          varchar(20)  null comment '到期时间',
    notified_body     varchar(100) null comment '发证机构',
    attach_id         text         null comment '相关附件',
    remark            varchar(400) null comment '备注说明',
    create_time       varchar(20)  null,
    create_user       varchar(50)  null,
    org_id            varchar(50)  null
)
    comment '人力资源工作特长' collate = utf8mb4_general_ci
                               row_format = DYNAMIC;

create index hr_w_s_r_i_index
    on hr_work_skills (record_id);

create index hr_w_s_u_i_index
    on hr_work_skills (user_id);

create table im_group_chat_content
(
    id                varchar(40)                                       not null
        primary key,
    createdDateTime   varchar(32)  default '0001-01-01 00:00:00'        not null,
    createdTimestamp  bigint       default 0                            not null,
    isDeleted         int          default 0                            not null,
    updatedDateTime   varchar(32)  default '0001-01-01 00:00:00'        not null,
    updatedTimestamp  bigint       default 0                            not null,
    dateTime          datetime(6)  default '0001-01-01 00:00:00.000000' not null,
    groupAvatar       varchar(500) default ''                           not null,
    groupHead         varchar(5)   default '1'                          not null,
    groupId           varchar(40)  default ''                           not null,
    groupName         varchar(100) default ''                           not null,
    messageKey        varchar(80)  default ''                           not null,
    timestamp         bigint       default 0                            not null,
    userAvatar        varchar(500) default ''                           not null,
    userGroupNickname varchar(100) default ''                           not null,
    userHead          varchar(5)   default '1'                          not null,
    userId            varchar(40)  default ''                           not null,
    userName          varchar(200) default ''                           not null,
    userNickname      varchar(100) default ''                           not null,
    userPosition      varchar(2)   default '3'                          not null
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index ingcc_groupId
    on im_group_chat_content (groupId);

create index ingcc_messageKey
    on im_group_chat_content (messageKey);

create index ingcc_timestamp
    on im_group_chat_content (timestamp);

create index ingcc_userId
    on im_group_chat_content (userId);

create table im_group_chat_item
(
    id               varchar(40)                               not null
        primary key,
    createdDateTime  varchar(32) default '0001-01-01 00:00:00' not null,
    createdTimestamp bigint      default 0                     not null,
    isDeleted        int         default 0                     not null,
    updatedDateTime  varchar(32) default '0001-01-01 00:00:00' not null,
    updatedTimestamp bigint      default 0                     not null,
    contentId        varchar(40) default ''                    not null,
    filterValue      longtext                                  null,
    groupId          varchar(40) default ''                    not null,
    messageKey       varchar(80) default ''                    not null,
    originalValue    longtext                                  null,
    section          int         default 0                     not null,
    sort             int         default 0                     not null,
    timestamp        bigint      default 0                     not null,
    type             varchar(5)  default ''                    not null,
    userId           varchar(40) default ''                    not null
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index index_cId
    on im_group_chat_item (contentId);

create index index_gId
    on im_group_chat_item (groupId);

create index index_mKey
    on im_group_chat_item (messageKey);

create index index_ttp
    on im_group_chat_item (timestamp);

create index index_uId
    on im_group_chat_item (userId);

create table im_group_chat_unread
(
    id               varchar(40)                               not null
        primary key,
    createdDateTime  varchar(32) default '0001-01-01 00:00:00' not null,
    createdTimestamp bigint      default 0                     not null,
    isDeleted        int         default 0                     not null,
    updatedDateTime  varchar(32) default '0001-01-01 00:00:00' not null,
    updatedTimestamp bigint      default 0                     not null,
    groupId          varchar(40) default ''                    not null,
    lastContentId    varchar(40) default ''                    not null,
    timestamp        bigint      default 0                     not null,
    unreadCount      int         default 0                     not null,
    userId           varchar(40) default ''                    not null
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index igcc_groupId
    on im_group_chat_unread (groupId);

create index igcc_userId
    on im_group_chat_unread (userId);

create table im_recent_chat
(
    id               varchar(40)                               not null
        primary key,
    createdDateTime  varchar(32) default '0001-01-01 00:00:00' not null,
    createdTimestamp bigint      default 0                     not null,
    isDeleted        int         default 0                     not null,
    updatedDateTime  varchar(32) default '0001-01-01 00:00:00' not null,
    updatedTimestamp bigint      default 0                     not null,
    chatId           varchar(40) default ''                    not null,
    contentId        varchar(40) default ''                    not null,
    dateTime         datetime(6)                               not null,
    messageKey       varchar(40) default ''                    not null,
    timestamp        bigint                                    not null,
    type             varchar(40) default ''                    not null,
    userId           varchar(40) default ''                    not null
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index irc_chatId
    on im_recent_chat (chatId);

create index irc_contentId
    on im_recent_chat (contentId);

create index irc_messageKey
    on im_recent_chat (messageKey);

create index irc_timestamp
    on im_recent_chat (timestamp);

create index irc_userId
    on im_recent_chat (userId);

create table im_user_chat_content
(
    id                    varchar(255)                                      not null
        primary key,
    createdDateTime       varchar(32)  default '0001-01-01 00:00:00'        not null,
    createdTimestamp      bigint       default 0                            not null,
    isDeleted             int          default 0                            not null,
    updatedDateTime       varchar(32)  default '0001-01-01 00:00:00'        not null,
    updatedTimestamp      bigint       default 0                            not null,
    dateTime              datetime(6)  default '0001-01-01 00:00:00.000000' not null,
    isRead                varchar(2)   default '0'                          null,
    isSend                varchar(2)   default '0'                          null,
    messageKey            varchar(80)  default ''                           not null,
    ownKey                varchar(100) default ''                           not null,
    receiveUserAvatar     varchar(500) default ''                           not null,
    receiveUserHead       varchar(5)   default ''                           not null,
    receiveUserId         varchar(40)  default ''                           not null,
    receiveUserName       varchar(200) default ''                           not null,
    receiveUserNickname   varchar(100) default ''                           not null,
    receiveUserRemarkName varchar(100) default ''                           not null,
    sendUserAvatar        varchar(500) default ''                           not null,
    sendUserHead          varchar(5)   default '1'                          not null,
    sendUserId            varchar(40)  default ''                           not null,
    sendUserName          varchar(200) default ''                           not null,
    sendUserNickname      varchar(100) default ''                           not null,
    sendUserRemarkName    varchar(100) default ''                           not null,
    timestamp             bigint       default 0                            not null
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index index_messageKey
    on im_user_chat_content (messageKey);

create index index_receiveUserId
    on im_user_chat_content (receiveUserId);

create index index_sendUserId
    on im_user_chat_content (sendUserId);

create index index_timestamp
    on im_user_chat_content (timestamp);

create table im_user_chat_item
(
    id               varchar(40)                                not null
        primary key,
    createdDateTime  varchar(32)  default '0001-01-01 00:00:00' not null,
    createdTimestamp bigint       default 0                     not null,
    isDeleted        int          default 0                     not null,
    updatedDateTime  varchar(32)  default '0001-01-01 00:00:00' not null,
    updatedTimestamp bigint       default 0                     not null,
    contentId        varchar(40)  default ''                    not null,
    filterValue      longtext                                   null,
    messageKey       varchar(80)  default ''                    not null,
    originalValue    longtext                                   null,
    ownKey           varchar(100) default ''                    not null,
    receiveUserId    varchar(40)  default ''                    not null,
    section          int          default 0                     not null,
    sendUserId       varchar(40)  default ''                    not null,
    sort             int          default 0                     not null,
    timestamp        bigint       default 0                     not null,
    type             varchar(5)   default ''                    not null
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index inuci_contentId
    on im_user_chat_item (contentId);

create index inuci_messageKey
    on im_user_chat_item (messageKey);

create index inuci_receiveUserId
    on im_user_chat_item (receiveUserId);

create index inuci_sendUserId
    on im_user_chat_item (sendUserId);

create index inuci_timestamp
    on im_user_chat_item (timestamp);

create table im_user_chat_unread
(
    id               varchar(40)                               not null
        primary key,
    createdDateTime  varchar(32) default '0001-01-01 00:00:00' not null,
    createdTimestamp bigint      default 0                     not null,
    isDeleted        int         default 0                     not null,
    updatedDateTime  varchar(32) default '0001-01-01 00:00:00' not null,
    updatedTimestamp bigint      default 0                     not null,
    lastContentId    varchar(40) default ''                    not null,
    receiveUserId    varchar(40) default ''                    not null,
    sendUserId       varchar(40) default ''                    not null,
    timestamp        bigint      default 0                     not null,
    unreadCount      int         default 0                     not null
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index inucu_receiveUserId
    on im_user_chat_unread (receiveUserId);

create index inucu_sendUserId
    on im_user_chat_unread (sendUserId);

create table im_words_filter
(
    id               varchar(40)                               not null
        primary key,
    createdDateTime  varchar(32) default '0001-01-01 00:00:00' not null,
    createdTimestamp bigint      default 0                     not null,
    isDeleted        int         default 0                     not null,
    updatedDateTime  varchar(32) default '0001-01-01 00:00:00' not null,
    updatedTimestamp bigint      default 0                     not null,
    wordsLevel       int                                       not null,
    words            varchar(255)                              null
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create table invite_bidding
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)  null,
    invite_id   varchar(50)  null comment '关联招标项目',
    ent_id      varchar(50)  null comment '关联企业',
    status      varchar(2)   null comment '0:投标中1:已开标',
    rev_time    varchar(20)  null comment '投标时间',
    attach_id   text         null comment '投标文件',
    link_man    varchar(50)  null comment '联系人',
    tel         varchar(50)  null comment '联系电话',
    email       varchar(50)  null comment '电子邮件',
    remark      varchar(400) null comment '备注说明',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '投标记录' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create table invite_deposit
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)  null comment '保证金唯一标识',
    invite_id   varchar(50)  null comment '关联招标项目',
    ent_id      varchar(50)  null comment '缴纳企业',
    deposit     decimal      null comment '保证金金额',
    rev_time    varchar(20)  null comment '收取日期',
    status      varchar(2)   null comment '0:未回退1:已回退',
    remark      varchar(400) null comment '备注说明',
    back_time   varchar(20)  null comment '退款时间',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '招标保证金' collate = utf8mb4_general_ci
                         row_format = DYNAMIC;

create table invite_dic
(
    id          bigint auto_increment
        primary key,
    dic_id      varchar(50)            null,
    sort_no     int                    null comment '排序号',
    code        varchar(50)            null comment '分类码的值',
    name        varchar(50)            null comment '分类码名称',
    key_value   varchar(50)            null comment '键值',
    status      varchar(2) default '1' null comment '1:启用0:停用',
    parent_id   varchar(50)            null comment '模块标识',
    create_time varchar(20)            null,
    create_user varchar(50)            null,
    org_id      varchar(50)            null
)
    comment '招标字典' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index inv_c_c_c_i_index
    on invite_dic (dic_id);

create index inv_c_m_index
    on invite_dic (parent_id);

create table invite_ent
(
    id                 bigint auto_increment
        primary key,
    ent_id             varchar(50)   null comment '企业ID',
    sort_no            int           null comment '排序号',
    name               varchar(100)  null comment '企业名称',
    code_no            varchar(50)   null comment '企业编码',
    credit_code        varchar(18)   null comment '统一信用代码',
    legal_person       varchar(50)   null comment '企业法人',
    business_scope     text          null comment '经营范围',
    enterprise_size    varchar(50)   null comment '企业规模',
    registered_capital double(15, 4) null comment '注册资本',
    registration_date  varchar(20)   null comment '注册日期',
    registered_address varchar(100)  null comment '注册地址',
    credit_rating      varchar(50)   null comment '信用等级',
    address            varchar(50)   null comment '联系地址',
    link_tel           varchar(50)   null comment '联系电话',
    link_man           varchar(50)   null comment '联系人',
    email              varchar(50)   null comment '电子邮件',
    ent_type           varchar(50)   null comment '企业类型',
    ent_level          varchar(50)   null comment '供应商等级',
    status             varchar(50)   null comment '企业类型',
    remark             varchar(400)  null comment '备注说明',
    create_time        varchar(20)   null,
    create_user        varchar(50)   null,
    org_id             varchar(50)   null
)
    comment '招标供应商' collate = utf8mb4_general_ci
                         row_format = DYNAMIC;

create table invite_ent_lic
(
    id          bigint auto_increment
        primary key,
    lic_id      varchar(50)  null,
    ent_id      varchar(50)  null comment '关联供应商',
    title       varchar(100) null comment '证照名称',
    sort_no     int          null comment '排序号',
    code_no     varchar(255) null comment '证照编号',
    lic_type    varchar(50)  null comment '证照类型',
    attach_id   text         null comment '证照文件',
    begin_time  varchar(20)  null comment '生效日期',
    end_time    varchar(20)  null comment '失效日期',
    remark      varchar(400) null comment '备注说明',
    status      varchar(2)   null comment '0:无效1:有效',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '供应商证照' collate = utf8mb4_general_ci
                         row_format = DYNAMIC;

create table invite_evaluation
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)    null,
    ent_id      varchar(50)    null comment '投标企业',
    invite_id   varchar(50)    null comment '关联项目',
    account_id  varchar(50)    null comment '评分人',
    score       decimal(10, 2) null comment '最终得分',
    remark      varchar(400)   null comment '备注说明',
    create_time varchar(20)    null,
    create_user varchar(50)    null,
    org_id      varchar(50)    null
)
    comment '招标评分记录' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create table invite_file
(
    id          bigint auto_increment
        primary key,
    file_id     varchar(50)    null,
    invite_id   varchar(50)    null comment '关联招标项目',
    edit_dept   varchar(50)    null comment '编制部门',
    edit_time   varchar(20)    null comment '编制时间',
    file_type   varchar(50)    null comment '文件类型',
    version     varchar(50)    null comment '文件版本',
    attach_id   text           null comment '招标文件',
    price       decimal(10, 2) null comment '出售价格',
    quantity    int            null comment '可出售数量',
    status      varchar(2)     null comment '1:可售0:不可售',
    remark      varchar(400)   null comment '备注说明',
    create_time varchar(20)    null,
    create_user varchar(50)    null,
    org_id      varchar(50)    null
)
    comment '招标文件' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create table invite_file_sell
(
    id            bigint auto_increment
        primary key,
    record_id     varchar(50)  null,
    ent_id        varchar(50)  null comment '关联企业',
    file_id       varchar(50)  null comment '出售文件',
    sell_time     varchar(20)  null comment '出售时间',
    receive_email varchar(50)  null comment '接收EMAIL',
    quantity      int          null comment '出售数量',
    amount        decimal      null comment '保证金金额',
    remark        varchar(400) null comment '备注说明',
    create_time   varchar(20)  null,
    create_user   varchar(50)  null,
    org_id        varchar(50)  null
)
    comment '招标文件出售' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create table invite_open
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)    null,
    invite_id   varchar(50)    null comment '关联招标项目',
    ent_id      varchar(50)    null comment '中标企业',
    amount      decimal(10, 2) null comment '中标金额',
    occur_time  varchar(20)    null comment '开标时间',
    score       decimal(10, 2) null comment '中标得分',
    send_org    varchar(50)    null comment '开标单位',
    remark      varchar(400)   null comment '备注明说',
    create_time varchar(20)    null,
    create_user varchar(50)    null,
    org_id      varchar(50)    null
)
    comment '开标记录' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create table invite_record
(
    id           bigint auto_increment
        primary key,
    record_id    varchar(50)  null,
    title        varchar(100) null comment '招标标题',
    code_no      varchar(50)  null comment '编号',
    invite_type  varchar(50)  null comment '招标类型',
    package_type varchar(2)   null comment '0:整包1:分包',
    year         varchar(20)  null comment '年份',
    join_ent     text         null comment '参与企业',
    attach_id    text         null comment '招标文件',
    dept_id      varchar(50)  null comment '招标部门',
    team_id      varchar(50)  null comment '评标小组',
    begin_time   varchar(20)  null comment '开始时间',
    end_time     varchar(20)  null comment '结束时间',
    remark       varchar(400) null comment '备注说明',
    status       varchar(2)   null comment '0:进行中1:已开标',
    create_time  varchar(20)  null,
    create_user  varchar(50)  null,
    org_id       varchar(50)  null
)
    comment '招标记录' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create table invite_role
(
    id               bigint auto_increment
        primary key,
    approve_role     text        null comment '审批人员权限',
    query_user_role  text        null comment '查询人员权限',
    query_dept_role  text        null comment '查询部门权限',
    query_level_role text        null comment '查询职务权限',
    create_time      varchar(20) null,
    create_user      varchar(50) null,
    org_id           varchar(50) null
)
    comment '招标权限设置' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create table invite_score
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)    null,
    ent_id      varchar(50)    null comment '关联企业',
    account_id  varchar(50)    null comment '评分人',
    score       decimal(10, 2) null comment '分数',
    remark      varchar(400)   null comment '备注说明',
    create_time varchar(20)    null,
    create_user varchar(50)    null,
    org_id      varchar(50)    null
)
    comment '招标供应商评分' collate = utf8mb4_general_ci
                             row_format = DYNAMIC;

create table invite_team
(
    id           bigint auto_increment
        primary key,
    team_id      varchar(50)  null,
    avatar       varchar(100) null comment '组长头像',
    title        varchar(100) null comment '标题',
    sort_no      int          null comment '排序号',
    group_leader varchar(50)  null comment '小组领导',
    member       text         null comment '小组成员',
    remark       varchar(400) null comment '备注说明',
    status       varchar(2)   null comment '0:禁用1:启用',
    create_time  varchar(20)  null,
    create_user  varchar(50)  null,
    org_id       varchar(50)  null
)
    comment '评论小组' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create table knowledge
(
    id           bigint auto_increment
        primary key,
    knowledge_id varchar(50)  null,
    title        varchar(255) null comment '知识标题',
    subheading   varchar(200) null comment '摘要',
    sort_no      int          null comment '排序号',
    keywords     varchar(255) null comment '关键字',
    sort_id      varchar(50)  null comment '分类ID',
    content      text         null comment '知识摘要',
    attach_id    text         null comment '文件ID',
    version      varchar(50)  null comment '版本',
    level_star   int          null,
    reminder     text         null comment '提醒人',
    msg_type     varchar(50)  null comment '消息提醒类型',
    create_time  varchar(20)  null,
    create_user  varchar(50)  null,
    org_id       varchar(50)  null
)
    comment '学习文件记录' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index kn_c_t_index
    on knowledge (create_time);

create index kn_k_i_index
    on knowledge (knowledge_id);

create index kn_s_i_index
    on knowledge (sort_id);

create table knowledge_comment
(
    id           bigint auto_increment
        primary key,
    comment_id   varchar(50)  null,
    knowledge_id varchar(50)  null comment '关联文件ID',
    level_star   double(3, 1) null comment '星级',
    comm_type    varchar(2)   null comment '评论方式',
    remark       varchar(400) null comment '备注说明',
    create_time  varchar(20)  null,
    create_user  varchar(50)  null,
    org_id       varchar(50)  null
)
    comment '学习文件评论' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index kn_c_c_i_index
    on knowledge_comment (comment_id);

create index kn_c_k_i_index
    on knowledge_comment (knowledge_id);

create table knowledge_learn
(
    id           bigint auto_increment
        primary key,
    learn_id     varchar(50) null comment '学习人ID',
    knowledge_id varchar(50) null comment '关联文件记录ID',
    create_time  varchar(20) null,
    create_user  varchar(50) null,
    org_id       varchar(50) null
)
    comment '文件学习记录' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index kn_l_c_t_index
    on knowledge_learn (create_time);

create index kn_l_k_i_index
    on knowledge_learn (knowledge_id);

create index kn_l_l_i_index
    on knowledge_learn (learn_id);

create table knowledge_search
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)  null,
    keyword     varchar(255) null comment '关键词',
    sort_id     varchar(50)  null comment '分类ID',
    count       int          null comment '查询次数',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '文件学习查询关键词' collate = utf8mb4_general_ci
                                 row_format = DYNAMIC;

create index kn_s_k_w_in
    on knowledge_search (keyword);

create index kn_s_re_i_in
    on knowledge_search (record_id);

create index kn_s_so_i_in
    on knowledge_search (sort_id);

create table knowledge_sort
(
    id          bigint auto_increment
        primary key,
    sort_id     varchar(50)  null comment '分类ID',
    sort_no     int          null comment '排序号',
    name        varchar(50)  null comment '分类名称',
    remark      varchar(400) null comment '备注说明',
    parent_id   varchar(50)  null comment '层级',
    create_user varchar(50)  null,
    create_time varchar(20)  null,
    org_id      varchar(50)  null
)
    comment '学习文件分类' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index kn_s_s_i_index
    on knowledge_sort (sort_id);

create index kn_s_s_l_index
    on knowledge_sort (parent_id);

create table lead_activity
(
    id           bigint auto_increment
        primary key,
    record_id    varchar(50)  null,
    title        varchar(100) null comment '活动标题',
    leader       varchar(50)  null comment '领导ID',
    begin_time   varchar(20)  null comment '开始时间',
    end_time     varchar(20)  null comment '结束时间',
    user_role    text         null comment '查询权限',
    dept_role    text         null comment '查询权限',
    level_role   text         null comment '查询权限',
    led_act_type varchar(50)  null comment '行程类型',
    status       varchar(2)   null comment '行程状态',
    remark       text         null comment '备注',
    msg_type     varchar(50)  null,
    create_time  varchar(20)  null,
    create_user  varchar(50)  null,
    org_id       varchar(50)  null
)
    comment '领导日程' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index lead_a_c_t_index
    on lead_activity (create_time);

create index lead_a_r_i_index
    on lead_activity (record_id);

create table leader_mailbox
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)  null,
    title       varchar(200) null comment '标题',
    mail_type   varchar(50)  null comment '类型',
    status      varchar(2)   null comment '状态',
    account_id  varchar(50)  null comment '人员',
    remark      text         null comment '内容',
    attach_id   text         null comment '附件',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '领导信箱记录' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index leader_m_r_i_index
    on leader_mailbox (record_id);

create table leader_mailbox_config
(
    id           bigint auto_increment
        primary key,
    config_id    varchar(50)  null,
    leader       varchar(255) null comment '信息查看人员',
    is_anonymous varchar(255) null comment '是否可以匿名',
    user_role    text         null comment '可发送人员权限',
    dept_role    text         null comment '可发送部门权限',
    level_role   text         null comment '可发送职务权限',
    create_time  varchar(20)  null,
    create_user  varchar(50)  null,
    org_id       varchar(50)  null
)
    comment '领导信箱配置' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index leader_m_c_i_index
    on leader_mailbox_config (config_id);

create index leader_m_l_index
    on leader_mailbox_config (leader);

create table licence_borrowing
(
    id             bigint auto_increment
        primary key,
    record_id      varchar(50)  null,
    lic_id         varchar(50)  null comment '关联证照ID',
    run_id         varchar(50)  null comment '借阅申请流程',
    title          varchar(100) null comment '标题',
    org_name       varchar(100) null comment '借阅单位名称',
    borrowing_user varchar(50)  null comment '借阅人',
    begin_time     varchar(20)  null comment '借阅时间',
    end_time       varchar(20)  null comment '截至日期',
    status         varchar(255) null comment '0:审批中1:审批通过2:审批不通过3:归还',
    back_time      varchar(20)  null comment '归还时间',
    back_user      varchar(50)  null comment '归还人',
    remark         varchar(400) null,
    create_time    varchar(20)  null,
    create_user    varchar(50)  null,
    org_id         varchar(50)  null
)
    comment '单位证照出借' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create table licence_record
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)  null,
    sort_no     int          null comment '排序号',
    lic_code    varchar(50)  null comment '证照编号',
    authority   varchar(200) null comment '发证单位',
    lic_type    varchar(50)  null comment '证照类型',
    title       varchar(100) null comment '证照名称',
    begin_time  varchar(20)  null comment '生效日期',
    end_time    varchar(20)  null comment '失效日期',
    sms_flag    varchar(2)   null comment '到期是否提醒0:不提醒1:提醒',
    reminder    text         null comment '提醒人',
    status      varchar(2)   null comment '0:可出借1:出借中',
    remark      varchar(400) null comment '备注说明',
    attach_id   text         null comment '证照文件',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '单位证照管理' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create table licence_type
(
    id          bigint auto_increment
        primary key,
    type_id     varchar(50)  null comment '分类Id',
    sort_no     int          null comment '排序号',
    name        varchar(255) null comment '分类名称',
    flow_id     varchar(50)  null comment '关联流程',
    parent_id   varchar(50)  null comment '层级',
    remark      varchar(400) null comment '备注说明',
    status      varchar(2)   null comment '0:停用1:启用',
    data_map    text         null comment '字段对应关系',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '单位证照分类' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index lic_t_s_i_index
    on licence_type (type_id);

create table m_function
(
    id               varchar(40)   not null comment '主键id'
        primary key,
    createddatetime  varchar(32)   null comment '创建时间（格式：2019-01-01 00:00:00）',
    createdtimestamp bigint        null comment '创建时间戳（毫秒）',
    isdeleted        int           null comment '是否逻辑删除：0：否、1：是',
    updateddatetime  varchar(32)   null comment '修改时间（格式：2019-01-01 00:00:00）',
    updatedtimestamp bigint        null comment '修改时间戳（毫秒）',
    code             varchar(40)   null comment '菜单编码',
    introduce        varchar(1000) null comment '功能描述',
    isdisable        int           null comment '是否禁用 0：启用 1：停用',
    name             varchar(200)  null comment '菜单名称',
    path             varchar(500)  null comment '功能地址',
    service          varchar(40)   null comment '服务名',
    sort             int           null comment '菜单排序',
    superid          varchar(40)   null comment '上级菜单id'
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create table m_role
(
    id               bigint auto_increment
        primary key,
    createddatetime  varchar(32)   null comment '创建时间（格式：2019-01-01 00:00:00）',
    createdtimestamp bigint        null comment '创建时间戳（毫秒）',
    isdeleted        int           null comment '是否逻辑删除：0：否、1：是',
    updateddatetime  varchar(32)   null comment '修改时间（格式：2019-01-01 00:00:00）',
    updatedtimestamp bigint        null comment '修改时间戳（毫秒）',
    grade            int           null comment '角色级别 0:系统角色1：普通角色',
    introduce        varchar(1000) null comment '角色描述',
    isdisable        int           null comment '是否禁用 0：启用 1：停用',
    name             varchar(100)  null comment '角色名字'
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create table m_role_function
(
    id               bigint auto_increment
        primary key,
    createddatetime  varchar(32) null comment '创建时间（格式：2019-01-01 00:00:00）',
    createdtimestamp bigint      null comment '创建时间戳（毫秒）',
    isdeleted        int         null comment '是否逻辑删除：0：否、1：是',
    updateddatetime  varchar(32) null comment '修改时间（格式：2019-01-01 00:00:00）',
    updatedtimestamp bigint      null comment '修改时间戳（毫秒）',
    functionid       varchar(40) null comment '菜单id',
    roleid           varchar(40) null comment '角色Id'
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create table m_user_role
(
    id               bigint auto_increment
        primary key,
    createddatetime  varchar(32) null comment '创建时间（格式：2019-01-01 00:00:00）',
    createdtimestamp bigint      null comment '创建时间戳（毫秒）',
    isdeleted        int         null comment '是否逻辑删除：0：否、1：是',
    updateddatetime  varchar(32) null comment '修改时间（格式：2019-01-01 00:00:00）',
    updatedtimestamp bigint      null comment '修改时间戳（毫秒）',
    roleid           varchar(40) null comment '角色Id',
    sort             int         null comment '排序',
    userid           varchar(40) null comment '用户Id'
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create table meeting
(
    id            bigint auto_increment
        primary key,
    meeting_id    varchar(50)  null,
    meeting_type  varchar(50)  null comment '会议类型',
    subject       varchar(200) null comment '会议摘要',
    room_id       varchar(50)  null comment '会议室ID',
    meeting_day   varchar(20)  null comment '会议日期',
    meeting_begin int          null comment '会议开始时间',
    meeting_end   int          null comment '会议结束时间',
    begin_time    varchar(20)  null comment '会议开始时间',
    end_time      varchar(20)  null comment '会议结束时间',
    chair         varchar(50)  null comment '主持',
    user_join     text         null comment '参与人',
    dept_join     text         null comment '参与部门',
    level_join    text         null comment '参与职务',
    other_join    text         null comment '外部参会人员',
    notes_user    varchar(50)  null comment '记要员',
    content       text         null comment '会议内容',
    msg_type      varchar(50)  null comment '消息提醒方式',
    status        varchar(2)   null comment '状态',
    attach_id     text         null comment '会议相关附件',
    attach_role   varchar(2)   null comment '附件权限',
    device_id     text         null comment '会议设备ID',
    join_cal      varchar(2)   null comment '0:不加入日程1:加入日程',
    tel           varchar(50)  null comment '联系电话',
    create_user   varchar(50)  null,
    create_time   varchar(20)  null,
    org_id        varchar(50)  null
)
    comment '会议记录' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index meeting_b_t_index
    on meeting (begin_time);

create index meeting_e_t_index
    on meeting (end_time);

create index meeting_m_i_index
    on meeting (meeting_id);

create index meeting_r_i_index
    on meeting (room_id);

create table meeting_device
(
    id          bigint auto_increment
        primary key,
    device_code varchar(50)  null comment '设备编号',
    device_id   varchar(50)  null comment '设备记录唯一标识',
    sort_no     int          null comment '排序号',
    device_name varchar(50)  null comment '设备名称',
    brand       varchar(50)  null comment '品牌',
    model       varchar(100) null comment '型号',
    status      varchar(2)   null comment '状态',
    remark      varchar(400) null comment '备注说明',
    manager     varchar(50)  null comment '管理员',
    dept_role   text         null comment '可使用部门',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '会议设备' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index meeting_d_d_i_index
    on meeting_device (device_id);

create table meeting_notes
(
    id          bigint auto_increment
        primary key,
    notes_id    varchar(50)  null,
    meeting_id  varchar(50)  null comment '会议ID',
    notes_title varchar(100) null comment '纪要标题',
    user_role   text         null comment '人员权限',
    dept_role   text         null comment '部门权限',
    level_role  text         null comment '职务权限',
    content     text         null comment '内容',
    attach_id   text         null comment '会议记要文件',
    msg_type    varchar(100) null comment '消息提醒方式',
    attach_role varchar(2)   null comment '附件权限',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '会议纪要' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index meeting_n_m_i_index
    on meeting_notes (meeting_id);

create index meeting_n_n_i_index
    on meeting_notes (notes_id);

create table meeting_room
(
    id          bigint auto_increment
        primary key,
    sort_no     int          null comment '排序号',
    room_id     varchar(50)  null comment '会议室ID',
    name        varchar(50)  null comment '会议室名称',
    remark      varchar(300) null comment '备注说明',
    user_count  int          null comment '可容纳人数',
    dept_role   text         null comment '可用部门',
    address     varchar(50)  null comment '会议室地址',
    manager     varchar(50)  null comment '管理员',
    status      varchar(2)   null comment '状态',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '会议室' collate = utf8mb4_general_ci
                     row_format = DYNAMIC;

create index meeting_r_r_i_index
    on meeting_room (room_id);

create table mobile_sms
(
    id          bigint auto_increment
        primary key,
    sms_id      varchar(50)  null comment '消息记录唯一标识',
    from_id     varchar(50)  null comment '发送人',
    to_id       varchar(50)  null comment '接收人',
    iphone      varchar(15)  null comment '手机号',
    content     varchar(400) null comment '内容',
    send_time   varchar(20)  null comment '发送时间',
    module      varchar(20)  null comment '关联模块',
    status      varchar(2)   null comment '发送状态',
    create_user varchar(50)  null,
    create_time varchar(20)  null,
    org_id      varchar(50)  null
)
    comment '手机短信记录' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index mobile_s_s_i_index
    on mobile_sms (sms_id);

create index mobile_s_s_t_time
    on mobile_sms (send_time);

create table net_disk
(
    id                bigint auto_increment
        primary key,
    net_disk_id       varchar(50)  null comment '网络硬盘Id',
    sort_no           int          null comment '排序号',
    net_disk_name     varchar(50)  null comment '网络硬盘',
    root_path         varchar(200) null comment '目录',
    create_user_role  text         null comment '创建人员权限',
    manage_user_role  text         null comment '管理人员权限',
    access_user_role  text         null comment '访问人员权限',
    down_user_role    text         null comment '下载人员权限',
    create_dept_role  text         null comment '创建部门权限',
    manage_dept_role  text         null comment '管理部门权限',
    access_dept_role  text         null comment '访问部门权限',
    down_dept_role    text         null comment '下载部门权限',
    create_level_role text         null comment '创建职务权限',
    manage_level_role text         null comment '管理职务权限',
    down_level_role   text         null comment '下载职务权限',
    access_level_role text         null comment '访问职务权限',
    space_limit       int          null comment '空间大小（未启用）',
    order_by          varchar(60)  null comment '排序方式',
    asc_or_desc       varchar(60)  null,
    remark            varchar(100) null comment '备注说明',
    status            varchar(2)   null comment '是否启用1:启用0:禁用',
    create_time       varchar(50)  null,
    create_user       varchar(50)  null,
    org_id            varchar(60)  null
)
    comment '网络硬盘' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index net_disk_n_d_i_index
    on net_disk (net_disk_id);

create table news
(
    id            bigint auto_increment
        primary key,
    news_id       varchar(50)  null,
    news_title    varchar(100) null comment '新闻标题',
    subheading    varchar(200) null comment '副标题',
    news_type     varchar(20)  null comment '新闻类型',
    dept_role     text         null comment '部门权限',
    user_role     text         null comment '用户权限',
    level_role    text         null comment '职务权限',
    content       text         null comment '新闻内容',
    attach_role   varchar(2)   null comment '附件权限',
    onclick_count bigint       null comment '查看次数',
    msg_type      varchar(50)  null comment '消息提醒方式',
    del_flag      varchar(1)   null comment '删除标记',
    is_top        varchar(1)   null comment '是否置顶',
    reader        text         null comment '查看人员',
    status        varchar(2)   null comment '0:生效1:终止状态',
    create_time   varchar(20)  null,
    create_user   varchar(50)  null,
    org_id        varchar(50)  null
)
    comment '新闻' collate = utf8mb4_general_ci
                   row_format = DYNAMIC;

create index news_c_t_index
    on news (create_time);

create index news_n_i_index
    on news (news_id);

create table notice
(
    id             bigint auto_increment
        primary key,
    notice_id      varchar(50)  null,
    notice_title   varchar(100) null comment '通知公告标题',
    subheading     varchar(200) null comment '副标题',
    notice_type    varchar(50)  null comment '通知公告类型',
    red_head       varchar(255) null comment '红头版',
    dept_role      text         null comment '部门权限',
    user_role      text         null comment '用户权限',
    level_role     text         null comment '职务权限',
    attach_id      text         null comment '相关附件',
    attach_role    varchar(5)   null comment '附件权限',
    content        text         null comment '通知公告内容',
    onclick_count  int          null comment '查看次数',
    send_time      varchar(20)  null comment '发送时间',
    del_flag       varchar(1)   null comment '删除标记',
    is_top         varchar(1)   null comment '是否置顶',
    reader         text         null comment '查看人员',
    status         varchar(1)   null comment '0:待审批，1通过，2不通过',
    msg_type       varchar(50)  null comment '消息提醒方式',
    approval_staff varchar(50)  null comment '审批人',
    end_time       varchar(20)  null comment '结束时间',
    create_time    varchar(20)  null,
    create_user    varchar(50)  null,
    org_id         varchar(50)  null
)
    comment '通知公告' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index notice_e_t_index
    on notice (end_time);

create index notice_n_i_index
    on notice (notice_id);

create table notice_config
(
    id           bigint auto_increment
        primary key,
    config_id    varchar(50)  null,
    notice_type  varchar(50)  null comment '通知公告分类',
    approver     varchar(200) null comment '审批人',
    not_approver varchar(200) null comment '无需批人员',
    create_user  varchar(50)  null,
    create_time  varchar(20)  null,
    org_id       varchar(50)  null
)
    comment '通知公告配置' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index notice_c_c_i_index
    on notice_config (config_id);

create table notice_template
(
    id            bigint auto_increment
        primary key,
    template_id   varchar(50)  null comment '模版Id',
    sort_no       int          null comment '排序号',
    notice_type   varchar(50)  null comment '关联类型',
    template_name varchar(100) null comment '模版名称',
    status        varchar(2)   null comment '1:启用0:禁用',
    attach_id     varchar(50)  null comment '模版文件',
    remark        varchar(200) null comment '备注说明',
    create_user   varchar(50)  null,
    create_time   varchar(20)  null,
    org_id        varchar(50)  null
)
    comment '通知公告模版' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index notice_t_t_i_index
    on notice_template (template_id);

create table office_supplies
(
    id            bigint auto_increment
        primary key,
    sort_no       int          null,
    supplies_id   varchar(50)  null comment '物资ID',
    sort_id       varchar(50)  null comment '分类Id',
    supplies_name varchar(50)  null comment '物资名称',
    supplies_code varchar(50)  null comment '物资编号',
    quantity      int          null comment '数量',
    brand         varchar(50)  null comment '品牌',
    model         varchar(100) null comment '型号',
    unit          varchar(50)  null comment '计量单位',
    status        varchar(2)   null comment '当前状态',
    remark        varchar(200) null comment '备注说明',
    own_dept      text         null,
    create_time   varchar(20)  null,
    create_user   varchar(50)  null,
    org_id        varchar(50)  null
)
    comment '物资记录' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index office_s_s_i_index
    on office_supplies (supplies_id);

create index office_s_so_i_index
    on office_supplies (sort_id);

create table office_supplies_apply
(
    id                bigint auto_increment
        primary key,
    apply_id          varchar(50)  null comment '申请记录唯一标识',
    title             varchar(100) null comment '申请标题',
    supplies_id       varchar(50)  null comment '物资Id',
    remark            text         null comment '备注说明',
    quantity          int          null comment '数量',
    used_user         varchar(50)  null comment '使用人',
    status            varchar(2)   null comment '0:审批中1:同意2:不同意3:发放完成',
    approval_user     varchar(50)  null comment '审批人',
    approval_time     varchar(20)  null comment '审批时间',
    approval_quantity int          null comment '审批同意数量',
    approval_idea     varchar(200) null comment '审批意见',
    create_time       varchar(20)  null,
    create_user       varchar(50)  null,
    org_id            varchar(50)  null
)
    comment '物资申请' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index office_s_a_a_i_index
    on office_supplies_apply (apply_id);

create index office_s_a_s_i_index
    on office_supplies_apply (supplies_id);

create table office_supplies_grant
(
    id          bigint auto_increment
        primary key,
    grant_id    varchar(50) null comment '发放记录唯一标识',
    apply_id    varchar(50) null comment '关联申请Id',
    supplies_id varchar(50) null comment '发放物质ID',
    get_user    varchar(50) null comment '接收人',
    quantity    int         null comment '数量',
    remark      text        null comment '备注说明',
    create_time varchar(20) null,
    create_user varchar(50) null,
    org_id      varchar(50) null
)
    comment '物质发放记录' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index office_s_g_a_i_index
    on office_supplies_grant (apply_id);

create index office_s_g_g_i_index
    on office_supplies_grant (grant_id);

create index office_s_g_s_i_index
    on office_supplies_grant (supplies_id);

create table office_supplies_sort
(
    id          bigint auto_increment
        primary key,
    sort_id     varchar(50) null,
    sort_no     int         null,
    sort_name   varchar(50) null,
    parent_id   varchar(50) null,
    create_user varchar(50) null,
    create_time varchar(20) null,
    org_id      varchar(50) null
)
    comment '物资分类' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index office_s_s_p_i_index
    on office_supplies_sort (parent_id);

create index office_s_s_s_i_index
    on office_supplies_sort (sort_id);

create table personal_file
(
    id          bigint auto_increment
        primary key,
    file_id     varchar(50)  null,
    sort_no     int          null comment '排序号',
    file_name   varchar(50)  null comment '文件名称',
    folder_id   varchar(50)  null comment '文件夹Id',
    version     varchar(20)  null comment '版本号',
    attach_id   varchar(50)  null comment '关联附件',
    share_role  text         null comment '分享权限',
    edit_role   text         null comment '编辑权限',
    down_role   text         null comment '下载权限',
    remark      varchar(400) null comment '备注说明',
    create_user varchar(20)  null,
    create_time varchar(20)  null,
    org_id      varchar(50)  null
)
    comment '个人文件柜文件' collate = utf8mb4_general_ci
                             row_format = DYNAMIC;

create index per_f_f_i_index
    on personal_file (file_id);

create index per_f_fo_i_index
    on personal_file (folder_id);

create table personal_file_folder
(
    id          bigint auto_increment
        primary key,
    folder_id   varchar(50) null comment '文件夹Id',
    sort_no     int         null comment '排序号',
    folder_name varchar(50) null comment '文件夹名称',
    parent_id   varchar(50) null comment '层级标识',
    edit_role   text        null comment '编辑权限',
    down_role   text        null comment '下载权限',
    share_role  text        null comment '分享权限',
    create_time varchar(20) null,
    create_user varchar(50) null,
    org_id      varchar(50) null
)
    comment '个人文件柜' collate = utf8mb4_general_ci
                         row_format = DYNAMIC;

create index per_f_f_f_f_i_index
    on personal_file_folder (folder_id);

create table photo
(
    id          bigint auto_increment
        primary key,
    photo_id    varchar(50)  null,
    sort_no     int          null comment '排序号',
    photo_title varchar(50)  null comment '相册名称',
    root_path   varchar(200) null comment '相册服务器路径',
    create_user varchar(50)  null comment '创建人',
    create_time varchar(20)  null comment '创建时间',
    user_role   text         null comment '人员访问权限',
    dept_role   text         null comment '部门访问权限',
    level_role  text         null comment '行政级别访问权限',
    manage_user varchar(50)  null comment '机册管理人员',
    remark      varchar(100) null comment '备注说明',
    status      varchar(2)   null comment '是启启用1:启用0:停用',
    org_id      varchar(50)  null
)
    comment '相册' collate = utf8mb4_general_ci
                   row_format = DYNAMIC;

create index photo_p_i_index
    on photo (photo_id);

create table pro_approval
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)  null comment '审批记录ID',
    pro_id      varchar(50)  null comment '关联项目',
    idea_text   varchar(400) null comment '审批意见',
    status      varchar(2)   null comment '审批状态',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '项目审批记录' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index pro_a_r_i_index
    on pro_approval (record_id);

create table pro_budget
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)    null,
    sort_no     int            null,
    title       varchar(200)   null,
    pro_id      varchar(50)    null,
    funds       decimal(10, 2) null,
    attach_id   text           null,
    remark      varchar(400)   null,
    cost_id     varchar(50)    null,
    create_time varchar(50)    null,
    create_user varchar(50)    null,
    org_id      varchar(50)    null
)
    comment '项目预算记录' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index pro_b_r_i_index
    on pro_budget (record_id);

create table pro_dic
(
    id          bigint auto_increment
        primary key,
    dic_id      varchar(50)            null,
    sort_no     int                    null comment '排序号',
    code        varchar(50)            null comment '分类码的值',
    name        varchar(50)            null comment '分类码名称',
    key_value   varchar(50)            null comment '键值',
    status      varchar(2) default '1' null comment '1:启用0:停用',
    parent_id   varchar(50)            null comment '模块标识',
    create_time varchar(20)            null,
    create_user varchar(50)            null,
    org_id      varchar(50)            null
)
    comment '项目字典' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index pro_d_c_i_index
    on pro_dic (dic_id);

create index pro_d_m_index
    on pro_dic (parent_id);

create table pro_exp_account
(
    id          bigint auto_increment
        primary key,
    exp_id      varchar(50)  null comment '科目记录ID',
    sort_no     int          null comment '排序号',
    exp_name    varchar(100) null comment '科目名称',
    parent_id   varchar(50)  null comment '层级',
    remark      varchar(400) null comment '备注说明',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '项目费用科目' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index pro_e_a_e_i_index
    on pro_exp_account (exp_id);

create table pro_file
(
    id          bigint auto_increment
        primary key,
    file_id     varchar(50)  null comment '文件记录Id',
    pro_id      varchar(50)  null comment '关联项目Id',
    sort_no     int          null comment '排序号',
    file_name   varchar(200) null comment '文件名称',
    remark      varchar(400) null comment '备注说明',
    attach_id   text         null comment '文件附件',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '项目文件' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index pro_f_f_i_index
    on pro_file (file_id);

create table pro_problem
(
    id           bigint auto_increment
        primary key,
    record_id    varchar(50)  null,
    title        varchar(200) null comment '问题标题',
    pro_id       varchar(50)  null comment '关联项目Id',
    task_id      varchar(50)  null comment '关联任务ID',
    problem_type varchar(2)   null comment '问题类型',
    remark       varchar(400) null comment '问题说明',
    attach_id    text         null comment '相关附件',
    create_time  varchar(20)  null,
    create_user  varchar(50)  null,
    org_id       varchar(50)  null
)
    comment '项目问题' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index pro_p_r_i_index
    on pro_problem (record_id);

create table pro_problem_reply
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)  null,
    problem_id  varchar(50)  null comment '关联问题ID',
    remark      varchar(400) null comment '问题回复',
    attach_id   text         null comment '相关附件',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '项目问题回复' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index pro_p_r_p_i_index
    on pro_problem_reply (problem_id);

create index pro_p_r_r_i_index
    on pro_problem_reply (record_id);

create table pro_record
(
    id            bigint auto_increment
        primary key,
    pro_id        varchar(50)    null comment '项目记录ID',
    sort_no       int            null comment '排序号',
    pro_code      varchar(50)    null comment '项目编号',
    title         varchar(200)   null comment '项目标题',
    pro_sort      varchar(50)    null comment '项目分类',
    approval_user varchar(50)    null comment '审批人',
    pro_level     varchar(2)     null comment '项目级别',
    begin_time    varchar(20)    null comment '开始时间',
    end_time      varchar(20)    null comment '结束时间',
    manager       varchar(50)    null comment '项目经理',
    budget        decimal(10, 2) null comment '项目预算',
    join_dept     text           null comment '项目参与部门',
    task_users    text           null comment '任务负责人',
    remark        varchar(400)   null comment '备注说明',
    attach_id     text           null comment '相关附件',
    status        varchar(2)     null comment '0：立项中1:驳回2:通过3:已挂起4:已完成',
    create_time   varchar(22)    null,
    create_user   varchar(50)    null,
    org_id        varchar(50)    null
)
    comment '项目记录' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index pro_r_p_i_index
    on pro_record (pro_id);

create table pro_role
(
    id                     bigint auto_increment
        primary key,
    role_id                varchar(50) null,
    create_user_role       text        null comment '创建人员权限',
    create_dept_role       text        null comment '创建部门权限',
    create_level_role      text        null comment '创建职务权限',
    approval_user_role     text        null comment '审批人员',
    not_need_approval_role text        null comment '无需审批人员',
    create_time            varchar(20) null,
    create_user            varchar(50) null,
    org_id                 varchar(50) null
)
    comment '项目配置' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index pro_p_p_i_index
    on pro_role (role_id);

create table pro_sort
(
    id          bigint auto_increment
        primary key,
    sort_id     varchar(50)  null comment '分类Id',
    sort_no     int          null comment '排序号',
    name        varchar(255) null comment '分类名称',
    flow_id     varchar(50)  null comment '关联流程',
    parent_id   varchar(50)  null comment '层级',
    remark      varchar(400) null comment '备注说明',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '项目分类' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index pro_s_s_i_index
    on pro_sort (sort_id);

create table pro_task
(
    id          bigint auto_increment
        primary key,
    task_id     varchar(50)   null,
    pro_id      varchar(50)   null comment '关联项目',
    sort_no     int           null comment '排序号',
    text        varchar(50)   null comment '任务名称',
    start_date  varchar(20)   null comment '开始时间',
    duration    int           null comment '工期',
    progress    decimal(5, 2) null comment '进度',
    open        varchar(10)   null,
    parent      varchar(50)   null comment '层级',
    account_id  varchar(50)   null comment '责任人',
    status      varchar(2)    null comment '0:进行中1:挂起2:完成当前状态',
    create_time varchar(20)   null,
    create_user varchar(50)   null,
    org_id      varchar(50)   null
)
    comment '项目任务' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index pro_t_p_i_index
    on pro_task (pro_id);

create index pro_t_t_i_index
    on pro_task (task_id);

create table pro_task_link
(
    id           bigint auto_increment
        primary key,
    task_link_id varchar(50) null comment '记录唯一标识',
    pro_id       varchar(50) null comment '关联项目ID',
    sort_no      int         null comment '排序号',
    source       varchar(50) null comment '前驱任务',
    target       varchar(50) null comment '后续任务',
    link_type    varchar(2)  null comment '类型',
    create_time  varchar(20) null,
    create_user  varchar(50) null,
    org_id       varchar(50) null
)
    comment '项目任务关系表' collate = utf8mb4_general_ci
                             row_format = DYNAMIC;

create index pro_t_l_p_i_index
    on pro_task_link (pro_id);

create index pro_t_l_t_l_i_index
    on pro_task_link (task_link_id);

create table pro_task_process
(
    id          bigint auto_increment
        primary key,
    process_id  varchar(50)    null comment '处理记录ID',
    task_id     varchar(50)    null comment '关联任务ID',
    title       varchar(200)   null comment '标题',
    finish_time varchar(20)    null comment '完成时间',
    attach_id   text           null comment '相关附件',
    remark      varchar(400)   null comment '处理说明',
    progress    decimal(10, 2) null comment '进度',
    create_time varchar(20)    null,
    create_user varchar(50)    null,
    org_id      varchar(50)    null
)
    comment '项目处理过程' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index pro_t_p_p_i_index
    on pro_task_process (process_id);

create table public_file
(
    id          bigint auto_increment
        primary key,
    file_id     varchar(50)  null comment '文件ID',
    sort_no     int          null comment '文件名称',
    file_name   varchar(50)  null comment '文件名称',
    folder_id   varchar(50)  null comment '文件夹ID',
    version     varchar(20)  null comment '版本',
    attach_id   varchar(50)  null comment '附件',
    remark      varchar(400) null comment '备注说明',
    read_count  int          null comment '查看次数',
    read_user   text         null comment '查看人员',
    is_lock     varchar(2)   null comment '是否锁定文件，默认0不锁定，1锁定',
    create_time varchar(20)  null,
    create_user varchar(20)  null,
    org_id      varchar(50)  null
)
    comment '公共文件夹' collate = utf8mb4_general_ci
                         row_format = DYNAMIC;

create index pub_f_f_i_index
    on public_file (file_id);

create index pub_f_fo_i_index
    on public_file (folder_id);

create table public_file_folder
(
    id                bigint auto_increment
        primary key,
    folder_id         varchar(50) null comment '文件夹ID',
    sort_no           int         null comment '排序号',
    folder_name       varchar(50) null comment '文件夹名称',
    parent_id         varchar(50) null comment '层级',
    access_user_role  text        null comment '访问人员权限',
    down_user_role    text        null comment '下载人员权限',
    manage_user_role  text        null comment '管理人员权限',
    create_user_role  text        null comment '创建人员权限',
    access_dept_role  text        null comment '创建部门权限',
    down_dept_role    text        null comment '下载部门权限',
    manage_dept_role  text        null comment '管理部门权限',
    create_dept_role  text        null comment '创建部门权限',
    access_level_role text        null comment '访问职务权限',
    down_level_role   text        null comment '下载职务权限',
    manage_level_role text        null comment '管理职务权限',
    create_level_role text        null comment '创建职务权限',
    owner             text        null comment '拥有者',
    space_limit       int         null comment '空间大小(未启用)',
    status            varchar(2)  null comment '状态',
    create_time       varchar(20) null,
    create_user       varchar(50) null,
    org_id            varchar(50) null
)
    comment '共公文件柜' collate = utf8mb4_general_ci
                         row_format = DYNAMIC;

create index pub_f_f_f_f_i_index
    on public_file_folder (folder_id);

create table setting_app_client
(
    id               bigint auto_increment
        primary key,
    createddatetime  varchar(32)  null comment '创建时间（格式：2019-01-01 00:00:00）',
    createdtimestamp bigint       null comment '创建时间戳（毫秒）',
    isdeleted        int          null comment '是否逻辑删除：0：否、1：是',
    updateddatetime  varchar(32)  null comment '修改时间（格式：2019-01-01 00:00:00）',
    updatedtimestamp bigint       null comment '修改时间戳（毫秒）',
    build            int          null comment '内部构建版本（累增）',
    name             varchar(100) null comment '客户端名称',
    platform         varchar(50)  null comment '客户端平台',
    type             varchar(10)  null comment '客户端类型',
    version          varchar(50)  null comment '发布版本号（主版本.功能版本.迭代版本）'
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index index_build
    on setting_app_client (build);

create index index_version
    on setting_app_client (version);

create table short_menu
(
    id          bigint auto_increment
        primary key,
    config_id   varchar(50) null comment '配置记录唯一标识',
    sort_no     int         null comment '排序号',
    menu_id_str text        null comment '菜单字符串',
    create_user varchar(50) null,
    create_time varchar(20) null,
    org_id      varchar(50) null
)
    comment '快捷菜单' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index short_c_i_index
    on short_menu (config_id);

create index short_c_u_index
    on short_menu (create_user);

create table sms
(
    id            bigint auto_increment
        primary key,
    sms_id        varchar(50)  null comment '消息的GUID标识',
    sms_title     varchar(100) null,
    sms_from      varchar(20)  null comment '发送者账号',
    sms_to        varchar(50)  null comment '接收者账号',
    sms_send_time varchar(20)  null comment '要求发送的时间',
    sms_content   varchar(500) null comment '发送的内容',
    module        varchar(50)  null comment '消息源模块',
    record_id     varchar(200) null comment '关联的信息的URL',
    attach_id     text         null comment '消息的附件ID',
    sms_status    varchar(2)   null comment '消息的发送状态',
    org_id        varchar(50)  null comment '机构ID'
)
    comment '站内消息' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index sms_s_f_index
    on sms (sms_from);

create index sms_s_i_index
    on sms (sms_id);

create index sms_s_s_t_index
    on sms (sms_send_time);

create index sms_s_t_index
    on sms (sms_to);

create table supervision
(
    id             bigint auto_increment
        primary key,
    sort_no        int          null,
    supervision_id varchar(50)  null,
    lead_id        varchar(50)  null comment '观注领导',
    title          varchar(200) null comment '标题',
    subheading     varchar(100) null comment '副标题',
    event_type     varchar(50)  null comment '类型',
    level_id       varchar(50)  null comment '事件等级',
    begin_time     varchar(20)  null comment '开始时间',
    end_time       varchar(20)  null comment '要求结束时间',
    finish_time    varchar(20)  null comment '完成时间',
    finish_remark  varchar(400) null comment '完成时备注说明',
    handed_user    varchar(50)  null comment '负责人',
    status         varchar(2)   null comment '0进行中，1延期，2结束',
    join_user      text         null comment '参与部门',
    attach_id      text         null comment '相关附件',
    remark         varchar(400) null comment '内容',
    msg_type       varchar(400) null comment '消息提醒方式',
    create_user    varchar(20)  null comment '创建人',
    create_time    varchar(20)  null comment '创建时间',
    org_id         varchar(50)  null
)
    comment '督查督办记录' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index sup_s_i_index
    on supervision (supervision_id);

create table supervision_bpm_list
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50) null,
    flow_id     varchar(50) null comment '流程flowId',
    run_id      varchar(50) null comment '流程runId',
    process_id  varchar(50) null comment '督查事件任务ID',
    create_time varchar(20) null,
    create_user varchar(50) null,
    org_id      varchar(50) null
)
    comment '督查督办任务处理过程关联流程' collate = utf8mb4_general_ci
                                           row_format = DYNAMIC;

create index sup_b_l_f_i_index
    on supervision_bpm_list (flow_id);

create index sup_b_l_r_i_index
    on supervision_bpm_list (record_id);

create index sup_b_l_r_id_index
    on supervision_bpm_list (run_id);

create table supervision_config
(
    id          bigint auto_increment
        primary key,
    config_id   varchar(50)  null comment '配置ID',
    sort_no     int          null comment '排序号',
    type_name   varchar(50)  null comment '类型名称',
    lead_id     varchar(50)  null comment '督查领导',
    flow_id     varchar(50)  null comment '关联流程',
    data_map    text         null comment '字段对应关系',
    remark      varchar(400) null comment '备注说明',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '督查督办设置' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index sup_c_c_i_index
    on supervision_config (config_id);

create table supervision_delay
(
    id          bigint auto_increment
        primary key,
    delay_id    varchar(50)  null,
    process_id  varchar(50)  null comment '任务ID',
    delay_time  varchar(20)  null comment '延期时间',
    content     varchar(500) null comment '延期原因',
    lead_id     varchar(50)  null comment '督查领导',
    attach_id   text         null comment '相关附件',
    pass_status varchar(2)   null comment '0：审批中，1：通过2：不通过',
    idea_text   varchar(400) null comment '审批意见',
    apply_time  varchar(20)  null comment '审批时间',
    remark      varchar(400) null comment '备注说明',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '督查督办延申请' collate = utf8mb4_general_ci
                             row_format = DYNAMIC;

create index sup_d_d_i_index
    on supervision_delay (delay_id);

create index sup_d_p_i_index
    on supervision_delay (process_id);

create table supervision_integral
(
    id              bigint auto_increment
        primary key,
    config_id       varchar(50)  null,
    pass_time       double(8, 2) null comment '超时时长',
    pass_time_point double(8, 2) null comment '扣分',
    delay           double(8, 0) null comment '延期时长',
    delay_point     double(8, 0) null comment '扣分',
    sys_weight      double(8, 2) null comment '系统得分权重',
    user_weight     double(8, 2) null comment '督查领导打分权重',
    total_points    double(8, 2) null comment '总分',
    lead_id         varchar(50)  null comment '打分领导',
    create_time     varchar(20)  null,
    create_user     varchar(50)  null,
    org_id          varchar(50)  null
)
    comment '督查督办积分设置' collate = utf8mb4_general_ci
                               row_format = DYNAMIC;

create index sup_i_c_i_index
    on supervision_integral (config_id);

create table supervision_problem
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)  null,
    process_id  varchar(50)  null comment '关联任务ID',
    parent_id   varchar(50)  null comment '关联问题层级',
    attach_id   text         null comment '相关附件',
    remark      varchar(400) null comment '回复内容',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '督查督办问题' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index sup_p_p_i_index
    on supervision_problem (process_id);

create index sup_p_r_i_index
    on supervision_problem (record_id);

create table supervision_process
(
    id             bigint auto_increment
        primary key,
    process_id     varchar(50)    null,
    supervision_id varchar(50)    null comment '关联督办事件ID',
    title          varchar(200)   null comment '任务标题',
    remark         text           null comment '任务内容',
    attach_id      text           null comment '相关附件',
    score          int            null comment '得分',
    begin_time     varchar(20)    null comment '完成时间',
    holder         varchar(50)    null comment '主办人',
    progress       decimal(10, 2) null comment '完成进度',
    operator       text           null comment '开始时间',
    end_time       varchar(20)    null comment '完成时间',
    status         varchar(2)     null comment '状态',
    finish_time    varchar(20)    null comment '完成时间',
    change_user    varchar(50)    null comment '转办人',
    change_time    varchar(20)    null comment '转办时间',
    change_status  varchar(2)     null comment '0:转办待接收1：同意，2：不同间',
    change_remark  varchar(400)   null,
    create_time    varchar(20)    null,
    create_user    varchar(50)    null,
    org_id         varchar(50)    null
)
    comment '督查督办事件处理过程' collate = utf8mb4_general_ci
                                   row_format = DYNAMIC;

create index sup_p_p_p_i_index
    on supervision_process (process_id);

create index sup_p_s_i_index
    on supervision_process (supervision_id);

create table supervision_result
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)    null,
    process_id  varchar(50)    null comment '关联过程ID',
    progress    decimal(10, 2) null comment '进度',
    finish_time varchar(20)    null comment '完成时间',
    content     varchar(400)   null comment '处理结果',
    attach_id   text           null comment '相关附件',
    create_user varchar(50)    null,
    create_time varchar(20)    null,
    org_id      varchar(50)    null
)
    comment '督查督办任务处理过程' collate = utf8mb4_general_ci
                                   row_format = DYNAMIC;

create index sup_r_r_r_i_index
    on supervision_result (record_id);

create table supervision_score
(
    id             bigint auto_increment
        primary key,
    score_id       varchar(50)                null,
    supervision_id varchar(50)                null comment '关联督查事件ID',
    sys_score      decimal(5, 2) default 0.00 null comment '系统打分',
    user_score     decimal(5, 2)              null comment '领导评分',
    remark         text                       null comment '备注说明',
    create_time    varchar(20)                null,
    create_user    varchar(50)                null,
    org_id         varchar(50)                null
)
    comment '督查督办评分' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index sup_s_s_i_index
    on supervision_score (score_id);

create index sup_s_su_i_index
    on supervision_score (supervision_id);

create table sys_application
(
    id               bigint auto_increment
        primary key,
    application_id   varchar(50)  null,
    application_name varchar(50)  null comment '应用名称',
    sort_no          int          null comment '排序号',
    link_url         varchar(500) null comment '链接地址',
    user_id_param    varchar(50)  null comment '用户名参数名称',
    password_param   varchar(50)  null comment '密码参数名称',
    other_param1     varchar(50)  null comment '其它参数名1',
    other_param2     varchar(50)  null comment '其它参数名2',
    status           varchar(2)   null comment '0:停用1:启用',
    method           varchar(2)   null comment '0:get 1:post',
    remark           text         null comment '备注',
    create_time      varchar(20)  null,
    create_user      varchar(50)  null,
    org_id           varchar(50)  null
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index sys_a_a_i_index
    on sys_application (application_id);

create table sys_application_account
(
    id             bigint auto_increment
        primary key,
    record_id      varchar(50)  null,
    sort_no        int          null comment '排序号',
    application_id varchar(50)  null comment '第三方应用ID',
    account_id     varchar(50)  null comment 'OA系统账号',
    user_id        varchar(50)  null comment '第三方系统用户名',
    password       varchar(50)  null comment '第三方系统密码',
    status         varchar(2)   null comment '0:停用，1启用',
    other_value1   varchar(255) null comment '其它参数值1',
    other_value2   varchar(255) null comment '其它参数值2',
    create_time    varchar(20)  null,
    create_user    varchar(50)  null,
    org_id         varchar(50)  null
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index SYS_A_A_ACCOUNT_ID_INDEX
    on sys_application_account (account_id);

create index SYS_A_A_RECORD_ID
    on sys_application_account (record_id);

create table sys_attach_back_config
(
    id          bigint auto_increment
        primary key,
    sort_no     int                    null comment '排序号',
    record_id   varchar(50)            null,
    name        varchar(50)            null comment '模块名称',
    module      varchar(50)            null comment '模块标识',
    remark      varchar(400)           null comment '备注',
    status      varchar(2) default '0' null comment '当前状态',
    create_time varchar(20)            null,
    create_user varchar(50)            null,
    org_id      varchar(50)            null
)
    comment '云盘备份配置' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create table sys_banner_config
(
    id                 bigint auto_increment
        primary key,
    config_id          varchar(50) null,
    status             varchar(10) null comment '是否启用',
    height             int         null comment '高度',
    initial_index      int         null comment '默认激活索引',
    autoplay           varchar(10) null comment '是否自动切换',
    indicator_position varchar(10) null comment '指示器的位置',
    show_type          varchar(10) null comment '走马灯的类型',
    is_loop            varchar(10) null comment '是否循环显示',
    auto_interval      int         null comment '切换时间间隔',
    item_content       text        null comment 'banner内容',
    create_time        varchar(20) null,
    create_user        varchar(50) null,
    org_id             varchar(50) null
)
    comment '系统Banner设置' collate = utf8mb4_general_ci
                             row_format = DYNAMIC;

create table sys_code_rule
(
    id            bigint auto_increment
        primary key,
    rule_id       varchar(50)  null comment '唯一标识',
    title         varchar(50)  null comment '规则名称',
    sort_no       int          null comment '排序号',
    model         varchar(100) null comment '编码规则',
    num_length    int          null comment '序号编号长度不足有0补位',
    reset_rule    varchar(5)   null comment '重置规则0:不重置1:按年2:按月3:按日',
    remark        varchar(400) null comment '备注',
    start_no      int          null comment '起始号',
    watch_id      varchar(50)  null comment '用来对比是否为当前重置时间',
    current_value int          null comment '当前值',
    create_time   varchar(20)  null,
    create_user   varchar(50)  null,
    org_id        varchar(50)  null
)
    comment '系统编码规则' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create table sys_config
(
    msg_time           int          null comment '系统消息获取间隔 单位毫秒 0为关闭提醒',
    verify_code        varchar(2)   null comment '是否开启登陆时动态验证码验证 0不启用，1启用',
    error_count        int          null comment '允许登录出错次数',
    re_set_time        int          null comment '登录出错多长时间再试（单位:分钟）',
    office_type        varchar(2)   null comment '0:卓正 1:金格需要深度集成 2:本地wps 3:wps在线预览 4:OnlyOffice自建服务',
    ofd_type           varchar(2)   null comment '0用js插件打开1要福昕客户打开 2数科客户端',
    open_on_line_flag  varchar(2)   null comment '0为Poi方式1为openOffice方式2前台方式预览',
    preview_file_size  int          null comment '预览文件大小单位M',
    poi_temp_path      varchar(100) null comment '文档格式文件转换临时目录',
    server_host        varchar(100) null comment '后台服务器地址',
    web_host           varchar(100) null comment 'Web服务器地址',
    wps_app_id         varchar(100) null comment 'WPS在线文档服务设置',
    wps_app_secret     varchar(100) null comment 'WPS在线服务秘钥',
    only_office_host   varchar(50)  null comment 'OnlyOffice服务地址',
    lucene_cache       varchar(100) null comment '全文检索索引目录',
    archives_cache     varchar(100) null comment '档案检索索引目录',
    map_app_key        varchar(100) null comment '百度地图App_Key',
    bpan_app_id        varchar(255) null comment '百度云盘App_id',
    bpan_app_key       varchar(255) null comment '百度云盘App_key',
    bpan_secret_key    varchar(255) null comment '百度云盘Secretkey',
    bpan_sign_key      varchar(255) null comment '百度云盘Signkey',
    bpan_code          varchar(255) null comment '百度云盘Code',
    bpan_refresh_token varchar(255) null comment '百度云盘RefreshToken',
    bpan_access_token  varchar(255) null comment '百度云盘AccessToken',
    bpan_path          varchar(255) null comment '百度云盘目录',
    lang_flag          varchar(2)   null comment '国际化0:禁用1:开启',
    find_pass          varchar(2)   null comment '忘记密码0:禁用1:开启',
    rem_user_pass      varchar(2)   null comment '记住密码0:禁用1:开启',
    grey_status        varchar(2)   null comment '1:启用全网灰色0:关闭全网灰色',
    grey_end_time      varchar(20)  null comment '全网灰色结束时间',
    encryption_type    varchar(2)   null comment '通讯加密方式',
    public_key         text         null comment '公钥',
    private_key        text         null comment '私钥'
)
    comment '系统服务配置' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create table sys_config_init
(
    id                 bigint auto_increment
        primary key,
    sys_config_id      varchar(50)            null comment '配置记录唯一标识',
    pass_word_length   int                    null comment '账号密码长度',
    pass_word_strength int                    null comment '账号密码强度',
    regularly_flag     varchar(2)             null comment '0:停用,1:启用',
    cycle              int                    null comment '修改密码周期',
    yd_login           varchar(2) default '1' null comment '0:不能多开1:可以多开',
    init_pw            varchar(2)             null comment '0:不强制修改1:强制修改',
    email              varchar(50)            null comment 'email账号',
    port               varchar(6)             null comment '端口',
    pop3               varchar(50)            null comment 'pop3服务器地址',
    smtp               varchar(50)            null comment 'Smtp服务器地址',
    pass_word          varchar(50)            null comment 'email密码',
    email_type         varchar(2)             null comment '0：正常 1：SSL方式',
    im_host            varchar(20)            null comment '未启用',
    im_port            varchar(6)             null comment '未启用',
    security_flag      varchar(2)             null comment '是否启用三员管理',
    water_mark         varchar(2)             null comment '是否开启水印',
    water_mark_rule    varchar(50)            null comment '水印规则',
    app_client_flag    varchar(2) default '0' null comment '1:开启客户端下载0:不开启客户端下载',
    org_id             varchar(50)            null
)
    comment '系统初始化配置' collate = utf8mb4_general_ci
                             row_format = DYNAMIC;

create table sys_db_interface
(
    id           bigint auto_increment
        primary key,
    sort_no      int          null comment '排序号',
    face_id      varchar(50)  null comment '唯一标识号',
    source_id    varchar(50)  null comment '关联数据源',
    title        varchar(50)  null comment '接口名称',
    sql_str      text         null comment '执行的SQL',
    show_sql_str text         null comment '数据回显sql',
    status       varchar(2)   null comment '0:禁用1:启用',
    remark       varchar(400) null comment '接口说明',
    create_time  varchar(255) null,
    create_user  varchar(50)  null,
    org_id       varchar(50)  null
)
    comment '数据接口' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create table sys_db_source
(
    id             bigint auto_increment
        primary key,
    sort_no        int          null,
    db_source_id   varchar(50)  null,
    db_source_name varchar(200) null,
    db_source_type varchar(30)  null,
    db_link        varchar(200) null,
    db_user_name   varchar(100) null,
    db_pass_word   varchar(100) null,
    remark         varchar(400) null,
    create_user    varchar(50)  null,
    create_time    varchar(20)  null,
    org_id         varchar(50)  null
)
    comment '接三方数据源' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create table sys_db_table
(
    id         bigint auto_increment
        primary key,
    sort_no    int          null,
    table_name varchar(255) null comment '数据表名',
    module     varchar(255) null comment '模块名称',
    del_flag   varchar(2)   null comment '0:可以清理'
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create table sys_desk_config
(
    id             bigint auto_increment
        primary key,
    desk_config_id varchar(50)  null,
    sort_no        int          null comment '排序号',
    m_key          varchar(50)  null comment '模块标识',
    title          varchar(50)  null comment '模块名称',
    icon           varchar(50)  null comment '图标',
    description    varchar(50)  null comment '描述',
    status         varchar(2)   null comment '是否可用',
    remark         varchar(300) null comment '备注说明',
    create_time    varchar(20)  null,
    create_user    varchar(50)  null,
    org_id         varchar(50)  null
)
    comment '系统桌面组件' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create table sys_dic
(
    id          bigint auto_increment
        primary key,
    dic_id      varchar(50)            null,
    sort_no     int                    null comment '排序号',
    code        varchar(50)            null comment '分类码的值',
    name        varchar(50)            null comment '分类码名称',
    key_value   varchar(50)            null comment '键值',
    status      varchar(2) default '1' null comment '1:启用0:停用',
    parent_id   varchar(50)            null comment '模块标识',
    create_time varchar(20)            null,
    create_user varchar(50)            null,
    org_id      varchar(50)            null
)
    comment '系统字典' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index code_c_c_c_i_index
    on sys_dic (dic_id);

create index code_c_m_index
    on sys_dic (parent_id);

create table sys_event
(
    id         bigint auto_increment
        primary key,
    record_id  varchar(50)  null,
    parent_id  varchar(50)  null comment '层级Id',
    sort_no    int          null comment '排序号',
    event_type varchar(50)  null comment '事件标识',
    event_name varchar(50)  null comment '事件名称',
    remark     varchar(400) null comment '事件备注说明'
)
    comment '系统事件类型' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create table sys_interface
(
    id              bigint auto_increment
        primary key,
    logo            varchar(400) null comment '系统Logo',
    sys_title       varchar(100) null comment '平台名称',
    background_img  text         null comment '背景图片',
    record_number   varchar(200) null comment '备案号',
    idea            varchar(400) null comment '公司理念',
    tec_support     varchar(200) null comment '技术支持',
    app_color       varchar(10)  null comment '登陆界面主题色',
    app_title_color varchar(10)  null comment '登陆界面标题主题色'
)
    comment '平台信息配置' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create table sys_log
(
    id          bigint auto_increment
        primary key,
    log_id      varchar(50)  null,
    account_id  varchar(20)  null,
    event_type  varchar(20)  null,
    create_time varchar(20)  null,
    ip          varchar(50)  null,
    remark      varchar(200) null,
    org_id      varchar(50)  null
)
    comment '系统日志' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index sys_l_l_i_index
    on sys_log (log_id);

create table sys_lucene_config
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)            null,
    sort_no     int                    null comment '排序号',
    name        varchar(50)            null comment '模块名称',
    module      varchar(50)            null comment '模块标识',
    remark      varchar(400)           null comment '备注',
    status      varchar(2) default '0' null comment '当前状态',
    create_time varchar(20)            null,
    create_user varchar(50)            null,
    org_id      varchar(50)            null
)
    comment '全文检索配置' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create table sys_menu
(
    id        bigint auto_increment
        primary key,
    sort_no   int          null comment '排序号',
    name      varchar(255) null comment '菜单名称',
    path      varchar(300) null comment '菜单地址,为空时为父级分类',
    component varchar(50)  null,
    affix     varchar(10)  null,
    active    varchar(2)   null comment '菜单高亮',
    redirect  varchar(150) null comment '重定向',
    parent_id bigint       null comment '菜单层级',
    meta      varchar(300) null comment '菜单META',
    api_list  text         null comment '接口列表',
    org_id    varchar(50)  null
)
    comment '系统菜单' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index s_m_s_m_ie_index
    on sys_menu (parent_id);

create table sys_menu_fun
(
    id            bigint auto_increment
        primary key,
    sys_menu_code varchar(255) null,
    sys_menu_name varchar(255) null,
    org_id        varchar(50)  null
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create table sys_message_type
(
    id          bigint auto_increment
        primary key,
    sort_no     int         null comment '排序号',
    module      varchar(50) not null comment '模块标识',
    name        varchar(50) null comment '模块名称',
    create_time varchar(20) null,
    create_user varchar(50) null,
    org_id      varchar(50) null
)
    comment '系统消息类型' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create table sys_msg_config
(
    id          bigint auto_increment
        primary key,
    config_id   varchar(50) null,
    sort_no     int         null comment '排序号',
    code        varchar(50) null comment '模块标识',
    name        varchar(50) null comment '模块名称',
    web_sms     varchar(2)  null comment '0:禁用1:可选3:必选',
    wx_sms      varchar(2)  null comment '0:禁用1:可选3:必选',
    dd_sms      varchar(2)  null comment '0:禁用1:可选3:必选',
    app_sms     varchar(2)  null comment '0:禁用1:可选3:必选',
    mobile_sms  varchar(2)  null comment '0:禁用1:可选3:必选',
    email_sms   varchar(2)  null comment '0:禁用1:可选3:必选',
    create_time varchar(20) null,
    create_user varchar(50) null,
    org_id      varchar(50) null
)
    comment '系统消息配置' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create table sys_org_config
(
    id          bigint auto_increment
        primary key,
    config_id   varchar(50)  null,
    sort_no     int          null comment '排序号',
    org_admin   varchar(50)  null comment '组织管理员账号',
    remark      varchar(400) null comment '组织说明',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '组织管理员' collate = utf8mb4_general_ci
                         row_format = DYNAMIC;

create table sys_portal
(
    id          bigint auto_increment
        primary key,
    portal_id   varchar(50)  null,
    sort_no     int          null comment '排序号',
    title       varchar(50)  null comment '标题',
    user_role   text         null comment '人员权限',
    dept_role   text         null comment '部门权限',
    level_role  text         null comment '职务权限',
    remark      varchar(400) null comment '备注说明',
    status      varchar(2)   null comment '0:停用，1:启用',
    layout      text         null comment '布局',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '系统门户' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create table sys_portal_item
(
    id          bigint auto_increment
        primary key,
    item_id     varchar(50)  null,
    name        varchar(50)  null comment '组件名称',
    title       varchar(50)  null comment '组件标题',
    sort_no     int          null comment '排序号',
    item_html   text         null comment '组件代码',
    status      varchar(2)   null comment '1:启用0:禁用',
    remark      varchar(400) null comment '备注说明',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '门户组件' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create table sys_security_approval
(
    id            bigint auto_increment
        primary key,
    record_id     varchar(50)  null,
    event_id      varchar(50)  null,
    approval_user varchar(50)  null,
    status        varchar(2)   null,
    remark        varchar(500) null,
    create_user   varchar(50)  null,
    create_time   varchar(20)  null,
    org_id        varchar(50)  null
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index three_e_a_r_i_index
    on sys_security_approval (record_id);

create table sys_security_config
(
    id          bigint auto_increment
        primary key,
    config_id   varchar(50)            null,
    sort_no     int                    null comment '排序号',
    module      varchar(20)            null comment '模块',
    title       varchar(50)            null comment '模块名称',
    insert_role varchar(2) default '1' null comment '创建权限',
    delete_role varchar(2) default '1' null comment '删除权限',
    update_role varchar(2) default '1' null comment '更改权限',
    status      varchar(2) default '1' null comment '状态1:启用0:禁用',
    remark      varchar(100)           null comment '事件说明',
    create_time varchar(20)            null,
    create_user varchar(50)            null,
    org_id      varchar(50)            null
)
    comment '三员配置' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create table sys_security_event
(
    id            bigint auto_increment
        primary key,
    record_id     varchar(50) null comment '事件记录Id',
    module        varchar(50) null comment '模块标识',
    opt_type      varchar(50) null comment '操作类型',
    res_value     text        null comment '原记录',
    target_value  text        null comment '新记录',
    status        varchar(2)  null comment '0:待更新,1:已更新',
    approval_user varchar(50) null comment '审批人',
    approval_time varchar(20) null comment '审批时间',
    remark        varchar(50) null comment '事件备注说明',
    event_seq     int         null comment '事务序号',
    event_id      varchar(50) null comment '事务Id',
    create_time   varchar(20) null,
    create_user   varchar(50) null,
    org_id        varchar(50) null
)
    comment '三员操作事件记录' collate = utf8mb4_general_ci
                               row_format = DYNAMIC;

create index three_e_r_i_index
    on sys_security_event (record_id);

create table sys_security_user
(
    id               bigint auto_increment
        primary key,
    admin_account    varchar(50) null comment '管理员',
    security_officer varchar(50) null comment '安全员',
    safety_auditor   varchar(50) null comment '审计员',
    create_time      varchar(20) null,
    create_user      varchar(50) null,
    org_id           varchar(50) null
)
    comment '三员配置' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create table sys_tasks
(
    id          bigint auto_increment
        primary key,
    task_id     varchar(50)  null,
    sort_no     int          null comment '排序号',
    task_name   varchar(100) null comment '任务名称',
    cron        varchar(50)  null comment '定时规则',
    method      varchar(300) null comment '执行方法名',
    status      varchar(2)   null comment '1：启用，0：停止',
    remark      varchar(200) null comment '任务说明',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '系统定时任务' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index sys_t_i_index
    on sys_tasks (task_id);

create table sys_web_site
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)            null,
    sort_no     int                    null comment '排序号',
    web_title   varchar(50)            null comment '站点名称',
    web_site    varchar(200)           null comment '站点地址',
    account_id  varchar(50)            null comment 'OA用户ID',
    user_role   text                   null comment '人员权限',
    dept_role   text                   null comment '部门权限',
    level_role  text                   null comment '行政权限',
    logo        varchar(200)           null comment '网站logo',
    web_type    varchar(2)             null comment '0:公共1：个人',
    status      varchar(2) default '1' null comment '1:启用0:禁用',
    create_time varchar(20)            null,
    create_user varchar(50)            null,
    org_id      varchar(50)            null
)
    comment '常用网站站点' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index sys_w_s_a_i_index
    on sys_web_site (account_id);

create index sys_w_s_r_i_index
    on sys_web_site (record_id);

create table task
(
    id                     bigint auto_increment
        primary key,
    task_id                varchar(50)  null comment '任务记录唯一标识',
    task_name              varchar(255) null comment '任务名称',
    subheading             varchar(200) null comment '摘要',
    task_type              varchar(10)  null comment '任务类型',
    task_level             varchar(2)   null comment '任务级别0:普通1:重要2:重点',
    dept_role              text         null comment '部门权限',
    user_role              text         null comment '人员权限',
    level_role             text         null comment '行政权限',
    charge_account_id      varchar(50)  null comment '负责人',
    attach_id              text         null comment '相关附件',
    attach_role            varchar(2)   null comment '附件权限',
    begin_time             varchar(20)  null comment '开始时间',
    end_time               varchar(20)  null comment '结束时间',
    msg_type               varchar(50)  null comment '消息提醒方式',
    content                text         null comment '内容',
    progress               int          null comment '当前总体进度',
    status                 varchar(2)   null comment '0,进行中，1已结束',
    duration               varchar(50)  null comment '工期',
    participant_account_id text         null comment '参与者',
    supervisor_account_id  varchar(50)  null comment '监督人',
    create_time            varchar(20)  null,
    create_user            varchar(50)  null,
    org_id                 varchar(50)  null
)
    comment '任务记录' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index task_b_t_index
    on task (begin_time);

create index task_e_t_index
    on task (end_time);

create index task_t_i_index
    on task (task_id);

create table task_gantt_data
(
    id           bigint auto_increment
        primary key,
    task_data_id varchar(50)   null comment '任务记录唯一标识',
    task_id      varchar(50)   null comment '关联任务Id',
    sort_no      int           null comment '排序号',
    text         varchar(50)   null comment '标题',
    start_date   varchar(20)   null comment '开始日期',
    duration     int           null comment '工期',
    progress     decimal(5, 2) null comment '进度',
    open         varchar(10)   null,
    parent       varchar(50)   null,
    account_id   varchar(50)   null comment '责任人',
    create_time  varchar(20)   null,
    create_user  varchar(50)   null,
    org_id       varchar(50)   null
)
    comment '任务明细' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index tasl_g_d_t_d_i_index
    on task_gantt_data (task_data_id);

create table task_gantt_link
(
    id           bigint auto_increment
        primary key,
    task_link_id varchar(50) null,
    task_id      varchar(50) null comment '任务ID',
    sort_no      int         null comment '排序号',
    source       varchar(50) null comment '前驱任务',
    target       varchar(50) null comment '后继任务',
    link_type    varchar(2)  null comment '类型',
    create_time  varchar(20) null,
    create_user  varchar(50) null,
    org_id       varchar(50) null
)
    comment '任务关联关系' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index task_g_l_t_i_index
    on task_gantt_link (task_id);

create index task_g_l_t_l_i_index
    on task_gantt_link (task_link_id);

create table task_process
(
    id            bigint auto_increment
        primary key,
    process_id    varchar(50)   null,
    task_data_id  varchar(50)   null comment '关联任务Id',
    content       varchar(400)  null comment '内容',
    attach_id     text          null comment '相关附件',
    progress      decimal(5, 2) null comment '进度',
    complete_time varchar(20)   null comment '完成时间',
    create_time   varchar(20)   null,
    create_user   varchar(50)   null,
    org_id        varchar(50)   null
)
    comment '任务处理过程' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index task_p_p_i_index
    on task_process (process_id);

create index task_t_d_i_index
    on task_process (task_data_id);

create table temp_unit
(
    id          bigint auto_increment
        primary key,
    temp_org_id varchar(50)  null,
    sort_no     int          null comment '排序号',
    org_name    varchar(40)  null comment '单位名称',
    org_add     varchar(200) null comment '单位地址',
    org_tel     varchar(20)  null comment '单位电话',
    org_fax     varchar(20)  null comment '单位传真',
    org_email   varchar(50)  null comment '单位电子邮件',
    status      varchar(2)   null comment '1停用',
    remark      varchar(200) null,
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '虚拟组织机构' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create table temp_unit_dept
(
    id          bigint auto_increment
        primary key,
    temp_org_id varchar(50)  null comment '虚拟组织ID',
    dept_id     varchar(50)  null comment '部门id',
    sort_no     int          null comment '部门排序号',
    dept_name   varchar(50)  null comment '部门名称',
    alias       varchar(50)  null comment '部门',
    parent_id   varchar(50)  null comment '父级id',
    level_id    varchar(500) null comment '部门层级',
    dept_tel    varchar(20)  null comment '部门电话',
    dept_email  varchar(50)  null comment '部门邮件',
    dept_fax    varchar(20)  null comment '部门传真',
    dept_lead   varchar(50)  null comment '部门领导，领导账号',
    charge_lead varchar(50)  null comment '上级分管领导',
    d_dept_id   varchar(20)  null comment '0：未与钉钉绑定',
    w_dept_id   varchar(20)  null comment '0：未与微信绑定',
    remark      varchar(400) null comment '部门职能',
    status      varchar(2)   null comment '0:正常1:撤销',
    create_time varchar(20)  null comment '创建时间',
    create_user varchar(50)  null,
    org_id      varchar(50)  null comment '组织机构id'
)
    comment '虚拟组织部门' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index unit_d_d_i_index
    on temp_unit_dept (dept_id);

create index unit_d_o_l_i_index
    on temp_unit_dept (parent_id);

create table temp_user
(
    id          bigint auto_increment
        primary key,
    user_id     varchar(50) null,
    sort_no     int         null,
    account_id  varchar(20) null comment '账号',
    dept_id     varchar(50) null comment '部门ID',
    lead_id     varchar(20) null comment '领导ID',
    level_id    varchar(50) null comment '行政级别',
    temp_org_id varchar(50) null comment '虚拟单位名称',
    create_time varchar(20) null,
    create_user varchar(50) null,
    org_id      varchar(50) null
)
    comment '虚拟组织人员' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index temp_u_d_i_index
    on temp_user (dept_id);

create index temp_u_i_a_i_index
    on temp_user (account_id);

create index temp_u_i_u_i_i_index
    on temp_user (user_id);

create table temp_user_level
(
    id          bigint auto_increment
        primary key,
    sort_no     int         null,
    temp_org_id varchar(50) null,
    level_id    varchar(50) null,
    level_name  varchar(50) null,
    parent_id   varchar(50) null,
    remark      varchar(50) null,
    create_time varchar(20) null,
    create_user varchar(50) null,
    org_id      varchar(50) null
)
    comment '虚拟行政级别' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index U_L_L_ID_INDEX
    on temp_user_level (level_id);

create index U_L_L_NO_ID_INDEX
    on temp_user_level (sort_no);

create table unit
(
    id               bigint auto_increment
        primary key,
    org_name         varchar(40)  null comment '单位名称',
    soft_org_name    varchar(150) null comment '平台显示名称',
    org_add          varchar(100) null comment '单位地址',
    org_tel          varchar(20)  null comment '单位电话',
    org_fax          varchar(20)  null comment '单位传真',
    org_post         varchar(10)  null comment '单位邮编',
    org_email        varchar(50)  null comment '单位电子邮件',
    org_logo         varchar(100) null comment '单位LOGO',
    org_legal_person varchar(20)  null comment '单位法人',
    org_bank         varchar(50)  null comment '开户银行',
    org_bank_account varchar(50)  null comment '银行账号',
    org_tax_no       varchar(50)  null comment '单位税号',
    theme_color      varchar(100) null comment '单位主题色',
    create_time      varchar(20)  null,
    create_user      varchar(50)  null,
    org_id           varchar(50)  null
)
    comment '单位信息' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create table unit_dept
(
    id          bigint auto_increment
        primary key,
    dept_id     varchar(50)  null comment '部门id',
    sort_no     int          null comment '部门排序号',
    dept_name   varchar(50)  null comment '部门名称',
    alias       varchar(50)  null comment '部门别名',
    parent_id   varchar(50)  null comment '父级id',
    level_id    varchar(500) null comment '部门层级',
    dept_tel    varchar(20)  null comment '部门电话',
    dept_email  varchar(50)  null comment '部门邮件',
    dept_fax    varchar(20)  null comment '部门传真',
    dept_lead   varchar(50)  null comment '部门领导，领导账号',
    charge_lead varchar(50)  null comment '上级分管领导',
    d_dept_id   varchar(20)  null comment '0：未与钉钉绑定',
    w_dept_id   varchar(20)  null comment '0：未与微信绑定',
    remark      varchar(400) null comment '部门职能',
    status      varchar(2)   null comment '0:正常1:撤销',
    create_time varchar(20)  null comment '创建时间',
    org_id      varchar(50)  null comment '组织机构id',
    signature   varchar(50)  null comment '记录数字签名'
)
    comment '部门' collate = utf8mb4_general_ci
                   row_format = DYNAMIC;

create index unit_d_dept_i_index
    on unit_dept (dept_id);

create index unit_d_p_i_index
    on unit_dept (parent_id);

create table user_friends
(
    id                 bigint auto_increment
        primary key,
    account_gu_id      varchar(50) null,
    account_id         varchar(50) null,
    friends_account_id text        null,
    org_id             varchar(50) null
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index USER_F_A_G_ID_INDEX
    on user_friends (account_gu_id);

create index USER_F_A_ID_INDEX
    on user_friends (account_id);

create table user_group
(
    id          bigint auto_increment
        primary key,
    group_id    varchar(50)  null,
    sort_no     int          null comment '排序号',
    group_title varchar(50)  null comment '分组名称',
    group_users text         null comment '分组成员',
    status      varchar(2)   null comment '1:启用0:停用',
    remark      varchar(400) null comment '备注说明',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '用户分组' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index USER_G_CREATE_USER_INDEX
    on user_group (create_user);

create index USER_G_GROPU_ID_INDEX
    on user_group (group_id);

create table user_info
(
    id                   bigint auto_increment
        primary key,
    sort_no              int                                        null comment '排序号',
    account_id           varchar(50)                                null comment '系统账号',
    by_name              varchar(60)                                null comment '账号别名',
    user_name            varchar(50)                                null comment '用户姓名',
    sex                  varchar(2)   default '1'                   null comment '性别',
    pin_yin              varchar(50)                                null comment '拼音',
    alias                varchar(50)  default ''                    null comment '别名',
    dd_account_id        varchar(50)  default ''                    null comment '钉钉账号',
    wx_account_id        varchar(50)  default ''                    null comment '微信账号',
    pass_word            varchar(200)                               null comment '密码',
    password_type        varchar(6)                                 null comment '密码类型',
    theme                varchar(20)                                null comment '系统主题',
    role_id              text                                       null comment '用户权限',
    manage_dept          text                                       null comment '管理部门',
    dept_id              varchar(50)                                null comment '所在部门',
    other_dept_id        text                                       null comment '兼职部门',
    lead_id              varchar(50)  default ''                    null comment '上级领导',
    user_level           varchar(50)  default ''                    null comment '职务',
    work_id              varchar(50)                                null comment '工号',
    birthday             varchar(50)                                null comment '出生日期',
    phone                varchar(100)                               null comment '手机号',
    address              varchar(200)                               null comment '通讯地址',
    tel                  varchar(30)                                null comment '电话号码',
    email                varchar(100)                               null comment '电子邮件',
    attend               varchar(50)                                null comment '考勤规则',
    status               varchar(3)   default ''                    null comment '账号状态 默认0，离职为1',
    last_visit_time      varchar(20)                                null comment '最后在线时间',
    language             varchar(6)                                 null comment '语言',
    login_num            int          default 0                     null comment '登陆次数',
    last_login_time      varchar(20)                                null comment '最后登录时间',
    update_password_time varchar(20)  default '2022-02-22 22:22:22' null comment '最后修改密码时间',
    im_flag              varchar(2)                                 null comment '客户端允许登陆标记1:可以登陆',
    is_in                varchar(2)   default ''                    null comment '0:单位内人员,1:单位外部人员',
    avatar               varchar(255) default ''                    null comment '账号头像',
    no_ip                varchar(200)                               null comment '禁止登陆IP段',
    op_flag              varchar(2)                                 null comment '0:为普通用户1:为系统管理员2:安全保密员3:安全审计员',
    layout               varchar(50)                                null comment '桌面布局',
    copms_list           text                                       null comment '桌面组件',
    config_layout        varchar(10)                                null comment '用户界面布局',
    layout_tags          varchar(10)                                null comment '标签页设置0:关闭1:开启',
    member_id            varchar(50)                                null comment '关联党员账号ID',
    classified_level     varchar(2)                                 null comment '涉密等级',
    msg_tip              varchar(2)   default '0'                   null comment '消息提示对话框0:关闭,1:开启',
    msg_audio            varchar(2)   default '0'                   null comment '消息提示音0:关闭,1:开启',
    sign                 varchar(200)                               null comment '签名',
    dark                 varchar(10)  default '0'                   null comment '黑夜模式',
    dept_name            varchar(255)                               null,
    user_level_name      varchar(255)                               null,
    city_code            varchar(50)                                null comment '所在城市编码',
    portal_id            varchar(50)                                null comment '门户Id',
    create_time          varchar(20)                                null comment '创建时间',
    create_user          varchar(50)                                null comment '创建人',
    org_id               varchar(50)                                null comment '组织机构ID',
    signature            varchar(50)                                null comment '记录数据签名'
)
    comment '用户账户基本信息' collate = utf8mb4_general_ci
                               row_format = DYNAMIC;

create index user_i_a_i_index
    on user_info (account_id);

create table user_level
(
    id          bigint auto_increment
        primary key,
    sort_no     int          null comment '排序号',
    level_id    varchar(50)  null comment '记录唯一标识',
    level_name  varchar(50)  null comment '行政级别名称',
    parent_id   varchar(50)  null comment '父级Id',
    remark      varchar(400) null comment '备注说明',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null,
    signature   varchar(50)  null comment '记录数字签名'
)
    comment '行政级别表' collate = utf8mb4_general_ci
                         row_format = DYNAMIC;

create table user_opt_role
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)  null comment '记录唯一标识',
    sort_no     int          null comment '排序号',
    module      varchar(50)  null comment '模块标识',
    module_name varchar(50)  null comment '模块名称',
    status      varchar(2)   null comment '状态0:禁用1:启用',
    create_user varchar(50)  null,
    create_time varchar(20)  null,
    remark      varchar(300) null,
    org_id      varchar(50)  null
)
    comment '数据操作权限' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index user_p_o_c_r_i_index
    on user_opt_role (record_id);

create table user_out
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50)  null,
    user_name   varchar(50)  null comment '外出人员',
    dept_name   varchar(50)  null comment '部门名称',
    level_name  varchar(50)  null comment '职务名称',
    out_type    varchar(50)  null comment '外出类型',
    address     varchar(200) null comment '外出地点',
    remark      varchar(400) null comment '备注说明',
    begin_time  varchar(20)  null comment '外出时间开始',
    end_time    varchar(20)  null comment '外出时间结束',
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '人员外出列表' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create table user_role
(
    id          bigint auto_increment
        primary key,
    role_id     varchar(50)            null,
    sort_no     int                    null comment '排序号',
    label       varchar(50)            null comment '角色名称',
    alias       varchar(50)            null comment '角色别名',
    status      varchar(2) default '1' null comment '状态',
    menu_ids    text                   null comment '菜单权限',
    permission  text                   null comment '模版数据操作权限',
    m_menu_ids  text                   null comment '移动端权限',
    desk_module text                   null comment '桌面权限',
    remark      varchar(300)           null comment '备注说明',
    create_time varchar(20)            null,
    create_user varchar(50)            null,
    org_id      varchar(50)            null,
    signature   varchar(50)            null comment '记录数字签名'
)
    comment '权限组表' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index USER_P_U_PRIV_ID_INDEX
    on user_role (role_id);

create table vehicle_apply
(
    id             bigint auto_increment
        primary key,
    apply_id       varchar(50)    null,
    title          varchar(200)   null comment '用车标题',
    car_type       varchar(2)     null comment '车辆类型',
    used_user      varchar(50)    null comment '用车人',
    cause          text           null comment '用车事由',
    source_address varchar(100)   null comment '出发地点',
    destination    varchar(100)   null comment '目的地',
    mileage        decimal(10, 2) null comment '里程',
    card           varchar(2)     null comment '是否需要油卡',
    begin_time     varchar(20)    null comment '开始时间',
    end_time       varchar(20)    null comment '结束时间',
    passenger      int            null comment '随车人员',
    driver         varchar(2)     null comment '是否需要司机',
    opt_user       varchar(50)    null comment '调度人员',
    remark         varchar(400)   null comment '备注',
    status         varchar(2)     null comment '0：审批中，1审批通过，2审批未通过',
    oil_card       varchar(50)    null comment '发送的油卡',
    target_driver  varchar(50)    null comment '批定司机',
    vehicle_id     varchar(50)    null comment '指定车辆',
    return_flag    varchar(2)     null comment '归还标记：0：未归还1：已归还',
    return_time    varchar(20)    null comment '归还时间',
    return_remark  varchar(400)   null comment '归还时备注',
    return_user    varchar(50)    null comment '还车人',
    create_time    varchar(20)    null,
    create_user    varchar(50)    null,
    org_id         varchar(50)    null
)
    comment '用车申请表' collate = utf8mb4_general_ci
                         row_format = DYNAMIC;

create index vehicle_a_a_i_index
    on vehicle_apply (apply_id);

create index vehicle_a_v_i_index
    on vehicle_apply (vehicle_id);

create table vehicle_driver
(
    id           bigint auto_increment
        primary key,
    driver_id    varchar(50)  null,
    sort_no      int          null comment '排序号',
    avatar       varchar(200) null comment '头像',
    account_id   varchar(50)  null comment '关联账号',
    issue_year   varchar(20)  null comment '拿证日期',
    licence_type varchar(2)   null comment '驾驶证类型',
    remark       varchar(200) null comment '备注说明',
    status       varchar(2)   null comment '0:正常1:休假',
    create_time  varchar(20)  null,
    create_user  varchar(50)  null,
    org_id       varchar(50)  null
)
    comment '司机记录' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index vehicle_d_d_i_index
    on vehicle_driver (driver_id);

create table vehicle_info
(
    id             bigint auto_increment
        primary key,
    sort_no        int            null,
    vehicle_id     varchar(50)    null,
    vehicle_number varchar(20)    null comment '车牌号',
    brand          varchar(50)    null comment '品牌',
    model          varchar(50)    null comment '型号',
    displacement   decimal(10, 2) null comment '排量',
    color          varchar(10)    null comment '颜色',
    seats          int            null comment '座位数',
    frame_no       varchar(50)    null comment '车架号',
    certification  varchar(50)    null comment '登记证书号',
    engine_no      varchar(50)    null comment '发动机号',
    nature         varchar(10)    null comment '车辆性质',
    car_type       varchar(10)    null comment '车辆类型',
    manage_dept    varchar(50)    null comment '车辆管理部门',
    manage_phone   varchar(20)    null comment '保管部门电话',
    onwer          varchar(50)    null comment '车辆所有人',
    onwer_phone    varchar(20)    null comment '车辆所有者电话',
    caruser        varchar(50)    null comment '长期使用人',
    caruser_phone  varchar(20)    null comment '长期使用人电话',
    price          decimal(10, 2) null comment '购买价格',
    tax            decimal(10, 2) null comment '购置税价格',
    buy_time       varchar(20)    null,
    mileage        decimal(10, 2) null comment '初始里程',
    yearly_time    varchar(20)    null comment '年检日期',
    insure_time    varchar(20)    null comment '保险到期',
    dept_role      text           null,
    user_role      text           null,
    level_role     text           null,
    remark         varchar(300)   null,
    status         varchar(2)     null comment '0:可用，1:使用中，2:维修中',
    photo          varchar(255)   null,
    attach_id      text           null,
    create_time    varchar(20)    null,
    create_user    varchar(50)    null,
    org_id         varchar(50)    null
)
    comment '车辆信息' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index vehicle_i_v_i_index
    on vehicle_info (vehicle_id);

create table vehicle_oil_card
(
    id          bigint auto_increment
        primary key,
    card_id     varchar(50)  null,
    card_code   varchar(50)  null comment '油卡编号',
    card_no     varchar(50)  null comment '油卡卡号',
    sort_no     int          null comment '排序号',
    pass_word   varchar(50)  null comment '油卡密码',
    oil_type    varchar(50)  null comment '油卡类型',
    oil_comp    varchar(100) null comment '发卡公司',
    status      varchar(2)   null comment '当前状态',
    balance     decimal      null comment '余额',
    card_time   varchar(20)  null comment '办卡时间',
    card_user   varchar(50)  null comment '办卡人',
    remark      varchar(400) null,
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '油卡记录' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index vehicle_o_c_i_index
    on vehicle_oil_card (card_id);

create table vehicle_operator
(
    id          bigint auto_increment
        primary key,
    config_id   varchar(50)  null comment '配置记录ID',
    opt_user    varchar(255) null comment '调度人',
    create_user varchar(50)  null,
    create_time varchar(20)  null,
    org_id      varchar(50)  null
)
    comment '车辆调度配置' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index vehicle_o_co_i_index
    on vehicle_operator (config_id);

create table vehicle_repair_record
(
    id              bigint auto_increment
        primary key,
    record_id       varchar(50)    null,
    title           varchar(200)   null comment '维护标题',
    vehicle_id      varchar(50)    null comment '车牌号',
    repair_time     varchar(20)    null comment '维护日期',
    repair_type     varchar(2)     null comment '维护类型',
    reason          varchar(350)   null comment '原因',
    repair_user     varchar(50)    null comment '维修人',
    repair_pay      decimal(10, 2) null comment '维护费用',
    repair_supplier varchar(100)   null comment '供应商',
    remark          varchar(300)   null comment '备注说明',
    attach_id       text           null comment '相关文件',
    create_time     varchar(20)    null,
    create_user     varchar(50)    null,
    org_id          varchar(50)    null
)
    comment '车辆维护记录' collate = utf8mb4_general_ci
                           row_format = DYNAMIC;

create index vehicle_r_r_r_i_index
    on vehicle_repair_record (record_id);

create index vehicle_r_r_v_i_index
    on vehicle_repair_record (vehicle_id);

create table vote
(
    id           bigint auto_increment
        primary key,
    vote_id      varchar(50)  null,
    title        varchar(100) null comment '投票标题',
    subheading   varchar(100) null comment '摘要',
    send_dept_id varchar(50)  null comment '发布部门',
    user_role    text         null comment '人员范围',
    dept_role    text         null comment '部门范围',
    level_role   text         null comment '职务范围',
    begin_time   varchar(20)  null comment '开始时间',
    end_time     varchar(20)  null comment '结束时间',
    vote_type    varchar(5)   null comment '投票类型',
    is_anonymous varchar(5)   null comment '投票方式',
    status       varchar(5)   null comment '0：未生效，1：生效',
    read_res     varchar(5)   null comment '是否禁止查看结果0：允许，1：禁止',
    msg_type     varchar(200) null comment '消息提醒方式',
    content      text         null comment '备注说明',
    item_json    text         null comment '投票子项',
    attach_id    text         null comment '相关附件',
    create_time  varchar(20)  null,
    create_user  varchar(50)  null,
    org_id       varchar(50)  null
)
    comment '投票' collate = utf8mb4_general_ci
                   row_format = DYNAMIC;

create index vote_v_i_index
    on vote (vote_id);

create table vote_result
(
    id          bigint auto_increment
        primary key,
    record_id   varchar(50) null,
    vote_id     varchar(50) null comment '投票记录ID',
    item_id     varchar(50) null comment '投票子项',
    parent_id   varchar(50) null comment '父级ID',
    create_time varchar(20) null comment '投票时间',
    create_user varchar(50) null comment '投票人',
    org_id      varchar(50) null
)
    comment '投票结果' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index vote_r_c_u_index
    on vote_result (create_user);

create index vote_r_i_i_index
    on vote_result (item_id);

create index vote_r_p_i_index
    on vote_result (parent_id);

create index vote_r_r_i_index
    on vote_result (record_id);

create index vote_r_v_i_index
    on vote_result (vote_id);

create table w_contact_add_apply
(
    id               varchar(40)  not null comment '主键id'
        primary key,
    createddatetime  varchar(32)  null comment '创建时间（格式：2019-01-01 00:00:00）',
    createdtimestamp bigint       null comment '创建时间戳（毫秒）',
    isdeleted        int          null comment '是否逻辑删除：0：否、1：是',
    updateddatetime  varchar(32)  null comment '修改时间（格式：2019-01-01 00:00:00）',
    updatedtimestamp bigint       null comment '修改时间戳（毫秒）',
    answer           varchar(200) null comment '答案(当验证方式为回答问题时)',
    applymessage     varchar(500) null comment '附加消息',
    applyuserid      varchar(40)  null comment '请求用户id',
    categoryid       varchar(40)  null comment '分组id',
    handletimestamp  bigint       null comment '处理时间（毫秒时间戳）',
    handletype       varchar(2)   null comment '处理结果：0:未处理 1:同意 2:拒绝 3:忽略',
    question         varchar(200) null comment '问题(当验证方式为回答问题时)',
    remark           varchar(100) null comment '备注名',
    targetuserid     varchar(40)  null comment '被添加的用户id',
    verifytype       varchar(40)  null comment '当时设定的验证方式'
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index wcaa_applyUserId
    on w_contact_add_apply (applyuserid);

create index wcaa_targetUserId
    on w_contact_add_apply (targetuserid);

create table w_contact_add_verify_answer
(
    id               varchar(40)  not null comment '主键id'
        primary key,
    createddatetime  varchar(32)  null comment '创建时间（格式：2019-01-01 00:00:00）',
    createdtimestamp bigint       null comment '创建时间戳（毫秒）',
    isdeleted        int          null comment '是否逻辑删除：0：否、1：是',
    updateddatetime  varchar(32)  null comment '修改时间（格式：2019-01-01 00:00:00）',
    updatedtimestamp bigint       null comment '修改时间戳（毫秒）',
    answer           varchar(200) null comment '答案',
    applyid          varchar(40)  null comment '请求消息的id(对应ContactAddApply中的id)',
    applyuserid      varchar(40)  null comment '请求用户id',
    question         varchar(200) null comment '问题',
    questionid       varchar(40)  null comment '问题id(对应ContactAddVerifyQuestion中的id)',
    targetuserid     varchar(40)  null comment '被添加的用户id'
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index wcava_alyId
    on w_contact_add_verify_answer (applyid);

create index wcava_alyUserId
    on w_contact_add_verify_answer (applyuserid);

create index wcava_ttUserId
    on w_contact_add_verify_answer (targetuserid);

create table w_contact_add_verify_question
(
    id               varchar(40)  not null comment '主键id'
        primary key,
    createddatetime  varchar(32)  null comment '创建时间（格式：2019-01-01 00:00:00）',
    createdtimestamp bigint       null comment '创建时间戳（毫秒）',
    isdeleted        int          null comment '是否逻辑删除：0：否、1：是',
    updateddatetime  varchar(32)  null comment '修改时间（格式：2019-01-01 00:00:00）',
    updatedtimestamp bigint       null comment '修改时间戳（毫秒）',
    question         varchar(200) null comment '问题',
    userid           varchar(40)  null comment '用户id'
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index wcavq_userId
    on w_contact_add_verify_question (userid);

create table w_contact_category
(
    id               varchar(40)  not null comment '主键id'
        primary key,
    createddatetime  varchar(32)  null comment '创建时间（格式：2019-01-01 00:00:00）',
    createdtimestamp bigint       null comment '创建时间戳（毫秒）',
    isdeleted        int          null comment '是否逻辑删除：0：否、1：是',
    updateddatetime  varchar(32)  null comment '修改时间（格式：2019-01-01 00:00:00）',
    updatedtimestamp bigint       null comment '修改时间戳（毫秒）',
    name             varchar(100) null comment '分组名字',
    sort             int          null comment '排序',
    type             int          null comment '类型：1、系统默认生成的 2、用户自己新增的',
    userid           varchar(40)  null comment '所属用户id'
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index wcc_userId
    on w_contact_category (userid);

create table w_contact_harass_setting
(
    id               varchar(40)  not null comment '主键id'
        primary key,
    createddatetime  varchar(32)  null comment '创建时间（格式：2019-01-01 00:00:00）',
    createdtimestamp bigint       null comment '创建时间戳（毫秒）',
    isdeleted        int          null comment '是否逻辑删除：0：否、1：是',
    updateddatetime  varchar(32)  null comment '修改时间（格式：2019-01-01 00:00:00）',
    updatedtimestamp bigint       null comment '修改时间戳（毫秒）',
    answer           varchar(200) null comment '验证答案',
    question         varchar(200) null comment '验证问题',
    userid           varchar(40)  null comment '用户id',
    verifytype       varchar(2)   null comment '验证方式 1：允许任何人添加 2：需要验证 3：需要回答正确的问题  4：需要回答问题并由我确认 <br>',
    constraint wchs_userId
        unique (userid)
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create table w_contact_relation
(
    id               varchar(40)  not null comment '主键id'
        primary key,
    createddatetime  varchar(32)  null comment '创建时间（格式：2019-01-01 00:00:00）',
    createdtimestamp bigint       null comment '创建时间戳（毫秒）',
    isdeleted        int          null comment '是否逻辑删除：0：否、1：是',
    updateddatetime  varchar(32)  null comment '修改时间（格式：2019-01-01 00:00:00）',
    updatedtimestamp bigint       null comment '修改时间戳（毫秒）',
    categoryid       varchar(40)  null comment '联系人分组id',
    contactuserid    varchar(40)  null comment '联系人用户id',
    isblocked        varchar(2)   null comment '是否加入黑名单：0：否、1：是',
    owneruserid      varchar(40)  null comment '所属用户id',
    remark           varchar(100) null comment '联系人备注名'
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index wcr_categoryId
    on w_contact_relation (categoryid);

create index wcr_contactUserId
    on w_contact_relation (contactuserid);

create index wcr_ownerUserId
    on w_contact_relation (owneruserid);

create table w_group
(
    id               varchar(40)   not null comment '主键id'
        primary key,
    createddatetime  varchar(32)   null comment '创建时间（格式：2019-01-01 00:00:00）',
    createdtimestamp bigint        null comment '创建时间戳（毫秒）',
    isdeleted        int           null comment '是否逻辑删除：0：否、1：是',
    updateddatetime  varchar(32)   null comment '修改时间（格式：2019-01-01 00:00:00）',
    updatedtimestamp bigint        null comment '修改时间戳（毫秒）',
    avatar           varchar(500)  null comment '自定义头像，（当用户选择系统头像时为空）',
    classification   varchar(50)   null comment '分类',
    head             varchar(5)    null comment '系统头像',
    introduce        varchar(1000) null comment '介绍',
    location         varchar(500)  null comment '群位置',
    name             varchar(200)  null comment '群名称',
    groupnumber      bigint        null comment '群号码',
    constraint inwg_number
        unique (groupnumber)
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index inwg_name
    on w_group (name);

create table w_group_category
(
    id               varchar(40)  not null comment '主键id'
        primary key,
    createddatetime  varchar(32)  null comment '创建时间（格式：2019-01-01 00:00:00）',
    createdtimestamp bigint       null comment '创建时间戳（毫秒）',
    isdeleted        int          null comment '是否逻辑删除：0：否、1：是',
    updateddatetime  varchar(32)  null comment '修改时间（格式：2019-01-01 00:00:00）',
    updatedtimestamp bigint       null comment '修改时间戳（毫秒）',
    name             varchar(100) null comment '分组名字',
    sort             int          null comment '排序',
    type             int          null comment '类型：1、系统默认生成的 2、用户自己新增的',
    userid           varchar(40)  null comment '所属用户id'
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index wgc_urId
    on w_group_category (userid);

create table w_group_head
(
    id               varchar(40)  not null comment '主键id'
        primary key,
    createddatetime  varchar(32)  null comment '创建时间（格式：2019-01-01 00:00:00）',
    createdtimestamp bigint       null comment '创建时间戳（毫秒）',
    isdeleted        int          null comment '是否逻辑删除：0：否、1：是',
    updateddatetime  varchar(32)  null comment '修改时间（格式：2019-01-01 00:00:00）',
    updatedtimestamp bigint       null comment '修改时间戳（毫秒）',
    filename         varchar(100) null comment '自定义头像的文件名',
    groupid          varchar(40)  null comment '群id',
    headid           varchar(40)  null comment '选择系统头像时，系统头像的编码',
    type             varchar(2)   null comment '头像类型： 1：系统头像 2：自定义头像',
    url              varchar(500) null comment '用户自定义头像地址'
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index wgh_groupId
    on w_group_head (groupid);

create table w_group_invite_apply
(
    id                     varchar(40)  not null comment '主键id'
        primary key,
    createddatetime        varchar(32)  null comment '创建时间（格式：2019-01-01 00:00:00）',
    createdtimestamp       bigint       null comment '创建时间戳（毫秒）',
    isdeleted              int          null comment '是否逻辑删除：0：否、1：是',
    updateddatetime        varchar(32)  null comment '修改时间（格式：2019-01-01 00:00:00）',
    updatedtimestamp       bigint       null comment '修改时间戳（毫秒）',
    groupid                varchar(40)  null comment '群id',
    inviteehandletype      varchar(2)   null comment '被邀请人处理结果：0:未处理 1:同意 2:拒绝 3:忽略',
    inviteeuserid          varchar(40)  null comment '被邀请人id',
    inviterhandletimestamp bigint       null comment '被邀请人处理时间',
    invitermessage         varchar(500) null comment '发起邀请人附加消息',
    inviteruserid          varchar(40)  null comment '发起邀请人id',
    inviteruserposition    varchar(2)   null comment '发起邀请人的群权限',
    verifyhandletimestamp  bigint       null comment '群主/管理员验证处理时间',
    verifyhandletype       varchar(2)   null comment '群主/管理员处理结果：0:未处理 1:同意 2:拒绝 3:忽略',
    verifymessage          varchar(500) null comment '群主/管理员验证时附加消息',
    verifytype             varchar(2)   null comment '当时设定的验证方式',
    verifyuserid           varchar(40)  null comment '处理邀请的用户id（群主/管理员）',
    verifyuserposition     varchar(2)   null comment '处理邀请的用户权限（群主/管理员）'
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index wgia_grId
    on w_group_invite_apply (groupid);

create index wgia_inUserId
    on w_group_invite_apply (inviteeuserid);

create index wgia_vUserId
    on w_group_invite_apply (verifyuserid);

create table w_group_join_apply
(
    id                 varchar(40)  not null comment '主键id'
        primary key,
    createddatetime    varchar(32)  null comment '创建时间（格式：2019-01-01 00:00:00）',
    createdtimestamp   bigint       null comment '创建时间戳（毫秒）',
    isdeleted          int          null comment '是否逻辑删除：0：否、1：是',
    updateddatetime    varchar(32)  null comment '修改时间（格式：2019-01-01 00:00:00）',
    updatedtimestamp   bigint       null comment '修改时间戳（毫秒）',
    answer             varchar(200) null comment '答案(当验证方式为回答问题时)',
    applymessage       varchar(500) null comment '附加消息',
    applyuserid        varchar(40)  null comment '请求用户id',
    categoryid         varchar(40)  null comment '请求用户设定的群分组id',
    groupid            varchar(40)  null comment '群id',
    handletimestamp    bigint       null comment '处理时间',
    handletype         varchar(2)   null comment '处理结果：0:未处理 1:同意 2:拒绝 3:忽略',
    handleuserid       varchar(40)  null comment '处理验证用户的id（群主/管理员）',
    handleuserposition varchar(2)   null comment '处理验证用户的权限（群主/管理员）',
    question           varchar(200) null comment '问题(当验证方式为回答问题时)',
    remark             varchar(100) null comment '请求用户设定的群备注名',
    verifytype         varchar(2)   null comment '当时设定的验证方式'
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index wgj_ad
    on w_group_join_apply (applyuserid);

create index wgj_gd
    on w_group_join_apply (groupid);

create index wgj_hId
    on w_group_join_apply (handleuserid);

create table w_group_join_setting
(
    id               varchar(40)  not null comment '主键id'
        primary key,
    createddatetime  varchar(32)  null comment '创建时间（格式：2019-01-01 00:00:00）',
    createdtimestamp bigint       null comment '创建时间戳（毫秒）',
    isdeleted        int          null comment '是否逻辑删除：0：否、1：是',
    updateddatetime  varchar(32)  null comment '修改时间（格式：2019-01-01 00:00:00）',
    updatedtimestamp bigint       null comment '修改时间戳（毫秒）',
    answer           varchar(200) null comment '申请加群方式为3.需要回答的答案',
    groupid          varchar(40)  null comment '群id',
    invitetype       varchar(2)   null comment '邀请加群方式 1.不允许邀请 2.管理员邀请加入 3.允许任何人邀请加入 4.需要管理员验证',
    jointype         varchar(2)   null comment '申请加群方式 1.允许任何人加入 2.需要验证消息 3.需要回答正确问题 4.需要回答问题并由管理员审核 5.只允许邀请加入 6.不允许任何人加入',
    question         varchar(200) null comment '申请加群方式为3.需要回答的问题',
    constraint wgjs_groupId
        unique (groupid)
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create table w_group_join_verify_answer
(
    id               varchar(40)  not null comment '主键id'
        primary key,
    createddatetime  varchar(32)  null comment '创建时间（格式：2019-01-01 00:00:00）',
    createdtimestamp bigint       null comment '创建时间戳（毫秒）',
    isdeleted        int          null comment '是否逻辑删除：0：否、1：是',
    updateddatetime  varchar(32)  null comment '修改时间（格式：2019-01-01 00:00:00）',
    updatedtimestamp bigint       null comment '修改时间戳（毫秒）',
    answer           varchar(200) null comment '答案',
    applyid          varchar(40)  null comment '请求消息的id(对应GroupJoinApply中的id)',
    applyuserid      varchar(40)  null comment '申请的用户id',
    groupid          varchar(40)  null comment '群id',
    question         varchar(200) null comment '问题',
    questionid       varchar(40)  null comment '问题id(对应GroupJoinVerifyQuestion中的id)'
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index wgjva_aplyId
    on w_group_join_verify_answer (applyid);

create index wgjva_appUserId
    on w_group_join_verify_answer (applyuserid);

create index wgjva_grpId
    on w_group_join_verify_answer (groupid);

create index wgjva_quesnId
    on w_group_join_verify_answer (questionid);

create table w_group_join_verify_question
(
    id               varchar(40)  not null comment '主键id'
        primary key,
    createddatetime  varchar(32)  null comment '创建时间（格式：2019-01-01 00:00:00）',
    createdtimestamp bigint       null comment '创建时间戳（毫秒）',
    isdeleted        int          null comment '是否逻辑删除：0：否、1：是',
    updateddatetime  varchar(32)  null comment '修改时间（格式：2019-01-01 00:00:00）',
    updatedtimestamp bigint       null comment '修改时间戳（毫秒）',
    groupid          varchar(40)  null comment '群id',
    question         varchar(200) null comment '问题'
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index wgjvq_groupId
    on w_group_join_verify_question (groupid);

create table w_group_member
(
    id               varchar(40)  not null comment '主键id'
        primary key,
    createddatetime  varchar(32)  null comment '创建时间（格式：2019-01-01 00:00:00）',
    createdtimestamp bigint       null comment '创建时间戳（毫秒）',
    isdeleted        int          null comment '是否逻辑删除：0：否、1：是',
    updateddatetime  varchar(32)  null comment '修改时间（格式：2019-01-01 00:00:00）',
    updatedtimestamp bigint       null comment '修改时间戳（毫秒）',
    groupid          varchar(40)  null comment '群id',
    nickname         varchar(100) null comment '备注名(群中显示昵称)',
    position         varchar(2)   null comment '权限  1:群主 2:管理员 3:普通成员',
    userid           varchar(40)  null comment '群成员用户id'
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index wgm_groupId
    on w_group_member (groupid);

create index wgm_userId
    on w_group_member (userid);

create table w_group_number
(
    id              bigint auto_increment
        primary key,
    createddatetime varchar(32) null comment '创建时间（格式：2019-01-01 00:00:00）'
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index wgn_id
    on w_group_number (id);

create table w_group_relation
(
    id               varchar(40)  not null comment '主键id'
        primary key,
    createddatetime  varchar(32)  null comment '创建时间（格式：2019-01-01 00:00:00）',
    createdtimestamp bigint       null comment '创建时间戳（毫秒）',
    isdeleted        int          null comment '是否逻辑删除：0：否、1：是',
    updateddatetime  varchar(32)  null comment '修改时间（格式：2019-01-01 00:00:00）',
    updatedtimestamp bigint       null comment '修改时间戳（毫秒）',
    categoryid       varchar(40)  null comment '群分组id',
    groupid          varchar(40)  null comment '群id',
    remark           varchar(100) null comment '群备注名',
    userid           varchar(40)  null comment '所属用户id'
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index i_categoryId
    on w_group_relation (categoryid);

create index i_groupId
    on w_group_relation (groupid);

create index i_userId
    on w_group_relation (userid);

create table w_multiple_online
(
    id               bigint auto_increment
        primary key,
    createddatetime  varchar(32)  null comment '创建时间（格式：2019-01-01 00:00:00）',
    createdtimestamp bigint       null comment '创建时间戳（毫秒）',
    isdeleted        int          null comment '是否逻辑删除：0：否、1：是',
    updateddatetime  varchar(32)  null comment '修改时间（格式：2019-01-01 00:00:00）',
    updatedtimestamp bigint       null comment '修改时间戳（毫秒）',
    ismultiple       int          null comment '是否可以多设备同时在线：0：否、1：是',
    platform         varchar(100) null comment '客户端平台（操作系统名称）',
    type             varchar(5)   null comment '客户端类型：1:oim-fx(javafx客户端) 2:oim-e(electron客户端) 3:h5 ......'
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create table w_user
(
    id                   varchar(40)   not null comment '主键id'
        primary key,
    createddatetime      varchar(32)   null comment '创建时间（格式：2019-01-01 00:00:00）',
    createdtimestamp     bigint        null comment '创建时间戳（毫秒）',
    isdeleted            int           null comment '是否逻辑删除：0：否、1：是',
    updateddatetime      varchar(32)   null comment '修改时间（格式：2019-01-01 00:00:00）',
    updatedtimestamp     bigint        null comment '修改时间戳（毫秒）',
    account              varchar(40)   null comment '帐号',
    age                  int           null comment '年龄',
    avatar               varchar(500)  null comment '自定义照片，（当用户选择系统头像时为空）',
    birthdate            varchar(32)   null comment '出生日期',
    blood                varchar(5)    null comment '血型',
    canceledtimestamp    bigint        null comment '注销时间',
    constellationcode    varchar(10)   null comment '星座',
    education            varchar(30)   null comment '学历',
    email                varchar(150)  null comment '电子邮箱',
    gender               varchar(2)    null comment '性别 1:男 2：女 3：保密',
    graduationdate       varchar(20)   null comment '毕业时间',
    head                 varchar(4)    null comment '系统头像编号',
    homeaddress          varchar(500)  null comment '家庭地址',
    homezipcode          varchar(100)  null comment '家庭地邮政编码',
    identitycard         varchar(30)   null comment '身份证号码',
    introduce            varchar(1000) null comment '介绍',
    isdisable            int           null comment '是否禁用 0：启用 1：停用',
    locationaddress      varchar(500)  null comment '所在地址',
    locationcitycode     varchar(255)  null,
    locationcountrycode  varchar(255)  null,
    locationprovincecode varchar(255)  null,
    locationzipcode      varchar(100)  null comment '所在地邮政编码',
    maritalstatus        varchar(5)    null comment '婚姻状况: 1:未婚 2:已婚',
    mobile               varchar(30)   null comment '手机号码',
    name                 varchar(200)  null comment '真实姓名',
    nationname           varchar(40)   null comment '民族',
    nativeplace          varchar(200)  null comment '籍贯',
    nickname             varchar(100)  null comment '昵称',
    usernumber           bigint        null comment '用户数字账号',
    password             varchar(250)  null comment '密码',
    politicsstatus       varchar(20)   null comment '政治面貌',
    professional         varchar(100)  null comment '专业',
    qq                   varchar(30)   null comment 'qq号码',
    remark               varchar(500)  null comment '备注',
    school               varchar(100)  null comment '毕业学校',
    signature            varchar(200)  null comment '个性签名',
    simplespell          varchar(200)  null comment '姓名的简拼',
    spell                varchar(1000) null comment '姓名的拼写',
    telephone            varchar(50)   null comment '联系电话（固定电话）',
    usertype             varchar(2)    null comment '用户类型 0:普通用户 1：管理员用户 2:超级管理员',
    workdate             varchar(20)   null comment '参加工作时间',
    constraint wu_account
        unique (account),
    constraint wu_number
        unique (usernumber)
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index wu_email
    on w_user (email);

create index wu_mobile
    on w_user (mobile);

create index wu_name
    on w_user (name);

create index wu_nickname
    on w_user (nickname);

create index wu_simpleSpell
    on w_user (simplespell);

create table w_user_head
(
    id               varchar(40)  not null comment '主键id'
        primary key,
    createddatetime  varchar(32)  null comment '创建时间（格式：2019-01-01 00:00:00）',
    createdtimestamp bigint       null comment '创建时间戳（毫秒）',
    isdeleted        int          null comment '是否逻辑删除：0：否、1：是',
    updateddatetime  varchar(32)  null comment '修改时间（格式：2019-01-01 00:00:00）',
    updatedtimestamp bigint       null comment '修改时间戳（毫秒）',
    filename         varchar(100) null comment '自定义头像的文件名',
    headid           varchar(40)  null comment '选择系统头像时，系统头像的编码',
    type             varchar(2)   null comment '头像类型： 1：系统头像 2：自定义头像',
    url              varchar(500) null comment '用户自定义头像地址',
    userid           varchar(40)  null comment '用户id'
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index in_w_uh_userId
    on w_user_head (userid);

create table w_user_number
(
    id              bigint auto_increment
        primary key,
    createddatetime varchar(32) null comment '创建时间（格式：2019-01-01 00:00:00）'
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create table w_user_security_question
(
    id               varchar(40)  not null comment '主键id'
        primary key,
    createddatetime  varchar(32)  null comment '创建时间（格式：2019-01-01 00:00:00）',
    createdtimestamp bigint       null comment '创建时间戳（毫秒）',
    isdeleted        int          null comment '是否逻辑删除：0：否、1：是',
    updateddatetime  varchar(32)  null comment '修改时间（格式：2019-01-01 00:00:00）',
    updatedtimestamp bigint       null comment '修改时间戳（毫秒）',
    answer           varchar(100) null comment '密保答案',
    question         varchar(100) null comment '密保问题',
    userid           varchar(40)  null comment '用户id'
)
    collate = utf8mb4_general_ci
    row_format = DYNAMIC;

create index wusq_userId
    on w_user_security_question (userid);

create table work_plan
(
    id          bigint auto_increment
        primary key,
    plan_id     varchar(50)  null,
    sort_no     int          null,
    title       varchar(200) null comment '计划标题',
    plan_type   varchar(50)  null comment '计划类型',
    user_role   text         null comment '分享权限',
    dept_role   text         null comment '分享权限',
    level_role  text         null comment '分享权限',
    join_user   text         null comment '参与人',
    hold_user   varchar(50)  null comment '负责人',
    sup_user    varchar(50)  null comment '督查领导',
    begin_time  varchar(20)  null comment '计划开始时间',
    end_time    varchar(20)  null comment '计划结束时间',
    attach_role varchar(2)   null comment '附件权限',
    attach_id   text         null comment '附件',
    status      varchar(2)   null comment '是否结束1结束0进行中2挂起',
    subheading  varchar(200) null comment '摘要',
    content     text         null comment '计划内容',
    msg_type    varchar(255) null,
    create_time varchar(20)  null,
    create_user varchar(50)  null,
    org_id      varchar(50)  null
)
    comment '工作计划' collate = utf8mb4_general_ci
                       row_format = DYNAMIC;

create index work_p_p_i_index
    on work_plan (plan_id);

create table work_plan_process
(
    id          bigint auto_increment
        primary key,
    process_id  varchar(50)  null,
    plan_id     varchar(50)  null comment '计划ID',
    remark      varchar(400) null comment '处理反馈意见',
    attach_id   text         null comment '相关附件',
    create_user varchar(50)  null,
    create_time varchar(20)  null,
    org_id      varchar(50)  null
)
    comment '工作计划处理过程' collate = utf8mb4_general_ci
                               row_format = DYNAMIC;

create index work_p_p_p_i_index
    on work_plan_process (process_id);

create index work_p_p_p_id_index
    on work_plan_process (plan_id);

create table wx_config
(
    id             bigint auto_increment
        primary key,
    config_id      varchar(50)  null,
    wx_corp_id     varchar(255) null comment '组织ID',
    wx_agent_id    varchar(255) null comment 'AGENT_ID',
    wx_app_id      varchar(255) null comment 'APP_ID',
    wx_app_secret  varchar(255) null comment 'APP密钥',
    wx_sync_secret varchar(255) null comment '通讯录密钥',
    create_time    varchar(20)  null,
    create_user    varchar(50)  null,
    org_id         varchar(50)  null
)
    comment '企业微信应用配置' collate = utf8mb4_general_ci
                               row_format = DYNAMIC;

create index wx_c_c_i_index
    on wx_config (config_id);


