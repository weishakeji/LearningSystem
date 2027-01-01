$ready(function (org, cfg, plat, qtype) {
    window.vapp = new Vue({
        el: '#vapp',
        data: {
            form: {
                lvid: '', search: '', size: 20, index: 1
            },
            organs: [],
            current: {},         //当前机构

            levels: [],         //机构等级列表
            domain: '',  //主域

            loading: false,
            loadingid: 0,        //当前操作中的对象id

            total: 1, //总记录数
            totalpages: 1, //总页数
            selects: [] //数据表中选中的行
        },
        created: function () {
            var th = this;
            th.loading = true;
            $api.bat(
                $api.get('Organization/LevelAll', { 'search': '', 'use': '' }),
                $api.get('Organization/Current'),
                $api.get('Platform/Domain')
            ).then(([level, current, domain]) => {
                //获取结果
                th.levels = level.data.result;
                th.current = current.data.result;
                if (th.current == null) th.current = {};
                th.handleCurrentChange(1);
                th.domain = domain.data.result;
            }).catch(function (err) {
                console.error(err);
                alert(err);
            }).finally(() => th.loading = false);
        },
        methods: {
            //删除
            deleteData: function (datas) {
                var th = this;
                $api.delete('Organization/Delete', { 'id': datas }).then(function (req) {
                    if (req.data.success) {
                        var result = req.data.result;
                        th.$notify({
                            type: 'success',
                            message: '成功删除' + result + '条数据',
                            center: true
                        });
                        th.handleCurrentChange();
                    } else {
                        throw req.data.message;
                    }
                }).catch(function (err) {
                    alert(err);
                });
            },
            //加载数据页
            handleCurrentChange: function (index) {
                if (index != null) this.form.index = index;
                var th = this;
                //每页多少条，通过界面高度自动计算
                let area = $dom.height() - 100;
                th.form.size = Math.floor(area / 41);
                $api.get("Organization/Pager", th.form).then(function (d) {
                    if (d.data.success) {
                        let datas = d.data.result;
                        for (let i = 0; i < datas.length; i++)datas[i].config = $api.parseconfig(datas[i].Org_Config);
                        this.datas = datas;
                        th.organs = datas;
                        th.totalpages = Number(d.data.totalpages);
                        th.total = d.data.total;
                    } else {
                        console.error(d.data.exception);
                        throw d.data.message;
                    }
                }).catch(function (err) {
                    alert(err);

                });
            },
            //二级域名的链接，
            domainLink: function (domain) {
                return "http://" + domain + "." + this.domain;
            },
            //双击事件
            rowdblclick: function (row, column, event) {
                var rowkey = this.$refs.datatables.rowKey;
                this.$refs.btngroup.modify(row[rowkey]);
            },
            //更改使用状态
            changeUse: function (row, column) {
                var th = this;
                th.loadingid = row.Org_ID;
                row[column] = !row[column];
                th.$set(row, column, !row[column]);
                let exclude = '';
                for (let key in row) if (key != column) exclude += key + ',';
                $api.post('Organization/Modify', { 'entity': row, 'exclude': exclude }).then(function (req) {
                    if (req.data.success) {
                        th.$notify({
                            type: 'success',
                            message: '修改状态成功!',
                            center: true
                        });
                    } else {
                        throw req.data.message;
                    }
                }).catch(function (err) {
                    alert(err, '错误');
                }).finally(() => th.loadingid = 0);
            },
            //更改默认状态
            changeDefault: function (row) {
                var th = this;
                th.loadingid = row.Org_ID;
                $api.post('Organization/SetDefault', { 'id': row.Org_ID }).then(function (req) {
                    if (req.data.success) {
                        th.$notify({
                            type: 'success',
                            message: '修改状态成功!',
                            center: true
                        });
                        th.handleCurrentChange();
                    } else {
                        throw req.data.message;
                    }
                }).catch(function (err) {
                    alert(err, '错误');
                }).finally(() => th.loadingid = 0);
            },
            //下拉菜单的事件
            handleCommand: function (cmd) {
                if (cmd == null) return;
                switch (cmd) {
                    case 'setAdmin':
                        console.log(cmd);
                        break;
                    case 'config':
                        console.log(cmd);
                        break;
                }
            },
            //查看机构参数
            viewConfig: function (row) {
                let url = 'config?id=' + row.Org_ID;
                let title = "“" + row.Org_Name + "”的参数";
                let boxid = window.name + '_' + row.Org_ID + '[config]';
                this.$refs.btngroup.pagebox(url, title, boxid, 800, 600, { full: false });
                console.log(row);
            },
            //设置管理员
            setAdministrator: function (row) {
                let url = 'Administrator?id=' + row.Org_ID;
                let title = "“" + row.Org_Name + "”的管理员";
                let boxid = window.name + '_' + row.Org_ID + '[administrator]';
                this.$refs.btngroup.pagebox(url, title, boxid, 800, 600, { full: false });
                console.log(row);
            }
        },
        components: {
            //限制的学员数
            'account-count': {
                props: ['org'],
                data: function () {
                    return {
                        account_count: 0,   //当前机构的学员数
                        limit_count: 0,     //当前机构限制的学员数
                        loading: false
                    }
                },
                watch: {
                    'org': {
                        handler: function (nv, ov) {
                            var th = this;
                            th.loading = true;
                            $api.bat(
                                $api.get('Organization/ConfigInt', { 'orgid': th.org.Org_ID, 'key': 'AccountCount' }),
                                $api.get('Account/Total', { 'orgid': th.org.Org_ID, 'use': null, 'pass': null }),
                            ).then(([limit, acc]) => {
                                th.limit_count = limit.data.result;
                                th.account_count = acc.data.result;
                            }).catch(err => console.error(err))
                                .finally(() => th.loading = false);
                        }, immediate: true,
                    }
                },
                template: `<div class="account-count">
                        <loading v-if="loading"></loading>
                        <template v-else>
                            <el-tag v-if="account_count==0" type="info">{{account_count}}</el-tag>
                             <el-tag v-else-if="limit_count>0 && account_count>=limit_count/4*3 && account_count<limit_count" type="warning">{{account_count}}</el-tag>
                            <el-tag v-else v-bind:type="account_count>=limit_count ? 'danger' : ''">{{account_count}}</el-tag>
                            <i>/</i>
                            <span class="limit" v-if="limit_count==null || limit_count=='' || limit_count===0">-</span>
                            <span class="limit" v-else>{{limit_count}}</span>
                        </template>                        
                </div>`
            },
        }
    });

});