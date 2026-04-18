<template>
	<el-container>
		<el-header>
			<div class="left-panel">
				<el-button type="primary" icon="el-icon-plus" @click="add"></el-button>
				<el-button type="danger" plain icon="el-icon-delete" :disabled="selection.length==0" @click="batch_del"></el-button>
				<el-button type="danger" @click="setInitUnitDept">初始化</el-button>
				<el-button type="success" icon="el-icon-download" @click="getExpDeptRecord"></el-button>
				<sc-upload-file :apiObj="this.$API.system.unitDept.importUnitDept" v-model="fileList" :limit="1" accept=".xlsx" style="margin:0px 10px 0px 10px;"
								:on-success="handleSuccess"
								:show-file-list="false">
					<el-button type="warning" icon="sc-icon-upload">导入</el-button>
				</sc-upload-file>
			</div>
			<div class="right-panel">
				<div class="right-panel-search">
					<el-input v-model="search.keyword" placeholder="部门名称" clearable></el-input>
					<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
				</div>
			</div>
		</el-header>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="deptId" @selection-change="selectionChange" hidePagination>
				<el-table-column type="selection" width="50"></el-table-column>
				<el-table-column label="部门名称" prop="deptName" width="200"></el-table-column>
				<el-table-column label="别名" prop="alias" width="150"></el-table-column>
				<el-table-column label="部门领导" prop="deptLeadName" width="150"></el-table-column>
				<el-table-column label="排序" prop="sortNo" width="150"></el-table-column>
				<el-table-column label="状态" prop="status" width="150">
					<template #default="scope">
						<el-tag v-if="scope.row.status==0" type="success">启用</el-tag>
						<el-tag v-if="scope.row.status==1" type="danger">停用</el-tag>
					</template>
				</el-table-column>
				<el-table-column label="微信部门ID" prop="wDeptId" width="150"></el-table-column>
				<el-table-column label="钉钉部门ID" prop="dDeptId" width="150"></el-table-column>
				<el-table-column label="校验状态" prop="remark" width="100">
					<template #default="scope">
						<el-tag type="success" v-if="(scope.row.signature==scope.row.md5)">校验成功</el-tag>
						<el-tag type="danger" v-else>校验失败</el-tag>
					</template>
				</el-table-column>
				<el-table-column label="创建时间" prop="createTime" width="150"></el-table-column>
				<el-table-column label="备注" prop="remark" min-width="300"></el-table-column>
				<el-table-column label="操作" fixed="right" align="right" width="170">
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

	<save-dialog v-if="dialog.save" ref="saveDialog" @success="handleSuccess" @closed="dialog.save=false"></save-dialog>

</template>

<script>
	import saveDialog from './save'
	export default {
		name: 'dept',
		components: {
			saveDialog
		},
		data() {
			return {
				dialog: {
					save: false
				},
				fileList:[],
				apiObj: this.$API.system.unitDept.getAllUnitDeptList,
				selection: [],
				search: {
					keyword: null
				}
			}
		},
		methods: {
			getExpDeptRecord()
			{
				this.$API.system.unitDept.getExpDeptRecord.fileDownload();
			},
			//添加
			add(){
				this.dialog.save = true
				this.$nextTick(() => {
					this.$refs.saveDialog.open()
				})
			},
			//编辑
			table_edit(row){
				this.dialog.save = true
				this.$nextTick(() => {
					this.$refs.saveDialog.open('edit').setData(row)
				})
			},
			//查看
			table_show(row){
				this.dialog.save = true
				this.$nextTick(() => {
					this.$refs.saveDialog.open('show').setData(row)
				})
			},
			//删除
			async table_del(row){
				var reqData = {deptId: row.deptId}
				var res = await this.$API.system.unitDept.deleteUnitDept.post(reqData);
				if(res.code == 200){
					this.$refs.table.refresh()
					this.$message.success(res.message)
				}else{
					this.$alert(res.message, "提示", {type: 'error'})
				}
			},
			//批量删除
			async batch_del(){
				this.$confirm(`确定删除选中的 ${this.selection.length} 项吗？如果删除项中含有子集将会被一并删除`, '提示', {
					type: 'warning'
				}).then(async() => {
					const loading = this.$loading();
					var deptIdArr = [];
					for (var i = 0; i < this.selection.length; i++) {
						deptIdArr.push(this.selection[i].deptId);
					}
					var params = {
						deptIds:deptIdArr.join(",")
					}
					var res = await this.$API.system.unitDept.deleteUnitDeptByBatch.post(params);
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
			//表格选择后回调事件
			selectionChange(selection){
				this.selection = selection;
			},
			//搜索
			upsearch(){
				this.$refs.table.upData(this.search)
			},
			async setInitUnitDept()
			{
				this.$confirm(`您确定要初始化所有部门吗？`, '提示', {
					type: 'warning'
				}).then(async() => {
					var res = await this.$API.system.unitDept.setInitUnitDept.post();
					if(res.code == 200){
						this.$refs.table.refresh()
						this.$message.success(res.message)
					}else{
						this.$alert(res.message, "提示", {type: 'error'})
					}
				}).catch(() => {

				})
			},
			//根据ID获取树结构
			filterTree(id){
				var target = null;
				function filter(tree){
					tree.forEach(item => {
						if(item.id == id){
							target = item
						}
						if(item.children){
							filter(item.children)
						}
					})
				}
				filter(this.$refs.table.tableData)
				return target
			},
			//本地更新数据
			handleSuccess(){
				this.$refs.table.refresh()
			}
		}
	}
</script>

<style>
</style>
