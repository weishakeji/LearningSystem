$ready(function (org, cfg, plat, qtype) {

    window.vapp = new Vue({
        el: '#vapp',
        data: {
            account: {},     //当前登录账号
            platinfo: {},
            organ: {},
            config: {},      //当前机构配置项        
            datas: {},
            loading_init: true
        },
        mounted: function () {
            var th = this;
            th.platinfo = plat;
            th.organ = org;
            th.config = cfg;
            //当前登录学员
            $api.login.current('account',
                acc => th.account = acc,
                () => {
                    th.account = {};
                    th.loading_init = false;
                });           
        },
        created: function () {

        },
        computed: {
            //是否登录
            islogin: function () {
                return JSON.stringify(this.account) != '{}' && this.account != null;
            }
        },
        watch: {
        },
        methods: {
        }
    });

});
