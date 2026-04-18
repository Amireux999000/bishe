<template>
	<el-container>
		<el-header style="height: auto;">
			<sc-select-filter :data="filterData" :label-width="80" @on-change="filterChange"></sc-select-filter>
		</el-header>
		<el-header>
			<div class="left-panel">
				<el-button type="primary" icon="el-icon-plus" @click="addVehicle">录入</el-button>
				<el-button type="danger" plain icon="el-icon-delete" :disabled="selection.length==0" @click="batch_del"></el-button>
			</div>
			<div class="left-panel"> </div>
			<div class="right-panel">
				<div class="right-panel-search">
					<el-input v-model="search.keyword" placeholder="车牌号" clearable></el-input>
					<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
				</div>
			</div>
		</el-header>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="vehicleId" @selection-change="selectionChange" stripe remoteSort remoteFilter>
				<el-table-column type="selection" width="50"></el-table-column>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="车牌号" prop="photo" width="160">
					<template #default="scope">
						<el-image :src="scope.row.photo" size="small" style="width: 40px;height:32px;display: inline-block"></el-image>
						<div style="display: inline-block;float: right;line-height: 40px">{{scope.row.vehicleNumber}}</div>
					</template>
				</el-table-column>
				<el-table-column label="品牌" prop="brand" width="100"></el-table-column>
				<el-table-column label="型号" prop="model" width="100"></el-table-column>
				<el-table-column label="座位数" prop="seats" width="100">
					<template #default="scope">
						{{scope.row.seats}}/人
					</template>
				</el-table-column>
				<el-table-column label="车辆类型" prop="typeName" width="100"></el-table-column>
				<el-table-column label="排量" prop="displacement" width="100">
					<template #default="scope">
						{{scope.row.displacement}}/L
					</template>
				</el-table-column>
				<el-table-column label="年检日期" prop="yearlyTime" width="100"></el-table-column>
				<el-table-column label="保期日期" prop="insureTime" width="100"></el-table-column>
				<el-table-column label="拥有者" prop="onwerUserName" width="100"></el-table-column>
				<el-table-column label="联系电话" prop="onwerPhone" width="150"></el-table-column>
				<el-table-column label="当前状态" prop="status" width="100">
					<template #default="scope">
						<el-button type="success" size="small" v-if="scope.row.status==='0'">空闲</el-button>
						<el-button type="danger" size="small" v-else>使用中</el-button>
					</template>
				</el-table-column>
				<el-table-column label="备注" prop="remark" width="300" :show-overflow-tooltip="true"></el-table-column>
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
	<save-dialog v-if="dialog.save" ref="saveDialog" @success="handleSaveSuccess" @closed="dialog.save=false"></save-dialog>
	<vehicle-details v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></vehicle-details>
</template>

<script>
import scSelectFilter from '@/components/scSelectFilter'
import saveDialog from './save'
import vehicleDetails from './details'
export default {
	name: 'Vehicle Info',
	components: {
		saveDialog,
		scSelectFilter,
		vehicleDetails
	},
	data() {
		return {
			dialog: {
				save: false,
				detailsSave:false
			},
			filterData: [
				{
					title: "保险日期",
					key: "date1",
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
					title: "年检日期",
					key: "date2",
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
							label: "前日",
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
					title: "车辆类型",
					key: "carType",
					multiple: false,
					options:[{
						label: "全部",
						value: ""
					}]
				},
				{
					title: "车辆性质",
					key: "nature",
					multiple: false,
					options: [{
						value: '',
						label: '全部'
					}],
				}
			],

			apiObj: this.$API.office.vehicle.getManageVehicleInfoList,
			selection: [],
			search: {
				date1:'',
				date2:'',
				carType:'',
				nature:'',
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
			let res = await this.$API.system.sysDic.getSysDicByCode.get({code:'vehicleType'});
			if (res.code == 200) {
				this.filterData[2].options=this.filterData[2].options.concat(res.data);
			}
			res = await this.$API.system.sysDic.getSysDicByCode.get({code:'vehicleNature'});
			if (res.code == 200) {
				this.filterData[3].options=this.filterData[3].options.concat(res.data);
			}

		},
		filterChange(data){
			this.search.date1 = data.date1;
			this.search.date2 = data.date2;
			this.search.carType = data.carType;
			this.search.nature = data.nature;
			this.$refs.table.upData(this.search)
		},
		//添加
		addVehicle() {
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
			var reqData = {vehicleId: row.vehicleId}
			var res = await this.$API.office.vehicle.deleteVehicleInfo.post(reqData);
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
				var vehicleIdArr = [];
				for (var i = 0; i < this.selection.length; i++) {
					vehicleIdArr.push(this.selection[i].vehicleId);
				}
				const loading = this.$loading();
				var res = await this.$API.office.vehicle.deleteVehicleInfoByIds.post({ids:vehicleIdArr});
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
