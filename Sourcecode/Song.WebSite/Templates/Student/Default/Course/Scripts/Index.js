
$ready(['Components/course_data.js',
    'Components/purchase_data.js',
    'Components/video_progress.js',
    'Components/ques_progress.js',
    'Components/exam_test.js'],
    function (org, cfg, plat, qtype) {
        window.vapp = new Vue({
            el: '#vapp',
            data: {
                account: {},     //当前登录账号
                platinfo: {},
                organ: {},
                config: {},      //当前机构配置项       
                query: {
                    'acid': -1, 'search': '', 'enable': true, 'size': 10, 'index': 0
                },
                //左上角的按钮
                methods: [
                    { 'name': '我的课程', 'label': 'purchased', 'icon': '&#xe813' },
                    { 'name': '过期课程', 'label': 'overdue', 'icon': '&#xe671' },
                    { 'name': '试学课程', 'label': 'ontrial', 'icon': '&#xe84d' }
                ],
                method_name: 'purchased',      //接口名称，来自选项卡的名称
                datas: [],           //课程列表
                total: 1, //总记录数
                totalpages: 1, //总页数

                loading: false
            },
            mounted: function () {
                var th = this;
                th.platinfo = plat;
                th.organ = org;
                th.config = cfg;
                //当前登录学员
                $api.login.current('account',
                    acc => {
                        th.account = acc;
                        th.query.acid = th.account.Ac_ID
                        th.handleCurrentChange();
                    }, () => {
                        th.account = {};
                    });

            },
            created: function () {

            },
            computed: {
                //是否登录
                islogin: t => !$api.isnull(t.account)
            },
            watch: {
                'method_name': {
                    handler: function (nv, ov) {
                        this.handleCurrentChange(1);
                    }, immediate: true
                }
            },
            methods: {
                handleCurrentChange: function (index) {
                    var th = this;
                    if (index != null) this.query.index = index;
                    if (th.query.acid === undefined || th.query.acid == -1) return;
                    th.loading = true;
                    //var query = $api.clone(this.query);
                    //每页多少条，通过界面高度自动计算
                    let area = $dom.height() - 100;
                    th.query.size = Math.round(area / 200);
                    var apiurl = "Course/" + this.method_name;
                    $api.get(apiurl, th.query).then(function (req) {
                        if (req.data.success) {
                            th.total = req.data.total;
                            th.datas = [];
                            th.datas = req.data.result;
                        } else {
                            console.error(req.data.exception);
                            throw req.data.message;
                        }

                    }).catch(function (err) {
                        th.error = err;
                        console.error(err);
                    }).finally(() => th.loading = false);
                },
                //查看结课成绩的详情
                //参数：课程、学习记录
                viewScore: function (course, purchase) {
                    if (!window.top || !window.top.vapp) return;
                    var url = "/student/course/ScoreDetails";
                    url = $api.url.dot(course.Cou_ID, url);
                    url = $api.url.set(url, { 'stid': this.account.Ac_ID, 'stcid': purchase.Stc_ID });
                    var obj = {
                        'url': url,
                        'pid': window.name,
                        'ico': 'e6ef', 'min': false,
                        'title': '成绩详情 - ' + course.Cou_Name,
                        'width': '800px',
                        'height': '500px'
                    }
                    window.top.vapp.open(obj);
                },
                //AI助教       
                viewAIagent: function (course) {
                    if (!window.top || !window.top.vapp) return;
                    var url = "/web/course/AIAgent";
                    url = $api.url.dot(course.Cou_ID, url);
                    url = $api.url.set(url, { 'stid': this.account.Ac_ID });
                    var obj = {
                        'url': url,
                        'pid': window.name,
                        'ico': 'e820', 'min': false,
                        'title': 'AI助教 - ' + course.Cou_Name,
                        'width': '800px',
                        'height': '800px'
                    }
                    window.top.vapp.open(obj);
                }
            }
        });
    });
