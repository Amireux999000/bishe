<template>
	<el-container>
		<el-header style="height: auto;">
			<sc-select-filter :data="filterData" :label-width="80" @on-change="filterChange"></sc-select-filter>
		</el-header>
		<el-header>
			<div class="left-panel">
				<el-button type="primary" icon="el-icon-plus" @click="sendNotice">发布</el-button>
				<el-button type="danger" plain icon="el-icon-delete" :disabled="selection.length==0" @click="batch_del"></el-button>
			</div>
			<div class="right-panel">
				<div class="right-panel-search">
					<el-input v-model="search.keyword" placeholder="标题 / 摘要" clearable></el-input>
					<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
				</div>
			</div>
		</el-header>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="noticeId" @selection-change="selectionChange" stripe remoteSort remoteFilter>
				<el-table-column type="selection" width="50"></el-table-column>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="公告标题" prop="noticeTitle" width="300" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="新闻摘要" prop="subheading" width="400" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="公告类型" prop="noticeTypeName" width="100"></el-table-column>
				<el-table-column label="发布人" prop="createUser" width="100"></el-table-column>
				<el-table-column label="创建时间" prop="createTime" width="150"></el-table-column>
				<el-table-column label="发布时间" prop="sendTime" width="100"></el-table-column>
				<el-table-column label="结束时间" prop="endTime" width="100"></el-table-column>
				<el-table-column label="发布状态" prop="status" width="100">
					<template #default="scope">
						<el-button type="success" size="small" v-if="scope.row.status==='1'">已发布</el-button>
						<el-button type="danger" size="small" v-else>未发布</el-button>
					</template>
				</el-table-column>
				<el-table-column label="点击数" prop="onclickCount" width="100">
					<template #default="scope">
						{{scope.row.onclickCount}}/次
					</template>
				</el-table-column>
				<el-table-column label="操作" fixed="right" align="right" width="260">
					<template #default="scope">
						<el-button-group>
							<el-button text type="primary" size="small" @click="showNoticeStatus(scope.row, scope.$index)">查阅</el-button>
							<el-button text type="primary" size="small" @click="table_show(scope.row, scope.$index)">查看</el-button>
							<el-button text type="primary" size="small" @click="updateNoticeStatus(scope.row, scope.$index,'0')" v-if="scope.row.status=='1'">终止</el-button>
							<el-button text type="primary" size="small" @click="updateNoticeStatus(scope.row, scope.$index,'1')" v-if="scope.row.status=='0'">生效</el-button>
							<el-button text type="primary" size="small" @click="table_edit(scope.row, scope.$index)" v-if="scope.row.status=='0'">编辑</el-button>
							<el-popconfirm title="确定删除吗？" @confirm="table_del(scope.row, scope.$index)" v-if="scope.row.status=='0'">
								<template #reference>
									<el-button text type="primary" size="small">删除</el-button>
								</template>
							</el-popconfirm>
						</el-button-group>
					</template>
				</el-table-column>
			</scTable>
		</el-main>
	</el-container>
	<save-dialog v-if="dialog.save" ref="saveDialog" @success="handleSaveSuccess" @closed="dialog.save=false"></save-dialog>
	<noticeDetails v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></noticeDetails>
</template>

<script>
import scSelectFilter from '@/components/scSelectFilter'
import noticeDetails from './noticeDetails'
import saveDialog from './save'
export default {
	name: 'Notice Manage',
	components: {
		saveDialog,
		scSelectFilter,
		noticeDetails
	},
	data() {
		return {
			dialog: {
				save: false,
				detailsSave:false,
			},
			filterData: [
				{
					title: "日期范围",
					key: "date",
					multiple: false,
					options: [
						{
							label: "全部",
							value: ""
						},
						{
							label: "今日",
							value: "1"
						},
						{
							label: "昨日",
							value: "2"
						},
						{
							label: "一周内",
							value: "3"
						},
						{
							label: "一月内",
							value: "4"
						},
						{
							label: "一月前",
							value: "5"
						}
					]
				},
				{
					title: "通知类型",
					key: "noticeType",
					multiple: false,
					options:[{
						label: "全部",
						value: ""
					}]
				},
				{
					title: "通知状态",
					key: "status",
					multiple: false,
					options: [{
						value: '',
						label: '全部'
					},{
						value: '0',
						label: '未生效'
					},{
						value: '1',
						label: '已生效'
					}],
				}
			],

			apiObj: this.$API.info.notice.getNoticeManageList,
			selection: [],
			search: {
				date:'',
				noticeType:'',
				status:'',
				keyword: null
			}
		}
	},
	mounted() {
		this.getSysDicByCode();
	},
	methods: {
		async getSysDicByCode()
		{
			var res = await this.$API.system.sysDic.getSysDicByCode.get({code:'noticeType'});
			if (res.code == 200) {
				this.filterData[1].options=this.filterData[1].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		filterChange(data){
			this.search.date = data.date;
			this.search.noticeType = data.noticeType;
			this.search.status = data.status;
			this.$refs.table.upData(this.search)
		},
		//添加
		sendNotice() {
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open()
			})
		},
		//编辑
		table_edit(row) {
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open('edit').setData(row)
			})
		},
		async updateNoticeStatus(row,index,status)
		{
			var res = await this.$API.info.notice.setNoticeStatus.post({noticeId:row.noticeId,status:status});
			if (res.code == 200) {
				this.$refs.table.refresh()
				this.$message.success(res.message);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		//查看
		table_show(row) {
			this.dialog.detailsSave = true
			this.$nextTick(() => {
				this.$refs.detailsDialog.open('setting').setData(row)
			})
		},
		//删除
		async table_del(row) {
			var reqData = {noticeId: row.noticeId}
			var res = await this.$API.info.notice.deleteNotice.post(reqData);
			if (res.code == 200) {
				this.$refs.table.refresh()
				this.$message.success("删除成功")
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		//批量删除
		async batch_del() {
			await this.$confirm(`确定删除选中的 ${this.selection.length} 项吗？`, '提示', {
				type: 'warning'
			}).then(async () => {
				var noticeIdArr = [];
				for (var i = 0; i < this.selection.length; i++) {
					noticeIdArr.push(this.selection[i].noticeId);
				}
				const loading = this.$loading();
				var res = await this.$API.info.notice.deleteNoticeByIds.post({ids:noticeIdArr});
				if (res.code == 200) {
					this.$refs.table.refresh()
					this.$message.success(res.message)
				} else {
					this.$alert(res.message, "提示", {type: 'error'})
				}
				loading.close();
			}).catch(() => {

			})
		},
		//表格选择后回调事件
		selectionChange(selection) {
			this.selection = selection;
		},
		//搜索
		async upsearch() {
			this.$refs.table.upData(this.search)
		},
		showNoticeStatus(row,index)
		{
			this.$nextTick(() => {
				window.open('/#/info/notice/noticestatus?noticeId='+row.noticeId+"&ddtab=true", "_blank");
			})
		},
		//本地更新数据
		handleSaveSuccess() {
			this.$refs.table.refresh()
		}
	}
}
</script>

<style>
</style>
