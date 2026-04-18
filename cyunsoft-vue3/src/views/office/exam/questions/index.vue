<template>
	<el-container>
		<el-aside width="200px" v-loading="showGrouploading">
			<el-container>
				<el-header>
					<el-input placeholder="输入关键字进行过滤" v-model="groupFilterText" clearable></el-input>
				</el-header>
				<el-main class="nopadding">
					<el-tree ref="examSort" class="menu" node-key="sortId" :data="examSortList" :props="groupsProps" :current-node-key="''" :highlight-current="true" :expand-on-click-node="false"
							 :filter-node-method="groupFilterNode" @node-click="groupClick">
						<template #default="{node, data}">
							<span class="custom-tree-node">
								<span class="label">{{ node.label }}</span>
								<span class="code">{{ data.code }}</span>
								<span class="do">
									<el-button-group>
										<el-button icon="el-icon-edit" size="small" @click.stop="examSortEdit(data)"></el-button>
										<el-button icon="el-icon-delete" size="small" @click.stop="examSortDel(node, data)"></el-button>
									</el-button-group>
								</span>
							</span>
						</template>

					</el-tree>
				</el-main>
				<el-footer style="height:51px;">
					<el-button type="primary" size="small" icon="el-icon-plus" style="width: 100%;" @click="addExamSort">添加分类</el-button>
				</el-footer>
			</el-container>
		</el-aside>
		<el-container>
			<el-header style="height: auto;">
				<sc-select-filter :data="filterData" :label-width="80" @on-change="filterChange"></sc-select-filter>
			</el-header>
			<el-header>
				<div class="left-panel">
					<el-button type="primary" icon="el-icon-plus" @click="addQuestions" :disabled="sortId==''">创建</el-button>
					<el-button type="danger" plain icon="el-icon-delete" :disabled="selection.length==0" @click="batch_del"></el-button>
				</div>
				<div class="right-panel">
					<div class="right-panel-search">
						<el-input v-model="search.keyword" placeholder="标题 / 摘要" clearable></el-input>
						<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
					</div>
				</div>
			</el-header>
			<el-main class="nopadding">
				<scTable ref="table" :apiObj="apiObj" :params="this.search" row-key="recordId" @selection-change="selectionChange" stripe remoteSort>
					<el-table-column type="selection" width="50"></el-table-column>
					<el-table-column label="#" type="index" width="50"></el-table-column>
					<el-table-column label="试题标题" prop="title" width="200" :show-overflow-tooltip="true"></el-table-column>
					<el-table-column label="试题分类" prop="sortName" width="100" :show-overflow-tooltip="true"></el-table-column>
					<el-table-column label="试题类型" prop="examType" width="100">
						<template #default="scope">
							<el-tag v-if="scope.row.examType=='0'">单选</el-tag>
							<el-tag v-if="scope.row.examType=='1'">多选</el-tag>
							<el-tag v-if="scope.row.examType=='2'">简述</el-tag>
						</template>
					</el-table-column>
					<el-table-column label="分值" prop="grade" width="100">
						<template #default="scope">
							{{scope.row.grade}}分
						</template>
					</el-table-column>
					<el-table-column label="答案" prop="answer" width="100"></el-table-column>
					<el-table-column label="备注" prop="remark" width="300" :show-overflow-tooltip="true"></el-table-column>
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
	</el-container>
	<sortDialog v-if="dialog.sortDialog" ref="examSortDialog" @success="handleExamSortSuccess" @closed="dialog.sortDialog=false"></sortDialog>
	<save-dialog v-if="dialog.save" ref="saveDialog" @success="handleSuccess" @closed="dialog.save=false"></save-dialog>
	<detailsDialog v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></detailsDialog>
