<template>
	<el-main>
		<el-row :gutter="15">
			<el-col :xl="6" :lg="6" :md="8" :sm="12" :xs="24" v-for="item in list" :key="item.taskId">
				<el-card class="task task-item" shadow="hover">
					<h2>{{ item.name }}</h2>
					<ul>
						<li>
							<h4>群号</h4>
							<p class="info-title" :title="item.number">{{ item.number }}</p>
						</li>
						<li>
							<h4>唯一标识</h4>
							<p>{{ item.id }}</p>
						</li>
						<li>
							<h4>群简介</h4>
							<div class="info-title" :title="item.introduce">{{ item.introduce }}</div>
						</li>
					</ul>
					<div class="bottom">
						<div class="state">
							<el-switch v-model="item.isDeleted" @change="changeSwitch($event, item)" :loading="item.$switch_isDeleted" :active-value="0" :inactive-value="1"></el-switch>
						</div>
						<div class="handler">
							<el-dropdown trigger="click">
								<el-button type="primary" icon="el-icon-more" circle plain></el-button>
								<template #dropdown>
									<el-dropdown-menu>
										<el-dropdown-item @click="edit(item)">编辑</el-dropdown-item>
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
					<p>建群</p>
				</el-card>
			</el-col>
		</el-row>
	</el-main>

	<save-dialog v-if="dialog.save" ref="saveDialog" @success="handleSuccess" @closed="dialog.save=false"></save-dialog>
</template>

<script>
import saveDialog from './save'
export default {
	name: 'task',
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
		this.getAllChatGroupList();
	},
	methods: {
		async getAllChatGroupList() {
			var res = await this.$API.chat.group.getAllChatGroupList.get();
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
		async deleteTask(task) {
			const loading = this.$loading();
			var res = await this.$API.system.sysTasks.delete.post({taskId:task.taskId});
			if (res.code == 200) {
				this.list.splice(this.list.findIndex(item => item.taskId === task.taskId), 1)
				this.$message.success(res.message)
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
			loading.close();
		},
		async changeSwitch(val, item)
		{
			item.isDeleted = item.isDeleted == 1 ? 0 : 1
			item.$switch_isDeleted = true;
			delete item.$switch_isDeleted;
			item.isDeleted  = val;
			let res;
			if(item.isDeleted==0)
			{
				res = await this.$API.chat.group.setOpenChatGroup.post({id: item.id});
			}else
			{
				res = await this.$API.chat.group.setStopChatGroup.post({id: item.id});
			}
			if (res.code == 200) {
				this.getAllChatGroupList();
				this.$message.success(res.message)
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		//本地更新数据
		handleSuccess(data, mode) {
			this.getAllChatGroupList();
		}
	}
}
</script>

<style scoped>
.task {
	height: 250px;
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
}
</style>
