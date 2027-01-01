
$ready(function (org, cfg, plat, qtype) {

    window.vapp = new Vue({
        el: '#vapp',
        data: {
            id: $api.querystring('id'),
            activeName: 'general',      //选项卡
            org: {},
            config: {},      //当前机构配置项   
            rules: {},
            loadstate: {
                init: false,        //初始化
                def: false,         //默认
                get: false,         //加载数据
                update: false,      //更新数据
                del: false          //删除数据
            }
        },
        watch: {

        },
        computed: {
            loading: function () {
                if (!this.loadstate) return false;
                for (let key in this.loadstate) {
                    if (this.loadstate.hasOwnProperty(key)
                        && this.loadstate[key])
                        return true;
                }
                return false;
            }
        },
        created: function () {
            var th = this;
            th.loading.get = true;
            $api.get('Organization/ForID', { 'id': th.id }).then(function (req) {             
                if (req.data.success) {
                    th.org = req.data.result;
                    //机构配置信息
                    th.config = $api.organ(th.org).config;
                    console.log(th.config);
                } else {
                    console.error(req.data.exception);
                    throw req.data.message;
                }
            }).catch(err => console.error(err))
                .finally(() => th.loading.get = false);
        },
        methods: {
            btnEnter: function (formName, isclose) {
                var th = this;
                this.$refs[formName].validate((valid, fields) => {
                    if (valid) {
                        th.loadstate.update = true;
                        $api.get("Organization/OrgConfigUpdate",
                            { "orgid": th.id, "config": th.config })
                            .then(req => {
                                if (req.data.success) {
                                    let result = req.data.result;
                                    th.$message({
                                        type: 'success',
                                        message: '操作成功!',
                                        center: true
                                    });
                                    th.operateSuccess(isclose);
                                } else {
                                    console.error(req.data.exception);
                                    throw req.config.way + ' ' + req.data.message;
                                }
                            }).catch(err => console.error(err))
                            .finally(() => th.loadstate.update = false);
                    }
                });
            },
            //操作成功
            operateSuccess: function (isclose) {
                window.top.$pagebox.source.tab(window.name, 'vapp.handleCurrentChange', isclose);
            }
        },
    });

});
