<template>
	<el-container>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="deptId" hidePagination>
				<el-table-column label="部门名称" prop="name" width="200"></el-table-column>
				<el-table-column label="发布数量" prop="createCount" width="150"></el-table-column>
				<el-table-column label="督办数量" prop="leadCount" width="150"></el-table-column>
				<el-table-column label="牵头数量" prop="handedCount" width="150"></el-table-column>
				<el-table-column label="办理中数量" prop="doinCount" width="150"></el-table-column>
				<el-table-column label="延期数量" prop="delayCount" width="150"></el-table-column>
				<el-table-column label="完成数量" prop="endCount" width="150"></el-table-column>
			</scTable>
		</el-main>
	</el-container>


</template>

<script>

export default {
	name: 'Analysis Dept Manage',
	components: {
	},
	data() {
		return {
			apiObj: this.$API.supervision.analysis.getQuerySupervisionForDept,
		}
	},
	methods: {
	}
}
</script>

<style>
</style>
