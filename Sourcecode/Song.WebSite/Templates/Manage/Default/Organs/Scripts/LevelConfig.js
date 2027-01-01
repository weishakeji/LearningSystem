$ready([], function (org, cfg, plat, qtype) {
    window.vapp = new Vue({
        el: '#vapp',
        data: {
            id: $api.querystring('id'),
            level: {},       //当前机构等级信息
            config: {},      //当前机构配置项   
            //表单数据
            rules: {

            },
            loadstate: {
                init: false,        //初始化
                def: false,         //默认
                get: false,         //加载数据
                update: false,      //更新数据
                del: false          //删除数据
            }
        },
        mounted: function () {
            this.getConfig();
        },
        created: function () {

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
        watch: {

        },
        methods: {
            getConfig: function () {
                var th = this;
                th.loading.get = true;
                $api.get('Organization/LevelForID', { 'id': th.id }).then(function (req) {
                    if (req.data.success) {
                        th.level = req.data.result;
                        //机构配置信息
                        th.config = $api.parseconfig(th.level.Olv_Config);
                    } else {
                        console.error(req.data.exception);
                        throw req.data.message;
                    }
                }).catch(err => console.error(err))
                    .finally(() => th.loading.get = false);
            },
            btnEnter: function (formName, isclose) {
                var th = this;
                this.$refs[formName].validate((valid, fields) => {
                    if (valid) {
                        th.loadstate.update = true;
                        $api.get("Organization/LevelConfigUpdate",
                            { "lvlid": th.id, "config": th.config })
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
                window.top.$pagebox.source.tab(window.name, 'vapp.getlist', isclose);
            }
        },
        filters: {

        },
        components: {

        }
    });
});