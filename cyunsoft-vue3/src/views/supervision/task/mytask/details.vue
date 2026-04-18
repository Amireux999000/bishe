<template>
	<el-drawer title="任务详情" v-model="visible" :size="800" destroy-on-close @closed="$emit('closed')">
		<el-container v-loading="loading">
			<el-main>
				<el-form>
					<el-form-item label="任务标题" prop="title">{{form.title}}
					</el-form-item>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="主办人" prop="holder">{{form.holderUserName}}
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="经办人" prop="operator">{{form.operatorUserName}}
							</el-form-item>
						</el-col>
					</el-row>
					<el-row :gutter="24">
						<el-col :lg="12">
							<el-form-item label="开始时间" prop="beginTime">{{form.beginTime}}
							</el-form-item>
						</el-col>
						<el-col :lg="12">
							<el-form-item label="结束时间" prop="endTime">{{form.endTime}}
							</el-form-item>
						</el-col>
					</el-row>
					<el-form-item label="任务要求" >
						<div v-html="form.remark"></div>
					</el-form-item>
					<el-form-item label="相关附件" v-if="form.attachId!=''">
						<attach-menu :attachIds="form.attachId" :roleFlag="1" :preview="true" ></attach-menu>
					</el-form-item>
					<el-divider>处理流程列表</el-divider>
					<scTable ref="table" :data="bpmList" row-key="runId" stripe remoteSort remoteFilter  style="height: 50%">
						<el-table-column label="#" type="index" width="50"></el-table-column>
						<el-table-column label="流程标题" prop="flowTitle" width="200" :show-overflow-tooltip="true"></el-table-column>
						<el-table-column label="操作" fixed="right" align="right" width="210">
							<template #default="scope">
								<el-button-group>
									<el-button text type="primary" size="small" @click="readBpmDetails(scope.row, scope.$index)">查看</el-button>
									<el-popconfirm title="确定删除吗？" @confirm="table_del(scope.row, scope.$index)" v-if="scope.row.status=='1'">
										<template #reference>
											<el-button text type="primary" size="small">删除</el-button>
										</template>
									</el-popconfirm>
								</el-button-group>
							</template>
						</el-table-column>
					</scTable>
				</el-form>
				<el-footer style="text-align: center;">
					<el-button @click="visible=false">关闭</el-button>
				</el-footer>
			</el-main>
		</el-container>
	</el-drawer>
</template>

<script>
import AttachMenu from '@/views/module/attachMenu'
export default {
	emits: ['success', 'closed'],
	components: {
		AttachMenu
	},
	data() {
		return {
			loading: false,
			bpmList:[],
			form: {
				supervisionId:'',
				processId:"",
				title: '',
				holder:"",
				operatorUserName:'',
				beginTime:'',
				endTime:'',
				remark: '',
				attachId:'',
			},
			visible: false,
			isSaveing: false,
		}
	},
	mounted() {

	},
	methods: {
		//显示
		open(){
			this.visible = true;
			return this;
		},
		setData(data){
			this.form.supervisionId = data.supervisionId
			this.form.title = data.title
			this.form.processId = data.processId
			this.form.holderUserName = data.holderUserName
			this.form.operatorUserName = data.operatorUserName
			this.form.beginTime = data.beginTime
			this.form.endTime = data.endTime
			this.form.attachId = data.attachId
			this.form.remark = data.remark
			if(data.processId!=''&&data.processId!=undefined)
			{
				this.getSupervisionBpmRecordList(data.processId)
			}
		},
		async getSupervisionBpmRecordList(processId){
			let res = await this.$API.supervision.bpmBySupervisionList.getSupervisionBpmRecordList.get({processId:processId});
			console.log(res);
			if(res.code==200)
			{
				this.bpmList = res.data;
			}
		},
		async table_del(row) {
			var res = await this.$API.supervision.bpmBySupervisionList.deleteSupervisionBpmList.post({recordId: row.recordId});
			if (res.code == 200) {
				this.getSupervisionBpmRecordList(this.form.processId)
				this.$message.success("删除成功")
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		readBpmDetails(row,index)
		{
			this.$nextTick(() => {
				this.$router.replace({
					path: '/doc/handle/read',
					query: {
						runId: row.runId
					}
				})
			})
		},
	}
}
</script>

<style>
</style>
