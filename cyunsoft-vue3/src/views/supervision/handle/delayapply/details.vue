<template>
	<el-drawer title="任务延期详情" v-model="visible" :size="800" destroy-on-close @closed="$emit('closed')">
		<el-container v-loading="loading">
			<el-main>
				<el-form>
					<div style="text-align: center;font-size: 18px;font-weight: 600;margin-bottom: 15px;">
						{{title}}
					</div>
					<el-form-item label="延期事由" prop="content">{{form.content}}
					</el-form-item>
					<el-form-item label="延期日期" prop="delayTime">{{form.delayTime}}
					</el-form-item>
					<el-form-item label="备注" prop="remark">{{form.remark}}
					</el-form-item>
					<el-form-item label="相关附件" v-if="form.attachId!=''&&form.attachId!=undefined">
						<attach-menu :attachIds="form.attachId" :roleFlag="1" :preview="true"></attach-menu>
					</el-form-item>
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
			title:"",
			form: {
				processId:"",
				content:"",
				delayTime:"",
				attachId: "",
				remark: ""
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
			console.log(data);
			this.title = data.title
			this.form.processId = data.processId
			this.form.content = data.content
			this.form.remark = data.remark
			this.form.attachId = data.attachId
			this.form.delayTime = data.delayTime
		},
	}
}
</script>

<style>
</style>
