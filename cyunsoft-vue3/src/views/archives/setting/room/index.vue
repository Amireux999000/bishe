<template>
	<el-main>
		<el-row :gutter="15">
			<el-col :xl="6" :lg="6" :md="8" :sm="12" :xs="24" v-for="item in list" :key="item.taskId">
				<el-card class="task task-item" shadow="hover">
					<h2>{{ item.roomNumber }}</h2>
					<div style="text-align: center">
						<el-image :src="config.API_URL+`/get/file/getImg?img=`+item.pic" fit="fill" style="height: 200px"/>
					</div>
					<ul>
						<li>
							<h4>地址:{{item.address}}</h4>
						</li>
						<li>
							<h4>管理员:{{item.managerUserName}}</h4>
						</li>
						<li>
							<div class="info-title" :title="item.remark">{{ item.remark }}</div>
						</li>
					</ul>
					<div class="bottom">
						<div class="state">
							<el-tag v-if="item.status=='1'" size="small">启用</el-tag>
							<el-tag v-else size="small" type="info">停用</el-tag>
						</div>
						<div class="handler">
							<el-dropdown trigger="click">
								<el-button type="primary" icon="el-icon-more" circle plain></el-button>
								<template #dropdown>
									<el-dropdown-menu>
										<el-dropdown-item @click="edit(item)">编辑</el-dropdown-item>
										<el-dropdown-item @click="del(item)" divided>删除</el-dropdown-item>
									</el-dropdown-menu>
								</template>
							</el-dropdown>
						</div>
					</div>
				</el-card>
			</el-col>
			<el-col :xl="6" :lg="6" :md="8" :sm="12" :xs="24">
				<el-card class="task task-add" shadow="never" @click="add">
					<el-icon>
						<el-icon-plus/>
					</el-icon>
					<p>添加档案库房</p>
				</el-card>
			</el-col>
		</el-row>
	</el-main>

	<save-dialog v-if="dialog.save" ref="saveDialog" @success="handleSuccess" @closed="dialog.save=false"></save-dialog>
</template>

<script>
import saveDialog from './save'
import config from "@/config";
export default {
	name: 'task',
	computed: {
		config() {
			return config
		}
	},
	components: {
		saveDialog
	},
	provide() {
		return {
			list: this.list
		}
	},
	data() {
		return {
			dialog: {
				save: false
			},
			list: []
		}
	},
	mounted() {
		this.getAllArchivesRoomList();
	},
	methods: {
		async getAllArchivesRoomList() {
			var res = await this.$API.archives.archivesRoom.getAllArchivesRoomList.get();
			this.list = res.data;
		},
		add() {
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open()
			})
		},
		edit(task) {
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open('edit').setData(task)
			})
		},
		async deleteArchivesRoom(record) {
			const loading = this.$loading();
			var res = await this.$API.archives.archivesRoom.deleteArchivesRoom.post({roomId:record.roomId});
			if (res.code == 200) {
				this.list.splice(this.list.findIndex(item => item.roomId === record.roomId), 1)
				this.$message.success(res.message)
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
			loading.close();
		},
		async del(record) {
			await this.$confirm(`确认删除 ${record.roomNumber} 档案库房吗？`, '提示', {
				type: 'warning',
				confirmButtonText: '删除',
				confirmButtonClass: 'el-button--danger'
			}).then(() => {
				this.deleteArchivesRoom(record);
			}).catch(() => {
				//取消
			})
		},
		//本地更新数据
		handleSuccess(data, mode) {
			this.getAllArchivesRoomList();
		}
	}
}
</script>

<style scoped>
:deep(.el-image) {
	width: 100%;
}
.task {
	height: 400px;
}

.task-item h2 {
	font-size: 15px;
	color: #3c4a54;
	padding-bottom: 15px;
}

.task-item li {
	list-style-type: none;
	margin-bottom: 10px;
}

.task-item li h4 {
	font-size: 12px;
	font-weight: normal;
	color: #999;
}

.task-item li p {
	margin-top: 5px;
}

.task-item .bottom {
	border-top: 1px solid #EBEEF5;
	text-align: right;
	padding-top: 10px;
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.task-add {
	display: flex;
	flex-direction: column;
	align-items: center;
	justify-content: center;
	text-align: center;
	cursor: pointer;
	color: #999;
}

.task-add:hover {
	color: #409EFF;
}

.task-add i {
	font-size: 30px;
}

.task-add p {
	font-size: 12px;
	margin-top: 20px;
}

.dark .task-item .bottom {
	border-color: var(--el-border-color-light);
}

.info-title {
	width: 100%;
	overflow: hidden;
	white-space: nowrap;
	text-overflow: ellipsis;
	cursor: pointer;
	color: #999;
}
</style>
