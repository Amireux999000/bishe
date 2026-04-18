<template>
	<el-dialog title="考勤打卡对话框" v-model="visible" customClass="customWidth" destroy-on-close @closed="$emit('closed')">
		<el-form :model="form" :rules="rules" :disabled="mode=='show'" ref="dialogForm" label-width="100px" label-position="left">
			<div style="text-align: center;font-weight: 600;font-size: 18px;">{{ config.title }}</div>
			<div style="text-align: center;font-weight: 600;font-size: 18px;">{{ this.config.beginTime }}~{{ this.config.endTime }}</div>
			<div style="font-weight: 600;font-size: 18px;">经度:{{form.longitude}}</div>
			<div style="font-weight: 600;font-size: 18px;">纬度:{{form.latitude}}</div>
			<div style="font-weight: 600;font-size: 18px;margin-bottom: 10px">地址:{{form.address}}</div>
			<div style="font-weight: 600;font-size: 18px;margin-bottom: 10px">
				<sapn v-if="this.testRes.res==false">
					范围:距离打卡点<span style="color:orangered;">{{testRes.distance}}</span>米
				</sapn>
				<sapn v-if="this.testRes.res==true">
					范围:<span style="color: #67c23a">已在打卡范围内</span>
				</sapn>
			</div>
			<el-input v-model="form.remark" placeholder="备注说明" clearable maxlength="380" type="textarea"></el-input>
			<div style="text-align: center;margin-top: 10px;margin-bottom: 10px;">
				<el-button type="primary" @click="toWork">上班打卡</el-button>
				<el-button type="success" @click="offWork">下班打卡</el-button>
			</div>
		</el-form>
	</el-dialog>
</template>
<script>
import {calculateDistance} from "@/utils/util";
export default {
	emits: ['success', 'closed'],
	components: {},
	data() {
		return {
			// 地图实例
			visible: false,
			isSaveing: false,
			onStatus:1,
			offStatus:1,
			testRes:{},
			config: {},
			address:'',
			form: {
				userId: '',
				longitude: '',
				latitude: '',
				source:'app',
				remark: ''
			},
			rules: {
			},
		}
	},
	mounted() {
		this.getAttendStatusDay();
		this.getOffWorkAttendStatusDay();
	},
	methods: {
		//显示
		open() {
			this.visible = true;
			return this
		},
		submit() {
			//加载树数据
			this.$refs.dialogForm.validate(async (valid) => {
				if (valid) {
					this.isSaveing = true;
					var res = await this.$API.office.attend.insertAttend.post(this.form);
					this.isSaveing = false;
					if (res.code == 200) {
						this.$message.success("操作成功")
					} else {
						this.$alert(res.message, "提示", {type: 'error'})
					}
				}
			})
		},
		setData(data) {
			this.form.configId = data.configId;
			this.getAttendConfigById()
		},
		doGetLocation() {
			this.form.latitude = this.$TOOL.data.get("lat");
			this.form.longitude = this.$TOOL.data.get("lon");
			this.showPositions(this.form.latitude,this.form.longitude);
		},
		async showPositions(lat, lng)
		{
			var res = await this.$API.system.mobileNet.getLocation.get({lat: lat,lng:lng});
			if (res.code == 200) {
				this.form.address = res.data.result.formatted_address;
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		async getAttendConfigById() {
			var res = await this.$API.system.attendConfig.getAttendConfigById.get({configId: this.form.configId});
			if (res.code == 200) {
				this.doGetLocation();
				this.config = res.data;
				this.testRes=calculateDistance(this.form.latitude, this.form.longitude,this.config.lat,this.config.lon,this.config.disc)
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		async getAttendStatusDay()
		{
			var res = await this.$API.office.attend.getAttendStatusDay.get();
			if (res.code == 200) {
				this.onStatus = res.data.status;
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},
		async getOffWorkAttendStatusDay()
		{
			var res = await this.$API.office.attend.getOffWorkAttendStatusDay.get();
			if (res.code == 200) {
				this.offStatus = res.data.status;
			} else {
				this.$alert(res.message, "提示", {type: 'error'})
			}
		},

		async toWork()
		{
			if(this.onStatus=="1")
			{
				this.$alert('不能重复打卡', "提示", {type: 'error'})
			}else {
				if (this.form.latitude == '' || this.form.longitude == '') {
					this.$alert("没有正确获取到位置信息！", "提示", {type: 'error'})
					return false;
				} else {
					if(this.testRes.res==false)
					{
						this.$alert('不在打卡范围内', "提示", {type: 'error'})
					}else {
						this.form.status = '1';
						var res = await this.$API.office.attend.insertAttend.post(this.form);
						if (res.code == 200) {
							this.onStatus="1";
							this.$message.success("打卡成功");
						} else {
							this.$alert(res.message, "提示", {type: 'error'})
						}
					}
				}
				this.visible = false;
			}
		},
		async offWork()
		{
			if(this.offStatus=="1")
			{
				this.$alert('不能重复打卡', "提示", {type: 'error'})
			}else
			{
				if(this.form.latitude==''||this.form.longitude=='')
				{
					this.$alert("没有正确获取到位置信息！", "提示", {type: 'error'})
					return false;
				}else
				{
					if(this.testRes.res==false)
					{
						this.$alert('不在打卡范围内', "提示", {type: 'error'})
					}else {
						this.form.status='2';
						var res = await this.$API.office.attend.insertAttend.post(this.form);
						if (res.code == 200) {
							this.offStatus="1";
							this.$message.success("打卡成功");
						} else {
							this.$alert(res.message, "提示", {type: 'error'})
						}
					}
				}
				this.visible = false;
			}
		},
	}
}
</script>

<style>
.customWidth {
	width: 60%;
}
</style>
