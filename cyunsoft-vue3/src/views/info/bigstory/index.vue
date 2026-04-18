<template>
	<el-container>
		<el-header style="height: auto;">
			<sc-select-filter :data="filterData" :label-width="80" @on-change="filterChange"></sc-select-filter>
		</el-header>
		<el-header>
			<div class="left-panel">
				<el-button type="primary" icon="el-icon-plus" @click="sendBigStory">发布</el-button>
				<sc-upload-file :apiObj="this.$API.info.bigStory.importBigStory" v-model="fileList" :limit="1" accept=".xls,.xlsx" style="margin:0px 10px 0px 10px;"
								:on-success="importBigStoryRefresh"
								:show-file-list="false">
					<el-button type="success" icon="sc-icon-download">导入</el-button>
				</sc-upload-file>
				<el-button type="danger" plain icon="el-icon-delete" :disabled="selection.length==0" @click="batch_del"></el-button>
			</div>
			<div class="left-panel"> </div>
			<div class="right-panel">
				<div class="right-panel-search">
					<el-input v-model="search.keyword" placeholder="标题 / 摘要" clearable></el-input>
					<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
				</div>
			</div>
		</el-header>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="recordId" @selection-change="selectionChange" stripe remoteSort remoteFilter>
				<el-table-column type="selection" width="50"></el-table-column>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="事迹标题" prop="title" width="300" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="事件类型" prop="subheading" width="400" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="事件类型" prop="typeName" width="100"></el-table-column>
				<el-table-column label="事件年份" prop="happenYear" width="100"></el-table-column>
				<el-table-column label="事件时间" prop="happenTime" width="150"></el-table-column>
				<el-table-column label="创建时间" prop="createTime" width="150"></el-table-column>
				<el-table-column label="创建人" prop="createUser" width="100"></el-table-column>
				<el-table-column label="操作" fixed="right" align="right" width="210">
					<template #default="scope">
						<el-button-group>
							<el-button text type="primary" size="small" @click="table_show(scope.row, scope.$index)">查看</el-button>
							<el-button text type="primary" size="small" @click="table_edit(scope.row, scope.$index)">编辑</el-button>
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
	<storyDetails v-if="dialog.detailsSave" ref="interDialog" @closed="dialog.detailsSave=false"></storyDetails>
	<save-dialog v-if="dialog.save" ref="saveDialog" @success="handleSaveSuccess" @closed="dialog.save=false"></save-dialog>
</template>

<script>
import storyDetails from './storydetails'
import scSelectFilter from '@/components/scSelectFilter'
import saveDialog from './save'
export default {
	name: 'BigStory Manage',
	components: {
		storyDetails,
		saveDialog,
		scSelectFilter
	},
	data() {
		return {
			fileList:[],
			dialog: {
				detailsSave:false,
				save: false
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
					title: "事记类型",
					key: "eventType",
					multiple: false,
					options:[{
						label: "全部",
						value: ""
					}]
				}
			],

			apiObj: this.$API.info.bigStory.getBigStoryListForManage,
			selection: [],
			search: {
				date:'',
				eventType:'',
				keyword: null
			}
		}
	},
	mounted() {
		this.getSysDicByCode();
	},
	methods: {
		importBigStoryRefresh()
		{
			this.$refs.table.refresh();
		},
		async getSysDicByCode()
		{
			var res = await this.$API.system.sysDic.getSysDicByCode.get({code:'bigStoryType'});
			if (res.code == 200) {
				this.filterData[1].options=this.filterData[1].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		filterChange(data){
			this.search.date = data.date;
			this.search.eventType = data.eventType;
			this.$refs.table.upData(this.search)
		},
		//添加
		sendBigStory() {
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
				this.$refs.interDialog.open().setData(row);
			})
		},
		//删除
		async table_del(row) {
			var reqData = {recordId: row.recordId}
			var res = await this.$API.info.bigStory.deleteBigStory.post(reqData);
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
				var recordIdArr = [];
				for (var i = 0; i < this.selection.length; i++) {
					recordIdArr.push(this.selection[i].recordId);
				}
				const loading = this.$loading();
				var res = await this.$API.info.bigStory.deleteBigStoryByIds.post({ids:recordIdArr});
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
