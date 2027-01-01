$ready(function (org, cfg, plat, qtype) {

    window.vapp = new Vue({
        el: '#vapp',
        data: {
            id: $api.querystring('id'),

            organ: {},
            config: {},      //当前机构配置项        

            entity: null,
            loading: true
        },
        mounted: function () {
            var th = this;
            if (th.id == '') {
                $api.get('Snowflake/Generate').then(function (req) {
                    if (req.data.success) {
                        th.id = req.data.result;
                        //跳转
                        window.setTimeout(function () {
                            th.gourl();
                        }, 100);
                    } else {
                        console.error(req.data.exception);
                        throw req.config.way + ' ' + req.data.message;
                    }
                }).catch(function (err) {
                    alert(err);
                    console.error(err);
                }).finally(() => th.loading = false);
                return;
            }
            $api.put('TestPaper/ForID', { 'id': this.id }).then(function (req) {
                if (req.data.success) {
                    var result = req.data.result;
                    th.entity = result;
                } else {
                }
                //跳转
                window.setTimeout(function () {
                    th.gourl();
                }, 100);
            }).catch(err => console.error(err))
                .finally(() => th.loading = false);
        },
        created: function () {

        },
        computed: {

        },
        watch: {
        },
        methods: {
            //根据试卷类型（随机出题还是固定试题）跳转
            gourl: function () {
                var entity = this.entity;
                var type = entity == null ? 2 : entity.Tp_Type;
                type = type <= 1 ? 1 : type;
                //类型默认是随时出题，即2
                type = 2;
                var url = "Modify_Type" + type + ".html";
                if (entity == null) {
                    var couid = $api.querystring('couid');
                    if (couid != '')
                        url = $api.url.set(url, { 'couid': couid, 'id': this.id });
                    console.log(url);
                    window.location.href = url;
                } else {
                    url = $api.url.set(url, 'id', entity.Tp_Id);
                    window.location.href = url;
                }

            }
        }
    });

});
