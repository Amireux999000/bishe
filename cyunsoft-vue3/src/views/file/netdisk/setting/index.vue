<template>
	<el-header>
		<div class="left-panel">
			<el-button type="primary" icon="el-icon-plus" @click="add"></el-button>
		</div>
	</el-header>
	<el-main>
		<el-row :gutter="15">
			<el-col :xl="6" :lg="6" :md="8" :sm="12" :xs="24" class="net-disk net-disk-item"
			v-for="item in netDiskList" :key="item.netDiskId"
			>
				<el-card shadow="never" :title="item.netDiskName" @contextmenu.prevent="openMenu(item,$event)">
					<h2>#{{item.sortNo}}  {{item.netDiskName}}</h2>
					<ul>
						<li>
							<el-icon style="font-size: 32px"><sc-icon-net-disk/></el-icon>
							<span style="margin-left: 10px">容量：{{ item.spaceLimit }}G   路径：{{ item.rootPath }}</span>
						</li>
						<li>
							<div class="info-title">{{item.remark!=''?item.remark:'暂无'}}</div>
						</li>
					</ul>
					<div class="bottom">
						<div class="state">
							<el-tag v-if="item.status=='1'" size="small" type="success">启用</el-tag>
							<el-tag v-else size="small" type="danger">停用</el-tag>
						</div>
						<div class="handler">
							<el-switch v-model="item.status" :loading="item.$switch_status" @change="changeSwitch($event, item)" active-text="启用" inactive-text="停用" active-value="1" inactive-value="0"></el-switch>
						</div>
					</div>
				</el-card>
			</el-col>
		</el-row>
	</el-main>


	<sc-contextmenu ref="contextmenu" @command="handleCommand">
		<sc-contextmenu-item command="setRole" title="设置权限" icon="el-icon-set-up"></sc-contextmenu-item>
		<sc-contextmenu-item command="editNetDisk" title="编辑云盘" icon="el-icon-edit"></sc-contextmenu-item>
		<sc-contextmenu-item command="deleteNetDisk" title="删除云盘" icon="el-icon-delete"></sc-contextmenu-item>
	</sc-contextmenu>

	<save-dialog v-if="dialog.save" ref="saveDialog" @success="handleSuccess" @closed="dialog.save=false"></save-dialog>
	<permission v-if="dialog.permissionSave" ref="permissionSaveDialog" @success="handlePermissionSuccess" @closed="dialog.permissionSave=false"></permission>
</template>

<script>
import scContextmenu from '@/components/scContextmenu'
import scContextmenuItem from '@/components/scContextmenu/item'
import permission from "./permission"
import saveDialog from "./save";

export default {
	name: 'Net Disk Setting',
	components: {
		saveDialog,
		scContextmenu,
		scContextmenuItem,
		permission,
	},
	data() {
		return {
			dialog: {
				save: false,
				permissionSave:false
			},
			netDisk:{},
			netDiskList:[]
		}
	},
	mounted() {
		this.getNetDiskList();
	},
	methods: {
		async getNetDiskList(){
			var res = await this.$API.file.netDisk.getNetDiskList.get();
			if (res.code == 200) {
				this.netDiskList = res.data;
			}else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		add(){
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open()
			})
		},
		openMenu(item,e) {
			this.netDisk = item;
			this.$refs.contextmenu.openMenu(e)
		},
		async changeSwitch(val, item)
		{
			item.status = item.status == '1' ? '0' : '1'
			item.$switch_status = true;
			delete item.$switch_status;
			item.status = val;
			var res = await this.$API.file.netDisk.update.post({netDiskId: item.netDiskId, status: item.status});
			if (res.code == 200) {
				this.$message.success(res.message)
				this.getNetDiskList();
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		async handleCommand(command) {
			if(command=="setRole")
			{
				this.dialog.permissionSave = true
				this.$nextTick(() => {
					this.$refs.permissionSaveDialog.open().setData(this.netDisk)
				})
			}else if(command=="editNetDisk")
			{
				this.dialog.save = true
				this.$nextTick(() => {
					this.$refs.saveDialog.open('edit').setData(this.netDisk)
				})
			}else if(command=="deleteNetDisk")
			{
				this.$confirm(`确认删除 ${this.netDisk.netDiskName} 云盘吗？`, '提示', {
					type: 'warning',
					confirmButtonText: '删除',
					confirmButtonClass: 'el-button--danger'
				}).then(async () => {
					var res = await this.$API.file.netDisk.delete.post({netDiskId:this.netDisk.netDiskId});
					if (res.code == 200) {
						this.netDiskList.splice(this.netDiskList.findIndex(item => item.netDiskId === this.netDisk.netDiskId), 1)
					}else {
						this.$alert(res.message, "提示", {type: 'error'})
					}
				}).catch(() => {
					//取消
				})
			}
		},
		handleSuccess()
		{
			this.getNetDiskList();
		},
		handlePermissionSuccess()
		{
			this.getNetDiskList();
		}
	}
}
</script>

<style scoped>
.net-disk {
	height: 250px;
}

.net-disk-item h2 {
	font-size: 15px;
	color: #3c4a54;
	padding-bottom: 15px;
}

.net-disk-item li {
	list-style-type: none;
	margin-bottom: 10px;
}

.net-disk-item li h4 {
	font-size: 12px;
	font-weight: normal;
	color: #999;
}

.net-disk-item li p {
	margin-top: 5px;
}

.net-disk-item .bottom {
	border-top: 1px solid #EBEEF5;
	text-align: right;
	padding-top: 10px;
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.net-disk-add {
	display: flex;
	flex-direction: column;
	align-items: center;
	justify-content: center;
	text-align: center;
	cursor: pointer;
	color: #999;
}

.net-disk-add:hover {
	color: #409EFF;
}

.net-disk-add i {
	font-size: 30px;
}

.net-disk-add p {
	font-size: 12px;
	margin-top: 20px;
}

.dark .net-disk-item .bottom {
	border-color: var(--el-border-color-light);
}

.info-title {
	width: 100%;
	overflow: hidden;
	white-space: nowrap;
	text-overflow: ellipsis;
	cursor: pointer;
}
</style>
