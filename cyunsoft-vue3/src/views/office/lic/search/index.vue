<template>
	<el-container>
		<el-header style="height: auto;">
			<sc-select-filter :data="filterData" :label-width="80" @on-change="filterChange"></sc-select-filter>
		</el-header>
		<el-header>
			<div class="left-panel">
			</div>
			<div class="left-panel"> </div>
			<div class="right-panel">
				<div class="right-panel-search">
					<el-input v-model="search.keyword" placeholder="证照名称、编号" clearable></el-input>
					<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
				</div>
			</div>
		</el-header>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="recordId"  stripe remoteSort remoteFilter>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="证照名称" prop="title" width="100" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="证照编号" prop="licCode" width="150" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="证照类型" prop="licTypeName" width="150"></el-table-column>
				<el-table-column label="生效日期" prop="beginTime" width="150"></el-table-column>
				<el-table-column label="终止日期" prop="endTime" width="100"></el-table-column>
				<el-table-column label="发证机构" prop="authority" width="200" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="备注说明" prop="remark" width="200" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="操作" fixed="right" align="right" width="100">
					<template #default="scope">
						<el-button-group>
							<el-button text type="primary" size="small" @click="table_show(scope.row, scope.$index)">查看</el-button>
						</el-button-group>
					</template>
				</el-table-column>
			</scTable>
		</el-main>
	</el-container>
	<recordDetails v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></recordDetails>
</template>

<script>
import scSelectFilter from '@/components/scSelectFilter'
import recordDetails from './details'
export default {
	name: 'Licence Search',
	components: {
		scSelectFilter,
		recordDetails
	},
	data() {
		return {
			dialog: {
				save: false,
				detailsSave:false,
			},
			filterData: [
				{
					title: "失效日期",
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
							label: "明日",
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
							label: "一月后",
							value: "5"
						}
					]
				},
				{
					title: "证照类型",
					key: "licType",
					multiple: false,
					options:[{
						label: "全部",
						value: ""
					}]
				},
				{
					title: "出借状态",
					key: "status",
					multiple: false,
					options:[{
						label: "全部",
						value: ""
					},{
						label: "未借出",
						value: "0"
					},{
						label: "已借出",
						value: "1"
					},]
				}
			],

			apiObj: this.$API.office.licenceRecord.getLicenceRecordList,
			search: {
				date:'',
				licType:'',
				status:'',
				keyword: null
			}
		}
	},
	mounted() {
		this.getLicenceTypeList();
	},
	methods: {
		async getLicenceTypeList()
		{
			var res = await this.$API.office.licenceType.getLicenceTypeList.get();
			if (res.code == 200) {
				this.filterData[1].options=this.filterData[1].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		filterChange(data){
			this.search.date = data.date;
			this.search.licType = data.licType;
			this.search.status = data.status;
			this.$refs.table.upData(this.search)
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
