
$ready(['/Utilities/Components/question/review.js',
    '/Utilities/Components/question/function.js',
    'Components/group.js'], function (org, cfg, plat, qtype) {
        window.vapp = new Vue({
            el: '#vapp',
            data: {
                //考试id和成绩id
                tpid: $api.querystring('tp', 0),
                trid: $api.querystring('tr', 0),
                stid: $api.querystring('stid', 0),  //学员id
                account: {},     //当前参考的学员，有可能不是当前学员 
                platinfo: {},
                organ: {},
                config: {},      //当前机构配置项    

                result: {},         //考试成绩的籹据实体对象
                exrxml: {},          //答题信息，xml
                paper: {},           //试卷信息    
                course: {},           //课程信息    
                types: {},          //题型

                scoreFinal: 0,       //考试得分

                tabactive: '',      //选项卡的状态
                error: '',           //错误提示信息，例如不能查看考虑成绩时

                init: false,        //是否初始化完成
                loading: false,
            },
            mounted: function () {
                window.addEventListener('scroll', this.handleScroll, true);
                var th = this;
                this.loading = true;
                th.platinfo = plat;
                th.organ = org;
                th.config = cfg;
                th.types = qtype;
                $api.bat(
                    $api.get('Account/ForID', { 'id': th.stid }),
                    $api.cache('TestPaper/ForID', { 'id': th.tpid }),
                    $api.get('TestPaper/ResultForID', { 'id': th.trid })
                ).then(([account, paper, result]) => {
                    //获取结果
                    th.account = account.data.result;
                    th.paper = paper.data.result;
                    th.result = result.data.result;
                    th.exrxml = $api.loadxml(th.result.Tr_Results);
                    th.getcourse(th.paper.Cou_ID);
                }).catch(function (err) {
                    console.error(err);
                    alert(err);
                }).finally(() => th.loading = false);
            },
            created: function () {
                var th = this;
                window.interval_number = window.setInterval(function () {
                    let ques = $dom('card[qid]');   //试题数
                    let render = $dom('card[render=true]');    //已渲染的试题数
                    if (ques.length > 0 && ques.length == render.length) {
                        th.init = true;
                        window.clearInterval(window.interval_number);
                    }
                }, 200);
            },
            computed: {
                //是否登录
                islogin: t => !$api.isnull(t.account),
                //试卷中的答题信息
                //返回结构：先按试题分类，分类下是答题信息
                questions: function () {
                    var exrxml = this.exrxml;
                    var arr = [];
                    if (JSON.stringify(exrxml) === '{}') return arr;
                    var elements = exrxml.getElementsByTagName("ques");
                    for (var i = 0; i < elements.length; i++) {
                        var gruop = $dom(elements[i]);
                        //题型,题量，总分
                        var type = Number(gruop.attr('type'));
                        var count = Number(gruop.attr('count'));
                        var number = Number(gruop.attr('number'));
                        //试题
                        var qarr = [];
                        var list = gruop.find('q');
                        for (var j = 0; j < list.length; j++) {
                            var q = $dom(list[j]);
                            var qid = q.attr('id');
                            var ans = q.attr('ans');
                            //如果是简答题，答题内容与节点文本
                            if (type == 4 || type == 5) ans = q.text();
                            var num = Number(q.attr('num'));
                            var success = q.attr('sucess');
                            var sucess = success == 'true' || success == 'True';
                            var score = Number(q.attr('score'));
                            qarr.push({
                                'id': qid, 'type': type, 'num': num,
                                'ans': ans, 'success': sucess, 'score': score
                            });
                        }
                        arr.push({
                            'type': type, 'count': count, 'number': number, 'ques': qarr
                        });
                    }
                    return arr;
                },
                //总题数
                ques_all_count: function () {
                    var count = 0;
                    for (var i = 0; i < this.questions.length; i++)
                        count += this.questions[i].ques.length;
                    return count;
                },
                //答对的题数
                ques_success_count: function () {
                    var count = 0;
                    for (var i = 0; i < this.questions.length; i++) {
                        var ques = this.questions[i].ques;
                        for (var j = 0; j < ques.length; j++) {
                            if (ques[j].success) count++;
                        }
                    }
                    return count;
                },
                //答错的题数
                ques_error_count: function () {
                    var count = 0;
                    for (var i = 0; i < this.questions.length; i++) {
                        var ques = this.questions[i].ques;
                        for (var j = 0; j < ques.length; j++) {
                            if (!ques[j].success) count++;
                        }
                    }
                    return count;
                },
                //未做的题数
                ques_unanswerd_count: function () {
                    var count = 0;
                    for (var i = 0; i < this.questions.length; i++) {
                        var ques = this.questions[i].ques;
                        for (var j = 0; j < ques.length; j++) {
                            if (ques[j].ans == '') count++;
                        }
                    }
                    return count;
                },
            },
            watch: {
                'tabactive': function (nv, ov) {
                    //console.log(nv);
                }
            },
            methods: {
                //得分样式
                scoreStyle: function (score) {
                    //总分和及格分
                    var total = this.paper.Tp_Total;
                    var passscore = this.paper.Tp_PassScore;
                    if (score == total) return "praise";
                    if (score < passscore) return "nopass";
                    if (score < total * 0.8) return "general";
                    if (score >= total * 0.8) return "fine";
                    return "";
                },
                //获取课程信息
                getcourse: function (couid) {
                    var th = this;
                    $api.get('Course/ForID', { 'id': couid }).then(req => {
                        if (req.data.success) {
                            th.course = req.data.result;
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
