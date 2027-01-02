$ready(function (org, cfg, plat, qtype) {

    window.vapp = new Vue({
        el: '#vapp',
        data: {
            id: $api.querystring('id'),
            entity: {},
            organ: {},
            config: {},      //当前机构配置项        
            datas: {},

        },
        mounted: function () {
            var th = this;
            //当前试卷
            $api.put('TestPaper/ForID', { 'id': this.id }).then(function (req) {
                if (req.data.success) {
                    var result = req.data.result;
                    th.entity = result;
                    th.Tp_Diff = [];
                    Vue.set(th.Tp_Diff, 0, th.entity.Tp_Diff);
                    Vue.set(th.Tp_Diff, 1, th.entity.Tp_Diff2);
                } else {
                    //th.entity = {};                 
                    throw req.data.message;
                }
            }).catch(err => console.error(err));
            th.organ = org;
            th.config = cfg;
        },
        created: function () {

        },
        computed: {

        },
        watch: {
        },
        methods: {
        }
    });

});
