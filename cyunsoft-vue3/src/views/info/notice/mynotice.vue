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
					<el-input v-model="search.keyword" placeholder="标题 / 摘要" clearable></el-input>
					<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
				</div>
			</div>
		</el-header>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="noticeId" @selection-change="selectionChange" stripe remoteSort remoteFilter>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="公告标题" prop="noticeTitle" width="300" :show-overflow-tooltip="true">
					<template #default="scope">
						<div v-if="scope.row.readStatus=='false'" style="position: absolute;"><sc-icon-new/></div>
						{{ scope.row.noticeTitle }}
					</template>
				</el-table-column>
				<el-table-column label="新闻摘要" prop="subheading" width="400" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="公告类型" prop="noticeTypeName" width="100"></el-table-column>
				<el-table-column label="发布人" prop="createUser" width="100"></el-table-column>
				<el-table-column label="创建时间" prop="createTime" width="150"></el-table-column>
				<el-table-column label="发布时间" prop="sendTime" width="100"></el-table-column>
				<el-table-column label="结束时间" prop="endTime" width="100"></el-table-column>
				<el-table-column label="操作" fixed="right" align="right" width="80">
					<template #default="scope">
						<el-button-group>
							<el-button text type="primary" size="small" @click="table_show(scope.row, scope.$index)">查看</el-button>
						</el-button-group>
					</template>
				</el-table-column>
			</scTable>
		</el-main>
	</el-container>
	<noticeDetails v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></noticeDetails>
</template>

<script>
import scSelectFilter from '@/components/scSelectFilter'
import noticeDetails from './noticeDetails'
export default {
	name: 'My Notice',
	components: {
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
						value: '2',
						label: '未读'
					},{
						value: '1',
						label: '已读'
					}],
				}
			],

			apiObj: this.$API.info.notice.getMyNoticeList,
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
		//查看
		table_show(row) {
			this.dialog.detailsSave = true
			this.$nextTick(() => {
				this.$refs.detailsDialog.open('read').setData(row)
			})
		},
		//删除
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
