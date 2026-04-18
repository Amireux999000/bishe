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
				<el-table-column label="值班人" prop="dutyUserName" width="100"></el-table-column>
				<el-table-column label="值班标题" prop="title" width="300" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="值班类型" prop="sortName" width="100"></el-table-column>
				<el-table-column label="当前状态" prop="status" width="100">
					<template #default="scope">
						<el-tag type="warning" effect="dark" v-if="scope.row.status=='0'">审批中</el-tag>
						<el-tag type="success" effect="dark" v-if="scope.row.status=='1'">通过</el-tag>
						<el-tag type="info" effect="dark" v-if="scope.row.status=='2'">未通过</el-tag>
					</template>
				</el-table-column>
				<el-table-column label="开始时间" prop="beginTime" width="150"></el-table-column>
				<el-table-column label="结束时间" prop="endTime" width="150"></el-table-column>
				<el-table-column label="创建时间" prop="createTime" width="150"></el-table-column>
				<el-table-column label="创建人" prop="createUserName" width="100"></el-table-column>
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
	<dutyDetails v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></dutyDetails>
</template>

<script>
import scSelectFilter from '@/components/scSelectFilter'
import dutyDetails from './details'
import saveDialog from './save'
export default {
	name: 'Duty details',
	components: {
		saveDialog,
		scSelectFilter,
		dutyDetails
	},
	data() {
		return {
			dialog: {
				save: false,
				detailsSave:false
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
					title: "值班类型",
					key: "sortId",
					multiple: false,
					options:[{
						label: "全部",
						value: ""
					}]
				},
				{
					title: "审批状态",
					key: "status",
					multiple: false,
					options: [{
						value: '',
						label: '全部'
					},{
						value: '0',
						label: '未通过'
					},{
						value: '1',
						label: '已通过'
					}],
				}
			],
			apiObj: this.$API.office.duty.getDutyRecordList,
			search: {
				date:'',
				sortId:'',
				status:'',
				keyword: null
			}
		}
	},
	mounted() {
		this.getDutySortListForSelect();
	},
	methods: {
		async getDutySortListForSelect()
		{
			var res = await this.$API.office.duty.getDutySortList.get();
			if (res.code == 200) {
				let resValue=[];
				for(let i=0;i<res.data.length;i++)
				{
					let v={
						label:res.data[i].sortName,
						value:res.data[i].sortId
					}
					resValue.push(v);
				}
				this.filterData[1].options=this.filterData[1].options.concat(resValue);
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
			var res = await this.$API.office.duty.deleteDutyRecord.post(reqData);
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
			this.search.sortId = data.sortId;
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
