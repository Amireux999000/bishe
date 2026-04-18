<template>
	<el-card shadow="hover">
		<template v-slot:header>
			文档地图
			<div style="float: right;display: inline-flex;color: #FFFFFF;">
				<sc-icon style="cursor: pointer;width: 18px; margin-right: 10px;" @click="reLoadFileMap" title="刷新"><el-icon-refresh-right/></sc-icon>
				<sc-icon style="cursor: pointer;width: 18px;" @click="getMoreFileMap" title="全部"><el-icon-more-filled/></sc-icon>
			</div>
		</template>
		<div style="height: 210px;text-align: center;">
			<el-table :data="fileList" style="width: 100%" :show-header="false" class="customer-table">
				<el-table-column prop="fileName" :show-overflow-tooltip="true">
					<template #default="scope">
						<div v-if="scope.row.readStatus=='0'" style="position: absolute;"><sc-icon-new/></div>
							{{scope.row.fileName}}
					</template>
				</el-table-column>
				<el-table-column label="关联文件" prop="" width="250" :show-overflow-tooltip="true">
					<template #default="scope">
						<attach-menu :attachIds="scope.row.attachId" :roleFlag="scope.row.attachRole" :preview="true" :uid="scope.row.recordId" @success="setFileMapReadStatus"></attach-menu>
					</template>
				</el-table-column>
				<el-table-column prop="version" width="100" align="center"></el-table-column>
				<el-table-column prop="createTime" width="180" align="center"></el-table-column>
			</el-table>
		</div>
	</el-card>
</template>

<script>
import AttachMenu from '@/views/module/attachMenu'
export default {
	components: {
		AttachMenu,
	},
	data() {
		return {
			fileList:[],
			timer:null
		}
	},
	created() {
		clearInterval(this.timer)
		this.timer = null
	},
	beforeUnmount() {
		clearInterval(this.timer);
		this.timer = null
	},
	mounted() {
		this.getMyFileMapForDesk();
		this.setTimer();
	},
	methods: {
		reLoadFileMap(){
			this.getMyFileMapForDesk();
		},
		getMoreFileMap(){
			this.$nextTick(() => {
				this.$router.replace({
					path: '/file/filemap/myfile',
				})
			})
		},
		async setFileMapReadStatus(data) {
			let res = await this.$API.file.fileMap.setFileMapReadStatus.post({recordId: data});
			if (res.code == 200) {
				this.getMyFileMapForDesk();
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		async getMyFileMapForDesk(){
			var res = await this.$API.file.fileMap.getMyFileMapForDesk.get();
			if (res.code == 200) {
				this.fileList = res.data
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		setTimer() {
			if(this.timer == null) {
				this.timer = setInterval( () => {
					this.getMyFileMapForDesk();
				}, this.$TOOL.data.get("MSG_TIME"))
			}
		}
	}
}
</script>
<style scoped>
:deep(.el-card__header){
	background: rgba(64, 158, 255, 0.6);
	color: white;
	padding: 10px 20px 10px 20px;
}
:deep(.el-table tr){
	cursor: pointer;
}
.customer-table th {
	border: none;
}

.customer-table td, .customer-table th.is-leaf {
	border: none;
}

.el-table--border, .el-table--group {
	border: none;
}

.customer-table thead tr th.is-leaf {
	border: 1px solid #EBEEF5;
	border-right: none;
}

.customer-table thead tr th:nth-last-of-type(2) {
	border-right: 1px solid #EBEEF5;
}

.el-table--border::after, .el-table--group::after {
	width: 0;
}

.customer-table::before {
	width: 0;
}

.customer-table .el-table__fixed-right::before, .el-table__fixed::before {
	width: 0;
}

.el-table--border th.gutter:last-of-type {
	border: 1px solid #EBEEF5;
	border-left: none;
}
</style>