</template>
<script>
import scSelectFilter from '@/components/scSelectFilter'
import sortDialog from "./sortDialog";
import saveDialog from "./save";
import detailsDialog from './detailsQuestions'
export default {
	name: 'Exam Questions Manage',
	components: {
		scSelectFilter,
		sortDialog,
		saveDialog,
		detailsDialog
	},
	data() {
		return {
			sortId:'',
			filterData: [
				{
					title: "试题类型",
					key: "examType",
					multiple: false,
					options: [
						{
							label: "全部",
							value: ""
						},
						{
							label: "单选",
							value: "0"
						},
						{
							label: "多选",
							value: "1"
						},
						{
							label: "简述",
							value: "2"
						}]
				}],
			apiObj: this.$API.office.exam.getExamQuestionsListBySortId,
			selection: [],
			dialog: {
				sortDialog: false,
				save: false,
				detailsSave:false
			},
			showGrouploading: false,
			groupFilterText: '',
			fileList:[],
			examSortList: [],
			groupsProps: {
				label: "name",
				value: "sortId"
			},
			search: {
				examType:'',
				sortId:"",
				keyword: ""
			}
		}
	},
	watch: {
		groupFilterText(val) {
			this.$refs.examSort.filter(val);
		}
	},
	mounted() {
		this.getExamSortTree()
	},
	methods: {
		//加载树数据
		async getExamSortTree() {
			this.showGrouploading = true;
			var res = await this.$API.office.exam.getExamSortTree.get();
			this.showGrouploading = false;
			this.examSortList = res.data;
		},
		filterChange(data){
			this.search.date = data.date;
			this.search.sortId = data.sortId;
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
		async handleExamSortSuccess() {
			var res = await this.$API.office.exam.getExamSortTree.get();
			if (res.code == 200) {
				this.examSortList = res.data;
			}
		},
		addExamSort() {
			this.dialog.sortDialog = true
			this.$nextTick(() => {
				this.$refs.examSortDialog.open()
			})
		},
		examSortEdit(data) {
			this.dialog.sortDialog = true
			this.$nextTick(() => {
				var editNode = this.$refs.examSort.getNode(data.sortId);
				var editNodeParentId = editNode.level == 1 ? '0' : editNode.parent.data.sortId;
				data.parentId = editNodeParentId
				this.$refs.examSortDialog.open("edit").setData(data)
			})

		},
		examSortDel(node, data) {
			this.$confirm(`确定删除 ${data.name} 项吗？`, '提示', {
				type: 'warning'
			}).then(async () => {
				var res = await this.$API.office.exam.deleteExamSort.post({sortId: data.sortId});
				if (res.code == 200) {
					this.$refs.examSort.remove(data.sortId)
					this.$message.success("操作成功")
				} else {
					this.$alert(res.message, "提示", {type: 'error'})
				}

			}).catch(() => {

			})
		},
		addQuestions() {
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open("add").setData({sortId:this.sortId});
			})
		},
		table_edit(row,index){
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open("edit").setData(row)
			})
		},
		batch_del() {
			this.$confirm(`确定删除选中的 ${this.selection.length} 项吗？如果删除项中含有子集将会被一并删除`, '提示', {
				type: 'warning'
			}).then(async() => {
				const loading = this.$loading();
				var recordIdArr = [];
				for (var i = 0; i < this.selection.length; i++) {
					recordIdArr.push(this.selection[i].recordId);
				}
				var res = await this.$API.office.exam.deleteExamQuestionsByIds.post({ids:recordIdArr});
				if(res.code == 200){
					this.$refs.table.refresh()
					this.$message.success("删除成功")
				}else{
					this.$alert(res.message, "提示", {type: 'error'})
				}
				loading.close();
			}).catch(() => {

			})
		},
		async table_del(row,index){
			const loading = this.$loading();
			var res = await this.$API.office.exam.deleteExamQuestions.post({recordId:row.recordId});
			if (res.code == 200) {
				this.$refs.table.refresh()
				this.$message.success(res.message)
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
			loading.close();
		},
		table_show(row,index)
		{
			this.dialog.detailsSave = true
			this.$nextTick(() => {
				this.$refs.detailsDialog.open().setData(row)
			})
		},
		//表格选择后回调事件
		selectionChange(selection) {
			this.selection = selection;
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
	display: flex;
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
