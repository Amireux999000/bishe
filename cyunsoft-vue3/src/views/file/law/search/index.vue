<template>
	<el-container>
		<el-aside width="200px" v-loading="showGrouploading">
			<el-container>
				<el-header>
					<el-input placeholder="输入关键字进行过滤" v-model="groupFilterText" clearable></el-input>
				</el-header>
				<el-main class="nopadding">
					<el-tree ref="lawSort" class="menu" node-key="sortId" :data="lawSortList" :props="groupsProps" :current-node-key="''" :highlight-current="true" :expand-on-click-node="false"
							 :filter-node-method="groupFilterNode" @node-click="groupClick">
						<template #default="{node, data}">
							<span class="custom-tree-node">
								<span class="label">{{ node.label }}</span>
								<span class="code">{{ data.code }}</span>
							</span>
						</template>

					</el-tree>
				</el-main>
			</el-container>
		</el-aside>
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
				<scTable ref="table" :apiObj="apiObj" :params="this.search" row-key="recordId" stripe remoteSort>
					<el-table-column label="#" type="index" width="50"></el-table-column>
					<el-table-column label="制度标题" prop="title" width="300" :show-overflow-tooltip="true"></el-table-column>
					<el-table-column label="制度摘要" prop="subheading" width="300" :show-overflow-tooltip="true"></el-table-column>
					<el-table-column label="制度分类" prop="sortName" width="100"></el-table-column>
					<el-table-column label="版本" prop="version" width="100"></el-table-column>
					<el-table-column label="审批人" prop="approvalUserName" width="100"></el-table-column>
					<el-table-column label="审批时间" prop="approvalTime" width="150"></el-table-column>
					<el-table-column label="相关附件" prop="attachId" width="200" :show-overflow-tooltip="true">
						<template #default="scope">
							<attach-menu :attachIds="scope.row.attachId" :roleFlag="4" :preview="true"></attach-menu>
						</template>
					</el-table-column>
					<el-table-column label="操作" fixed="right" align="right" width="120">
						<template #default="scope">
							<el-button-group>
								<el-button text type="primary" size="small" @click="table_show(scope.row, scope.$index)">查看</el-button>
							</el-button-group>
						</template>
					</el-table-column>
				</scTable>
			</el-main>
		</el-container>
	</el-container>
	<readDetails v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></readDetails>
</template>
<script>
import scSelectFilter from '@/components/scSelectFilter'
import readDetails from './read'
import AttachMenu from '@/views/module/attachMenu'
export default {
	name: 'File Law Manage',
	components: {
		scSelectFilter,
		readDetails,
		AttachMenu
	},
	data() {
		return {
			sortId:'',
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
				],
			apiObj: this.$API.file.fileLaw.getFileLawRecordListForSearch,
			dialog: {
				detailsSave:false
			},
			showGrouploading: false,
			groupFilterText: '',
			fileList:[],
			lawSortList: [],
			groupsProps: {
				label: "name",
				value: "sortId"
			},
			search: {
				date:'',
				sortId:"",
				status:'',
				keyword: ""
			}
		}
	},
	watch: {
		groupFilterText(val) {
			this.$refs.lawSort.filter(val);
		}
	},
	mounted() {
		this.getFileLawSortTree()
	},
	methods: {
		//加载树数据
		async getFileLawSortTree() {
			this.showGrouploading = true;
			var res = await this.$API.file.fileLaw.getFileLawSortTree.get();
			this.showGrouploading = false;
			this.lawSortList = res.data;
		},
		filterChange(data){
			this.search.date = data.date;
			this.search.sortId = data.sortId;
			this.search.status = data.status;
			this.$refs.table.upData(this.search)
		},
		//树过滤
		groupFilterNode(value, data) {
			if (!value) return true;
			return data.name.indexOf(value) !== -1;
		},
		//树点击事件
		groupClick(data) {
			this.sortId = data.sortId
			this.search.sortId = data.sortId
			this.$refs.table.upData(this.search)
		},
		//本地更新数据
		handleSuccess(data, mode) {
			this.$refs.table.refresh();

		},
		async handleSortSuccess() {
			var res = await this.$API.file.fileLaw.getFileLawSortTree.get();
			if (res.code == 200) {
				this.lawSortList = res.data;
			}
		},
		table_show(row,index)
		{
			this.dialog.detailsSave = true
			this.$nextTick(() => {
				this.$refs.detailsDialog.open().setData(row)
			})
		},
		//搜索
		upsearch() {
			this.$refs.table.upData(this.search)
		},
	}
}
</script>
<style scoped>
.custom-tree-node {
	/*display: flex;*/
	flex: 1;
	align-items: center;
	justify-content: space-between;
	font-size: 14px;
	padding-right: 24px;
	height: 100%;
}

.custom-tree-node .code {
	font-size: 12px;
	color: #999;
}

.custom-tree-node .do {
	margin-left: 10px;
	display: none;
}

.custom-tree-node:hover .code {
	display: none;
}

.custom-tree-node:hover .do {
	margin-left: 10px;
	display: inline-block;
}
</style>
