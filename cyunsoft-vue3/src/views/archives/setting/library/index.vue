<template>
	<el-container>
		<el-header style="height: auto;">
			<sc-select-filter :data="filterData" :label-width="80" @on-change="filterChange"></sc-select-filter>
		</el-header>
		<el-header>
			<div class="left-panel">
				<el-button type="primary" icon="el-icon-plus" @click="createLibrary">创建</el-button>
				<el-button type="danger" plain icon="el-icon-delete" :disabled="selection.length==0" @click="batch_del"></el-button>
			</div>
			<div class="right-panel">
				<div class="right-panel-search">
					<el-input v-model="search.keyword" placeholder="卷库名称、卷库编号"></el-input>
					<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
				</div>
			</div>
		</el-header>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="recordId" @selection-change="selectionChange" stripe remoteSort remoteFilter>
				<el-table-column type="selection" width="50"></el-table-column>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="卷库编号" prop="codeNo" width="100"></el-table-column>
				<el-table-column label="卷库名称" prop="title" width="150"></el-table-column>
				<el-table-column label="档案架号" prop="frameCodeNo" width="100"></el-table-column>
				<el-table-column label="涉密等级" prop="classifiedLevelName" width="100"></el-table-column>
				<el-table-column label="保存年限" prop="storagePeriod" width="100">
					<template #default="scope">
						{{scope.row.storagePeriod}}/年
					</template>
				</el-table-column>
				<el-table-column label="保存周期(起)" prop="beginTime" width="150"></el-table-column>
				<el-table-column label="保存周期(止)" prop="endTime" width="150"></el-table-column>
				<el-table-column label="起始编号" prop="beginNum" width="100"></el-table-column>
				<el-table-column label="终止编号" prop="endNum" width="100"></el-table-column>
				<el-table-column label="当前编号" prop="currentNum" width="100"></el-table-column>
				<el-table-column label="当前状态" prop="status" width="100">
					<template #default="scope">
						<el-button type="success" size="small" v-if="scope.row.status==='1'">启用</el-button>
						<el-button type="danger" size="small" v-else>停用</el-button>
					</template>
				</el-table-column>
				<el-table-column label="管理员" prop="managerUserName" width="100"></el-table-column>
				<el-table-column label="备注说明" prop="remark" width="300" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="创建时间" prop="createTime" width="150"></el-table-column>
				<el-table-column label="操作" fixed="right" align="right" width="170">
					<template #default="scope">
						<el-button-group>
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
</template>

<script>
import saveDialog from './save'
import scSelectFilter from "@/components/scSelectFilter/index.vue";
export default {
	name: 'Archives Library Manage',
	components: {
		scSelectFilter,
		saveDialog,
	},
	data() {
		return {
			dialog: {
				save: false,
				detailsSave:false
			},
			apiObj: this.$API.archives.archivesLibrary.getArchivesLibraryList,
			selection: [],
			filterData: [
				{
					title: "保存年限",
					key: "storagePeriod",
					multiple: false,
					options: [
						{
							label: "全部",
							value: ""
						},
						{
							label: "一年",
							value: "1"
						},
						{
							label: "二年",
							value: "2"
						},
						{
							label: "三年",
							value: "3"
						},
						{
							label: "四年",
							value: "4"
						},
						{
							label: "五年",
							value: "5"
						},
						{
							label: "六年",
							value: "6"
						},
						{
							label: "七年",
							value: "7"
						},
						{
							label: "八年",
							value: "8"
						},
						{
							label: "九年",
							value: "9"
						},
						{
							label: "十年",
							value: "10"
						},
						{
							label: "永久",
							value: "11"
						}
					]
				},
				{
					title: "涉密类型",
					key: "classifiedLevel",
					multiple: false,
					options:[{
						label: "全部",
						value: ""
					}]
				},
				{
					title: "卷库状态",
					key: "status",
					multiple: false,
					options: [{
						value: '',
						label: '全部'
					},{
						value: '0',
						label: '封存'
					},{
						value: '1',
						label: '有效'
					}],
				}
			],
			search: {
				storagePeriod:'',
				archivesSmLevel:'',
				status:'',
				keyword: null
			}
		}
	},
	mounted() {
		this.getArchivesDicByCode();
	},
	methods: {
		filterChange(data){
			this.search.storagePeriod = data.storagePeriod;
			this.search.classifiedLevel = data.classifiedLevel;
			this.search.status = data.status;
			this.$refs.table.upData(this.search)
		},
		async getArchivesDicByCode()
		{
			var res = await this.$API.archives.archivesDic.getArchivesDicByCode.get({code:'archivesSmLevel'});
			if (res.code == 200) {
				this.filterData[1].options=this.filterData[1].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		//添加
		createLibrary() {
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
		//删除
		async table_del(row) {
			var reqData = {recordId: row.recordId}
			var res = await this.$API.archives.archivesLibrary.deleteArchivesLibrary.post(reqData);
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
			}).then(async() => {
				var recordIdArr = [];
				for (var i = 0; i < this.selection.length; i++) {
					recordIdArr.push(this.selection[i].recordId);
				}
				const loading = this.$loading();
				var res = await this.$API.archives.archivesLibrary.deleteArchivesLibraryByIds.post({ids: recordIdArr});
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
		//本地更新数据
		handleSaveSuccess() {
			this.$refs.table.refresh()
		}
	}
}
</script>

<style>
</style>
