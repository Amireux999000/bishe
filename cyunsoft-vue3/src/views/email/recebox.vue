<template>
	<el-container>
		<el-main class="nopadding">
			<el-container>
				<el-header>
					<div class="left-panel">
						<el-button circle icon="el-icon-edit-pen" title="写邮件" @click="sendEmail"></el-button>
						<el-button circle icon="el-icon-refresh-right" title="回复" @click="replyEmail" :disabled="selection.length!=1"></el-button>
						<el-button circle icon="el-icon-close" title="删除" :disabled="selection.length==0" @click="batch_del"></el-button>
						<el-button circle icon="el-icon-star" title="取消星标记" :disabled="selection.length==0" @click="cancelEmailStars"></el-button>
						<el-dropdown split-button type="primary" @command="handleClick" :disabled="selection.length==0">
							选择文件夹
							<template #dropdown>
								<el-dropdown-menu>
									<el-dropdown-item v-for="item in boxList" :command="item.boxId" :key="item.boxId">{{item.boxName}}</el-dropdown-item>
								</el-dropdown-menu>
							</template>
						</el-dropdown>
					</div>
					<div class="right-panel">
						<div class="right-panel-search">
							<el-input v-model="search.keyword" placeholder="检索邮件" clearable></el-input>
							<el-button type="primary" icon="el-icon-search" @click="upsearch"></el-button>
						</div>
					</div>
				</el-header>
				<el-main class="nopadding">
					<scTable ref="table" :apiObj="apiObj"  row-key="emailId" @selection-change="selectionChange"  stripe remoteSort remoteFilter highlightCurrentRow >
						<el-table-column type="selection" width="50"></el-table-column>
						<el-table-column label="标星" width="50">
							<template #default="scope">
								<div @click="setEmailStar(scope.row, scope.$index)">
								<el-icon style="font-size: 24px;color: orange;cursor: pointer" v-if="scope.row.star=='1'"><el-icon-star-filled/></el-icon>
								<el-icon style="font-size: 24px;cursor: pointer" v-else><el-icon-star-filled/></el-icon>
								</div>
							</template>
						</el-table-column>
						<el-table-column label="发件人" width="120">
							<template #default="scope">
								<el-avatar :src="scope.row.avatar" size="small"></el-avatar>
								<span style="position: absolute;margin-left: 10px">
								{{scope.row.fromUserName}}
								</span>
							</template>
						</el-table-column>
						<el-table-column label="邮件标题" prop="subject" width="300" :show-overflow-tooltip="true">
							<template #default="scope">
							<div v-if="scope.row.readTime==''||scope.row.readTime==undefined" style="position: absolute;"><sc-icon-new/></div>
								{{scope.row.subject}}
							</template>
						</el-table-column>
						<el-table-column label="邮件内容" prop="subheading" width="500" :show-overflow-tooltip="true"></el-table-column>
						<el-table-column label="附件" prop="attachId" width="300">
							<template #default="scope">
								<attach-menu :attachIds="scope.row.attachId" :roleFlag="3" :preview="true"></attach-menu>
							</template>
						</el-table-column>
						<el-table-column label="发送时间" prop="sendTime" width="150"></el-table-column>
						<el-table-column label="操作" fixed="right" align="right" width="120">
							<template #default="scope">
								<el-button-group>
									<el-button text type="primary" size="small" @click="table_show(scope.row, scope.$index)">查看</el-button>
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
		</el-main>
	</el-container>
	<email-details v-if="dialog.detailsSave" ref="emailsDialog" @closed="dialog.detailsSave=false"></email-details>
	<send-email-dialog v-if="dialog.save" ref="saveDialog" @success="handleSaveSuccess" @closed="dialog.save=false"></send-email-dialog>
