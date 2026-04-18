<template>
	<el-header>
			<div class="right-panel-search" style="float: right;display: unset">
				<el-button type="primary" @click="discussNotice">公告</el-button>
			</div>
	</el-header>
	<el-main>
		<el-row :gutter="15">
			<el-col :xl="6" :lg="6" :md="8" :sm="12" :xs="24" v-for="item in list" :key="item.recordId">
				<el-card class="discuss discuss-item" shadow="hover">
					<h2>{{ item.title }}</h2>
					<ul>
						<li>
							<p class="info-title"><span>版主:{{ item.userName }}</span><span style="float:right;"><el-tag size="small">{{ item.discussTypeName }}</el-tag></span></p>
						</li>
						<li>
							<h4>版块说明</h4>
							<div class="info-title" style="height: 30px;" :title="item.remark">{{ item.remark }}</div>
						</li>
					</ul>
					<div class="bottom">
						<div class="state">
							<el-switch v-model="item.status" @change="changeSwitch($event, item)" :loading="item.$switch_status" active-value="1" inactive-value="0"></el-switch>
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
				<el-card class="discuss discuss-add" shadow="never" @click="add">
					<el-icon>
						<el-icon-plus/>
					</el-icon>
					<p>添加版块</p>
				</el-card>
			</el-col>
		</el-row>
	</el-main>

	<save-dialog v-if="dialog.save" ref="saveDialog" @success="handleSuccess" @closed="dialog.save=false"></save-dialog>
	<notice-list v-if="dialog.noticeSave" ref="noticeListDialog" @closed="dialog.noticeSave=false"></notice-list>
</template>

<script>
import saveDialog from './save'
import noticeList from './noticeList'
export default {
	name: 'Discuss Setting',
	components: {
		saveDialog,
		noticeList
	},
	data() {
		return {
			dialog: {
				save: false,
				noticeSave:false
			},
			list: []
		}
	},
	mounted() {
		this.getDiscussList();
	},
	methods: {
		discussNotice() {
			this.dialog.noticeSave = true
			this.$nextTick(() => {
				this.$refs.noticeListDialog.open()
			})
		},
		async getDiscussList() {
			var res = await this.$API.info.discuss.getDiscussList.get();
			this.list = res.data;
		},
		async changeSwitch(val, item) {
			item.status = item.status == '1' ? '0' : '1'
			item.$switch_status = true;
			delete item.$switch_status;
			item.status = val;
			var res = await this.$API.info.discuss.updateDiscuss.post({recordId: item.recordId, status: item.status});
			if (res.code == 200) {
				this.getDiscussList()
				this.$message.success(res.message)
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		add() {
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open()
			})
		},
		edit(discuss) {
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open('edit').setData(discuss)
			})
		},
		async deleteDiscuss(discuss) {
			const loading = this.$loading();
			var res = await this.$API.info.discuss.deleteDiscuss.post({recordId: discuss.recordId});
			if (res.code == 200) {
				this.list.splice(this.list.findIndex(item => item.recordId === discuss.recordId), 1)
				this.$message.success(res.message)
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
			loading.close();
		},
		async del(discuss) {
			await this.$confirm(`确认删除 ${discuss.title} 版块吗？`, '提示', {
				type: 'warning',
				confirmButtonText: '删除',
				confirmButtonClass: 'el-button--danger'
			}).then(() => {
				this.deleteDiscuss(discuss);
			}).catch(() => {
				//取消
			})
		},
		//本地更新数据
		handleSuccess() {
			this.getDiscussList();
		}
	}
}
</script>

<style scoped>
.discuss {
	height: 210px;
}

.discuss-item h2 {
	font-size: 15px;
	color: #3c4a54;
	padding-bottom: 15px;
}

.discuss-item li {
	list-style-type: none;
	margin-bottom: 10px;
}

.discuss-item li h4 {
	font-size: 12px;
	font-weight: normal;
	color: #999;
}

.discuss-item li p {
	margin-top: 5px;
}

.discuss-item .bottom {
	border-top: 1px solid #EBEEF5;
	text-align: right;
	padding-top: 10px;
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.discuss-add {
	display: flex;
	flex-direction: column;
	align-items: center;
	justify-content: center;
	text-align: center;
	cursor: pointer;
	color: #999;
}

.discuss-add:hover {
	color: #409EFF;
}

.discuss-add i {
	font-size: 30px;
}

.discuss-add p {
	font-size: 12px;
	margin-top: 20px;
}

.dark .discuss-item .bottom {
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
