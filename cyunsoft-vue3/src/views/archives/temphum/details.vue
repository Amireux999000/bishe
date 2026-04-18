<template>
	<el-drawer title="温湿记录详情" v-model="visible" :size="600" destroy-on-close @closed="$emit('closed')">
		<el-container v-loading="loading">
			<el-main>
				<el-row :gutter="24">
					<el-col :lg="12">
						<el-form-item label="库房编号" prop="roomNumber">{{form.roomNumber}}</el-form-item>
					</el-col>
					<el-col :lg="12">
						<el-form-item label="检查人" prop="checkUser">{{form.checkUserName}}</el-form-item>
					</el-col>
				</el-row>
				<el-row :gutter="24">
					<el-col :lg="12">
						<el-form-item label="库房温度" prop="archivesEnterType">{{form.temperature}}℃</el-form-item>
					</el-col>
					<el-col :lg="12">
						<el-form-item label="库房湿度" prop="archivesSource">{{form.humidity}}%RH</el-form-item>
					</el-col>
				</el-row>
				<el-row :gutter="24">
					<el-col :lg="12">
						<el-form-item label="检查类型" prop="checkTypeName">{{form.checkTypeName}}</el-form-item>
					</el-col>
					<el-col :lg="12">
						<el-form-item label="检查时间" prop="checkTime">{{form.checkTime}}
						</el-form-item>
					</el-col>
				</el-row>
				<el-form-item label="备注说明" prop="remark">{{form.remark}}</el-form-item>
				<el-footer style="text-align: center;">
					<el-button @click="visible=false">关闭</el-button>
				</el-footer>
			</el-main>
		</el-container>
	</el-drawer>
</template>
<script>

export default {
	emits: ['success', 'closed'],
	components: {},
	data() {
		return {
			visible: false,
			isSaveing: false,
			loading:false,
			//所需数据选项
			form: {
				recordId:'',
				roomNumber: '',
				checkUserName: '',
				temperature: 0,
				humidity: 0,
				checkTypeName: '',
				checkTime:'',
				remark: '',
			}
		}
	},
	mounted() {
	},
	methods: {
		open() {
			this.visible = true;
			return this
		},
		setData(data) {
			this.form.recordId = data.recordId
			this.form.roomNumber = data.roomNumber
			this.form.checkUserName = data.checkUserName
			this.form.temperature = data.temperature
			this.form.humidity = data.humidity
			this.form.checkTypeName = data.checkTypeName
			this.form.checkTime = data.checkTime
			this.form.remark = data.remark
		},
	}
}
</script>

<style>
.customWidth {
	width: 60%;
}
</style>