</template>
<script>
import sendEmailDialog from './sendEmailDialog'
import AttachMenu from '@/views/module/attachMenu'
import emailDetails from "./emailDetails";
export default {
	name: 'Email Receiving Box',
	components: {
		emailDetails,
		AttachMenu,
		sendEmailDialog,
	},
	data() {
		return {
			dialog: {
				detailsSave:false,
				save: false
			},
			boxList:[],
			selection: [],
			apiObj:this.$API.email.getMyEmailAll,
			search: {
				keyword: ""
			}
		}
	},
	mounted() {
		this.getEmailBoxList();
	},
	methods:{
		async getEmailBoxList() {
			var res = await this.$API.email.getAllEmailBoxList.get();
			this.boxList = res.data;
		},
		async handleClick(boxId)
		{
			await this.$confirm(`确定转移选中的 ${this.selection.length} 封邮件吗？`, '提示', {
				type: 'warning'
			}).then(async() => {
				var emailIdArr = [];
				for (var i = 0; i < this.selection.length; i++) {
					emailIdArr.push(this.selection[i].emailId);
				}
				const loading = this.$loading();
				var res = await this.$API.email.setEmailBoxEmailByIds.post({emailIds: emailIdArr,boxId:boxId});
				if (res.code == 200) {
					this.$refs.table.refresh()
					this.$emit('changefoldersuccess')
					this.$message.success(res.message)
				} else {
					this.$alert(res.message, "提示", {type: 'error'})
				}
				loading.close();
			}).catch(() => {

			})
		},
		table_show(row,index){
			this.dialog.detailsSave = true
			this.$nextTick(() => {
				this.$refs.emailsDialog.open("rece").setData(row);
			})
		},
		async setEmailStar(row,index)
		{
			row.star = row.star == '1' ? '0' : '1'
			var res = await this.$API.email.updateEmail.post({emailId: row.emailId, star: row.star});
			if (res.code == 200) {
				this.$refs.table.refresh()
				this.$emit('changefoldersuccess')
				this.$message.success(res.message)
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		//表格选择后回调事件
		selectionChange(selection) {
			this.selection = selection;
		},
		handleSaveSuccess() {
			this.$refs.table.refresh()
		},
		sendEmail(){
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open("send")
			})
		},
		replyEmail()
		{
			this.dialog.save = true
			this.$nextTick(() => {
				this.$refs.saveDialog.open("reply").setData(this.selection[0])
			})
		},
		async batch_del() {
			await this.$confirm(`确定删除选中的 ${this.selection.length} 项吗？`, '提示', {
				type: 'warning'
			}).then(async() => {
				var emailIdArr = [];
				for (var i = 0; i < this.selection.length; i++) {
					emailIdArr.push(this.selection[i].emailId);
				}
				const loading = this.$loading();
				var res = await this.$API.email.deleteEmailByIds.post({emailIds: emailIdArr});
				if (res.code == 200) {
					this.$refs.table.refresh()
					this.$emit('changefoldersuccess')
					this.$message.success(res.message)
				} else {
					this.$alert(res.message, "提示", {type: 'error'})
				}
				loading.close();
			}).catch(() => {

			})
		},
		async cancelEmailStars() {
			await this.$confirm(`确定取消选中的 ${this.selection.length} 封邮件的星标记吗？`, '提示', {
				type: 'warning'
			}).then(async() => {
				var emailIdArr = [];
				for (var i = 0; i < this.selection.length; i++) {
					emailIdArr.push(this.selection[i].emailId);
				}
				const loading = this.$loading();
				var res = await this.$API.email.cancelEmailStars.post({emailIds: emailIdArr});
				if (res.code == 200) {
					this.$refs.table.refresh()
					this.$emit('changefoldersuccess')
					this.$message.success(res.message)
				} else {
					this.$alert(res.message, "提示", {type: 'error'})
				}
				loading.close();
			}).catch(() => {

			})
		},
		async table_del(row,index){
			var reqData = {emailId: row.emailId}
			var res = await this.$API.email.deleteEmail.post(reqData);
			if (res.code == 200) {
				this.$refs.table.refresh();
				this.$emit('changefoldersuccess')
				this.$message.success("删除成功")
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		upsearch()
		{
			this.$refs.table.upData(this.search)
		},
	}
}
</script>
