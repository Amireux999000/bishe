<template>
	<el-container>
		<el-header style="height: auto;">
			<sc-select-filter :data="filterData" :label-width="80" @on-change="filterChange"></sc-select-filter>
		</el-header>
		<el-header>
			<div class="left-panel">
				<el-button type="primary" icon="el-icon-plus" @click="createRecord">创建</el-button>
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
				<el-table-column label="库房编号" prop="roomNumber" width="200" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="进入类型" prop="accessTypeName" width="150" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="人员姓名" prop="userName" width="100" :show-overflow-tooltip="true">
					<template #default="scope">
						{{scope.row.userName==''?scope.row.inUserName:scope.row.userName}}
					</template>
				</el-table-column>
				<el-table-column label="人员部单" prop="orgName" width="100" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="人员部门" prop="deptName" width="100" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="证件号码" prop="cardId" width="150" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="电话号码" prop="phone" width="150"></el-table-column>
				<el-table-column label="工作单位" prop="orgName" width="100" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="访问时间" prop="accessTime" width="150"></el-table-column>
				<el-table-column label="离开时间" prop="leaveTime" width="150"></el-table-column>
				<el-table-column label="离开时间" prop="leaveTime" width="150"></el-table-column>
				<el-table-column label="进入事由" prop="reason" width="100" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="登记时间" prop="createTime" width="150"></el-table-column>
				<el-table-column label="登记人员" prop="createUserName" width="100"></el-table-column>
				<el-table-column label="备注说明" prop="remark" width="100" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="操作" fixed="right" align="right" width="210">
					<template #default="scope">
						<el-button-group>
							<el-button text type="primary" size="small" @click="table_show(scope.row, scope.$index)">查看</el-button>
							<el-button text type="primary" size="small" @click="table_edit(scope.row, scope.$index)">编辑</el-button>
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
	name: 'Archives Access',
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
					title: "进入时间",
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
					title: "进入类型",
					key: "accessType",
					multiple: false,
					options:[{
						label: "全部",
						value: ""
					}]
				},
				{
					title: "人员类型",
					key: "isOut",
					multiple: false,
					options: [{
						value: '',
						label: '全部'
					},{
						value: '0',
						label: '内部人员'
					},{
						value: '1',
						label: '外部人员'
					}],
				}
			],
			apiObj: this.$API.archives.archivesAccess.getArchivesAccessList,
			search: {
				date:'',
				archivesSource:'',
				archivesEnterType:'',
				status:'',
				keyword: null
			}
		}
	},
	mounted() {
		this.getArchivesAccessByCode();
	},
	methods: {
		async getArchivesAccessByCode()
		{
			var res = await this.$API.archives.archivesDic.getArchivesDicByCode.get({code:'accessType'});
			if (res.code == 200) {
				this.filterData[1].options=this.filterData[1].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		//添加
		createRecord() {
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
			var res = await this.$API.archives.archivesAccess.deleteArchivesAccess.post(reqData);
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
			this.search.accessType = data.accessType;
			this.search.isOut = data.isOut;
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
