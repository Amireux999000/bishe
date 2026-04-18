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
			<scTable ref="table" :apiObj="apiObj" row-key="newsId" @selection-change="selectionChange" stripe>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="新闻标题" prop="newsTitle" width="400" :show-overflow-tooltip="true">
					<template #default="scope">
						<div v-if="scope.row.readStatus=='false'" style="position: absolute;"><sc-icon-new/></div>
						{{ scope.row.newsTitle }}
					</template>
				</el-table-column>
				<el-table-column label="新闻摘要" prop="subheading" width="500" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="新闻类型" prop="newsTypeName" width="100"></el-table-column>
				<el-table-column label="发布人" prop="createUser" width="100"></el-table-column>
				<el-table-column label="发布时间" prop="createTime" width="150"></el-table-column>
				<el-table-column label="点击数" prop="onclickCount" width="100">
					<template #default="scope">
						{{scope.row.onclickCount}}/次
					</template>
				</el-table-column>
				<el-table-column label="操作" fixed="right" align="center" width="100">
					<template #default="scope">
						<el-button-group>
							<el-button text type="primary" size="small" @click="table_show(scope.row, scope.$index)">查看</el-button>
						</el-button-group>
					</template>
				</el-table-column>
			</scTable>
		</el-main>
	</el-container>
	<newsDetails v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></newsDetails>
</template>

<script>
import scSelectFilter from '@/components/scSelectFilter'
import newsDetails from './newsDetails'
export default {
	name: 'news',
	components: {
		scSelectFilter,
		newsDetails
	},
	data() {
		return {
			dialog: {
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
					title: "新闻类型",
					key: "newsType",
					multiple: false,
					options:[{
						label: "全部",
						value: ""
					}]
				},
				{
					title: "新闻状态",
					key: "status",
					multiple: false,
					options: [{
						value: '',
						label: '全部'
					},{
						value: '0',
						label: '已终止'
					},{
						value: '1',
						label: '已终止'
					}],
				}
			],
			apiObj: this.$API.info.news.getMyNewsList,
			selection: [],
			search: {
				date:'',
				newsType:'',
				status:'',
				keyword: ''
			},
		}
	},
	mounted() {
		this.getSysDicByCode();
	},
	methods: {
		async getSysDicByCode()
		{
			var res = await this.$API.system.sysDic.getSysDicByCode.get({code:'newsType'});
			if (res.code == 200) {
				this.filterData[1].options=this.filterData[1].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		//查看
		table_show(row) {
			this.dialog.detailsSave = true
			this.$nextTick(() => {
				this.$refs.detailsDialog.open("read").setData(row)
			})
		},
		//表格选择后回调事件
		selectionChange(selection) {
			this.selection = selection;
		},
		filterChange(data){
			this.search.date = data.date;
			this.search.newsType = data.newsType;
			this.search.status = data.status;
			this.$refs.table.upData(this.search)
		},
		//搜索
		async upsearch() {
			this.$refs.table.upData(this.search)
		},
	}
}
</script>

<style>
.right-panel-search{
	width: 100%;
}
</style>
