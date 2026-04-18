<template>
	<el-main>
		<el-row :gutter="15">
			<el-col :lg="24">
				<el-card shadow="never" class="aboutTop">
					<div class="aboutTop-info">
						<img src="img/logo.png">
						<h2>{{data.name}}</h2>
						<p>{{data.version}}</p>
					</div>
				</el-card>
				<el-card shadow="never" header="System environment">
					<el-descriptions border :column="3">
						<el-descriptions-item label="操作系统">{{ softRegInfo.OS_NAME }}</el-descriptions-item>
						<el-descriptions-item label="系统版本">{{ softRegInfo.OS_VERSION }}</el-descriptions-item>
						<el-descriptions-item label="应用服务器">{{ softRegInfo.serverInfo }}</el-descriptions-item>
					</el-descriptions>
				</el-card>
				<el-card shadow="never" header="Software environment">
					<el-descriptions border :column="3">
						<el-descriptions-item label="JAVA版本">{{ softRegInfo.JAVA_VERSION }}</el-descriptions-item>
						<el-descriptions-item label="JAVA目录">{{ softRegInfo.JAVA_HOME }}</el-descriptions-item>
						<el-descriptions-item label="软件名称">{{ softRegInfo.SOFT_NAME }}</el-descriptions-item>
						<el-descriptions-item label="软件版本">
							<span v-if="softRegInfo.theme=='0'">企业版</span>
							<span v-else-if="softRegInfo.theme=='1'">政务版</span>
							<span v-else-if="softRegInfo.theme=='2'">教育版</span>
							<span v-else>未知</span>
							{{ softRegInfo.P_VESION }}【{{ softRegInfo.P_VESION_OTHER }}】
						</el-descriptions-item>
						<el-descriptions-item label="软件目录">{{ softRegInfo.APP_PATH }}</el-descriptions-item>
						<el-descriptions-item label="软件版权">{{ softRegInfo.COPY_RIGHT }}</el-descriptions-item>
					</el-descriptions>
				</el-card>
				<el-card shadow="never" header="DataBase environment">
					<el-descriptions border :column="3">
						<el-descriptions-item label="数据库类型">{{ softRegInfo.DB_TYPE }}</el-descriptions-item>
						<el-descriptions-item label="数据库版本">{{ softRegInfo.DB_VERSION }}</el-descriptions-item>
						<el-descriptions-item label="数据库安装路径">{{ softRegInfo.DB_PATH }}</el-descriptions-item>
					</el-descriptions>
				</el-card>
				<el-card shadow="never" header="Register Info">
					<el-descriptions border :column="3">
						<el-descriptions-item label="授权单位">{{ softRegInfo.REG_ORG_NAME }}</el-descriptions-item>
						<el-descriptions-item label="授权日期">{{ softRegInfo.REG_DATE }}</el-descriptions-item>
						<el-descriptions-item label="截止日期">{{ softRegInfo.SERVICE_END_TIME }}</el-descriptions-item>
						<el-descriptions-item label="授权组织数">{{ softRegInfo.ORG_COUNT }}</el-descriptions-item>
						<el-descriptions-item label="授权人员数">{{ softRegInfo.USER_COUNT }}</el-descriptions-item>
						<el-descriptions-item label="注册状态">
							<el-button type="success" round v-if="softRegInfo.IS_REGIST">已注册</el-button>
							<el-button type="danger" round v-if="!softRegInfo.IS_REGIST">未注册</el-button>
						</el-descriptions-item>
					</el-descriptions>
				</el-card>
				<el-card shadow="never" header="dependencies">
					<el-descriptions border :column="3">
						<el-descriptions-item v-for="(value, key) in data.dependencies" :key="key" :label="key">{{value}}</el-descriptions-item>
					</el-descriptions>
				</el-card>
				<el-card shadow="never" header="devDependencies">
					<el-descriptions border :column="3">
						<el-descriptions-item v-for="(value, key) in data.devDependencies" :key="key" :label="key">{{value}}</el-descriptions-item>
					</el-descriptions>
				</el-card>
			</el-col>
		</el-row>
	</el-main>
</template>

<script>
	import packageJson from '../../../package.json'

	export default {
		name: 'about',
		data() {
			return {
				data: packageJson,
				softRegInfo: {}
			}
		},
		mounted() {
			this.getRegInfoApi();
		},
		methods: {
			async getRegInfoApi() {
				let res = await this.$API.system.register.getRegInfo.get();
				if (res.code == 200) {
					this.softRegInfo = res.data;
				}
			},
		}
	}
</script>

<style scoped>
	.aboutTop {border:0;background: linear-gradient(to right, #8E54E9, #4776E6);color: #fff;}
	.aboutTop-info {text-align: center}
	.aboutTop-info img {width: 100px;}
	.aboutTop-info h2 {font-size: 26px;margin-top: 15px;}
	.aboutTop-info p {font-size: 16px;margin-top: 10px;}
</style>
