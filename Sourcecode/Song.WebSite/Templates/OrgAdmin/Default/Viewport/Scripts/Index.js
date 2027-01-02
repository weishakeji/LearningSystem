
$ready(["/Utilities/Viewport/datav.min.vue.js",
    "Components/number.js",
    "Components/studylog.js",
    "Components/map_henan.js"], function (org, cfg, plat, qtype) {
        window.vapp = new Vue({
            el: '#vapp',
            data: {
                platinfo: {},
                organ: {},
                config: {},

                quantity: {},        //数量         

                test: { number: [56], content: '{nt}个' }
            },
            mounted: function () {
                var th = this;
                th.platinfo = plat;
                th.organ = org;
                th.config = cfg;
                th.getquantity();
            },
            created: function () {
            },
            methods: {
                //获取一些统计数据
                getquantity: function () {
                    var th = this;
                    $api.get('Platform/Datas', { 'orgid': '' }).then(function (req) {
                        if (req.data.success) {
                            th.quantity = req.data.result;
                            console.group("相关数据统计")
                            console.log(th.quantity);

                            th.test.number = [th.quantity.course];
                        } else {
                            console.error(req.data.exception);
                            throw req.config.way + ' ' + req.data.message;
                        }
                    }).catch(err => console.error(err))
                        .finally(() => { });
                }
            }
        });
    });
