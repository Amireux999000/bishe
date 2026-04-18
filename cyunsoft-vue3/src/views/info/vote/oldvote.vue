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
			<scTable ref="table" :apiObj="apiObj" row-key="voteId" stripe remoteSort remoteFilter>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="投票标题" prop="title" width="400" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="投票摘要" prop="subheading" width="500" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="投票类型" prop="voteTypeName" width="100"></el-table-column>
				<el-table-column label="发布部门" prop="sendDeptName" width="150"></el-table-column>
				<el-table-column label="发布人" prop="createUserName" width="100"></el-table-column>
				<el-table-column label="开始时间" prop="beginTime" width="150"></el-table-column>
				<el-table-column label="结束时间" prop="endTime" width="150"></el-table-column>
				<el-table-column label="操作" fixed="right" align="right" width="100">
					<template #default="scope">
						<el-button-group v-if="scope.row.readRes=='0'">
							<el-button text type="primary" size="small" @click="table_show(scope.row, scope.$index)">结果</el-button>
						</el-button-group>
					</template>
				</el-table-column>
			</scTable>
		</el-main>
	</el-container>
	<voteResult v-if="dialog.resultSave" ref="resultDialog" @closed="dialog.resultSave=false"></voteResult>
</template>

<script>
import voteResult from '@/views/info/vote/result/index'
import scSelectFilter from '@/components/scSelectFilter'
export default {
	name: 'My Vote Record',
	components: {
		scSelectFilter,voteResult
	},
	data() {
		return {
			dialog: {
				resultSave: false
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
					title: "投票类型",
					key: "voteType",
					multiple: false,
					options:[{
						label: "全部",
						value: ""
					}]
				},
				{
					title: "投票类型",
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
			apiObj: this.$API.info.vote.getMyOldVoteListForVote,
			selection: [],
			search: {
				date:'',
				voteType:'',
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
			var res = await this.$API.system.sysDic.getSysDicByCode.get({code:'voteType'});
			if (res.code == 200) {
				this.filterData[1].options=this.filterData[1].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		//查看
		table_show(row) {
			this.dialog.resultSave = true
			this.$nextTick(() => {
				this.$refs.resultDialog.open().setData(row)
			})
		},
		//搜索
		async upsearch() {
			this.$refs.table.upData(this.search)
		},
		filterChange(data){
			this.search.status = data.status;
			this.search.voteType = data.voteType;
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
