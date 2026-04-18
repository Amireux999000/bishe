<template>
	<el-container>
		<el-header style="height: auto;">
			<sc-select-filter :data="filterData" :label-width="80" @on-change="filterChange"></sc-select-filter>
		</el-header>
		<el-header>
			<div class="left-panel">
			</div>
			<div class="right-panel">
				<div class="right-panel-search">
					<el-input v-model="search.keyword" placeholder="标题 / 摘要"></el-input>
					<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
				</div>
			</div>
		</el-header>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="recordId" stripe remoteSort remoteFilter>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="档案标题" prop="title" width="200" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="档案分类" prop="sortName" width="150"></el-table-column>
				<el-table-column label="是否实物" prop="isKind" width="100">
					<template #default="scope">
						<el-tag type="warning" effect="dark" v-if="scope.row.isKind=='0'">电子</el-tag>
						<el-tag type="success" effect="dark" v-if="scope.row.isKind=='1'">实物</el-tag>
						<el-tag type="info" effect="dark" v-if="scope.row.isKind=='2'">并存</el-tag>
					</template>
				</el-table-column>
				<el-table-column label="当前状态" prop="status" width="100">
					<template #default="scope">
						<el-tag type="warning" effect="dark" v-if="scope.row.status=='0'">未归档</el-tag>
						<el-tag type="success" effect="dark" v-if="scope.row.status=='1'">已归档</el-tag>
					</template>
				</el-table-column>
				<el-table-column label="文件数量" prop="fileQuantity" width="100">
					<template #default="scope">
						{{scope.row.fileQuantity}}/份
					</template>
				</el-table-column>
				<el-table-column label="页数" prop="pages" width="100">
					<template #default="scope">
						{{scope.row.pages}}/页
					</template>
				</el-table-column>
				<el-table-column label="文件格式" prop="extName" width="150"></el-table-column>
				<el-table-column label="查询权限" prop="queryFlag" width="100">
					<template #default="scope">
						<el-tag type="warning" effect="dark" v-if="scope.row.queryFlag=='0'">不可查询</el-tag>
						<el-tag type="success" effect="dark" v-if="scope.row.queryFlag=='1'">可以查询</el-tag>
					</template>
				</el-table-column>
				<el-table-column label="借询权限" prop="borrowingFlag" width="100">
					<template #default="scope">
						<el-tag type="warning" effect="dark" v-if="scope.row.borrowingFlag=='0'">不可借阅</el-tag>
						<el-tag type="success" effect="dark" v-if="scope.row.borrowingFlag=='1'">可以借阅</el-tag>
					</template>
				</el-table-column>
				<el-table-column label="鉴定人员" prop="identifyUserName" width="100"></el-table-column>
				<el-table-column label="鉴定时间" prop="identifyTime" width="100"></el-table-column>
				<el-table-column label="档案摘要" prop="subject" width="200" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="备注说明" prop="remark" width="100" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="操作" fixed="right" align="right" width="210">
					<template #default="scope">
						<el-button-group>
							<el-button text type="primary" size="small" @click="table_show(scope.row, scope.$index)">查看</el-button>
							<el-button text type="primary" size="small" @click="table_edit(scope.row, scope.$index)" v-if="scope.row.status=='0'">归档</el-button>
							<el-popconfirm title="确定删除吗？" @confirm="table_del(scope.row, scope.$index)">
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
	<recordDetails v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></recordDetails>
</template>

<script>
import scSelectFilter from '@/components/scSelectFilter'
import recordDetails from './details'
import saveDialog from './save'
export default {
	name: 'Archives Entry',
	components: {
		saveDialog,
		scSelectFilter,
		recordDetails
	},
	data() {
		return {
			dialog: {
				save: false,
				detailsSave:false
			},
			filterData: [
				{
					title: "归档日期",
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
					title: "涉密等级",
					key: "classifiedLevel",
					multiple: false,
					options:[{
						label: "全部",
						value: ""
					}]
				},
				{
					title: "采集类型",
					key: "isKind",
					multiple: false,
					options:[{
						label: "全部",
						value: ""
					},{
						label: "电子",
						value: "0"
					},{
						label: "实物",
						value: "1"
					},{
						label: "并存",
						value: "2"
					}]
				},
				{
					title: "档案状态",
					key: "status",
					multiple: false,
					options: [{
						value: '',
						label: '全部'
					},{
						value: '0',
						label: '未归档'
					},{
						value: '1',
						label: '已归档'
					}],
				}
			],
			apiObj: this.$API.archives.archivesRecord.getArchivesRecordListForFile,
			search: {
				date:'',
				classifiedLevel:'',
				isKind:'',
				status:'',
				keyword: null
			}
		}
	},
	mounted() {
		this.getArchivesSmLevelByCode();
	},
	methods: {
		async getArchivesSmLevelByCode()
		{
			var res = await this.$API.archives.archivesDic.getArchivesDicByCode.get({code:'archivesSmLevel'});
			if (res.code == 200) {
				this.filterData[1].options=this.filterData[1].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		//编辑
		table_edit(row) {
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open('edit').setData(row)
			})
		},
		//查看
		table_show(row) {
			this.dialog.detailsSave = true
			this.$nextTick(() => {
				this.$refs.detailsDialog.open().setData(row)
			})
		},
		//删除
		async table_del(row) {
			var reqData = {recordId: row.recordId}
			var res = await this.$API.archives.archivesRecord.deleteArchivesRecord.post(reqData);
			if (res.code == 200) {
				this.$refs.table.refresh()
				this.$message.success("删除成功")
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		//搜索
		async upsearch() {
			this.$refs.table.upData(this.search)
		},
		filterChange(data){
			this.search.date = data.date;
			this.search.classifiedLevel = data.classifiedLevel;
			this.search.isKind = data.isKind;
			this.search.status = data.status;
			this.$refs.table.upData(this.search)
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
