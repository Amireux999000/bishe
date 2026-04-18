<template>
	<el-container>
		<el-header style="height: auto;">
			<sc-select-filter :data="filterData" :label-width="80" @on-change="filterChange"></sc-select-filter>
		</el-header>
		<el-header>
			<div class="left-panel">
				<el-button type="primary" icon="el-icon-plus" @click="addCard">创建</el-button>
				<el-button type="danger" plain icon="el-icon-delete" :disabled="selection.length==0" @click="batch_del"></el-button>
			</div>
			<div class="right-panel">
				<div class="right-panel-search">
					<el-input v-model="search.keyword" placeholder="标题 / 摘要"></el-input>
					<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
				</div>
			</div>
		</el-header>
		<el-main class="nopadding">
			<scTable ref="table" :apiObj="apiObj" row-key="cardId" @selection-change="selectionChange" stripe remoteSort remoteFilter>
				<el-table-column type="selection" width="50"></el-table-column>
				<el-table-column label="#" type="index" width="50"></el-table-column>
				<el-table-column label="油卡卡号" prop="cardNo" width="200" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="油卡编号" prop="cardCode" width="200" :show-overflow-tooltip="true"></el-table-column>
				<el-table-column label="油卡类型" prop="oilCardName" width="100"></el-table-column>
				<el-table-column label="发卡公司" prop="oilCompName" width="150"></el-table-column>
				<el-table-column label="油卡密码" prop="passWord" width="100"></el-table-column>
				<el-table-column label="持卡人" prop="cardUser" width="100"></el-table-column>
				<el-table-column label="办卡日期" prop="cardTime" width="100"></el-table-column>
				<el-table-column label="当前余额" prop="balance" width="100"></el-table-column>
				<el-table-column label="发布状态" prop="status" width="100">
					<template #default="scope">
						<el-tag type="success" effect="dark" v-if="scope.row.status=='0'">空闲</el-tag>
						<el-tag type="warning" effect="dark" v-else-if="scope.row.status=='1'">使用中</el-tag>
						<el-tag type="danger" effect="dark" v-else-if="scope.row.status=='2'">挂失</el-tag>
						<el-tag type="info" effect="dark" v-else>失效</el-tag>
					</template>
				</el-table-column>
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
	<oil-card-details v-if="dialog.detailsSave" ref="detailsDialog" @closed="dialog.detailsSave=false"></oil-card-details>
</template>

<script>
import scSelectFilter from '@/components/scSelectFilter'
import saveDialog from './save'
import OilCardDetails from "@/views/office/vehicle/oilcard/details";
export default {
	name: 'Oil Card Manage',
	components: {
		OilCardDetails,
		saveDialog,
		scSelectFilter
	},
	data() {
		return {
			dialog: {
				detailsSave:false,
				save: false
			},
			filterData: [
				{
					title: "发卡时间",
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
					title: "油卡类型",
					key: "oilType",
					multiple: false,
					options:[{
						label: "全部",
						value: ""
					}]
				},
				{
					title: "发卡公司",
					key: "oilComp",
					multiple: false,
					options: [{
						value: '',
						label: '全部'
					}],
				}
			],
			apiObj: this.$API.office.vehicle.getVehicleOilCardList,
			selection: [],
			search: {
				date:'',
				oilType:'',
				oilComp:'',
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
			var res = await this.$API.system.sysDic.getSysDicByCode.get({code:'oilCard'});
			if (res.code == 200) {
				this.filterData[1].options=this.filterData[1].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
			res = await this.$API.system.sysDic.getSysDicByCode.get({code:'oilComp'});
			if (res.code == 200) {
				this.filterData[2].options=this.filterData[2].options.concat(res.data);
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		//添加
		addCard() {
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
				this.$refs.detailsDialog.open().setData(row);
			})
		},
		//删除
		async table_del(row) {
			var reqData = {cardId: row.cardId}
			var res = await this.$API.office.vehicle.deleteVehicleOilCard.post(reqData);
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
			}).then(async() => {
				var cardIdArr = [];
				for (var i = 0; i < this.selection.length; i++) {
					cardIdArr.push(this.selection[i].cardId);
				}
				const loading = this.$loading();
				var res = await this.$API.office.vehicle.deleteVehicleOilCardByIds.post({ids: cardIdArr});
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
		filterChange(data){
			this.search.date = data.date;
			this.search.oilType = data.oilType;
			this.search.oilComp = data.oilComp;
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
