$ready(['/Utilities/Components/Sign/Login.js'],
    function (org, cfg, plat, qtype) {
        window.vapp = new Vue({
            el: '#vapp',
            data: {
                appid: $api.querystring("appid"),
                user: $api.querystring("user", ''),
                name: $api.querystring("name", ''),
                sort: $api.querystring("sort", ''),
                goto: decodeURIComponent($api.querystring("goto", '')),
                code: $api.querystring("code", ''),

                interface: {},      //接口对象
                checked: false,      //是否验证通过

                deadline: 0,        //登录截止时间，单位秒

                //错误信息
                errmsg: {
                    check: '',      //参数验证中的错误信息
                    login: '',      //登录中的错误信息
                },
                //加载状态
                loadstate: {
                    init: false,        //初始化
                    login: false,         //登录
                    goto: false,         //跳转                   
                },
            },
            mounted: function () {
                //校验基础参数与接口
                this.check(err => {
                    this.checked = err == '';
                    this.errmsg.check = err;
                    //if (this.checked) this.deadline = Date.now() + 1000 * 5 * 1;
                    if (this.checked) this.deadline = Date.now() + 1000 * 60 * 1;
                    history.replaceState(null, '', location.pathname);
                });
            },
            created: function () { },
            computed: {
                //来源页域名
                'referrer': function () {
                    var ref = this.getreferrer();
                    if (ref == '') return this.interface.SSO_Domain;
                },
                //是否正在加载中
                'loading': function () {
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
                //是否验证通过
                checked: function (nv, ov) {
                    if (nv) {
                        console.log(true);
                        //this.loging();
                    }
                },

            },
            methods: {
                //校验基础参数是否通过
                check: async function (callback) {
                    if (this.code == '') return callback('缺少参数: code');
                    if (this.user == '') return callback('缺少参数: user');
                    if (this.appid == '') return callback('缺少参数: appid');
                    //判断参数密文
                    var param = $api.querystring(null, []).filter(item => item.key != 'code' && item.key != 'goto');
                    var code = '';
                    param.forEach(item => code += item.val);
                    code = $api.md5(code);
                    if (code != this.code) return callback('参数校验失败');
                    var th = this;
                    th.loadstate.init = true;
                    await $api.get('Sso/ForAPPID', { 'appid': th.appid, "user": th.user, "name": th.name }).then(function (req) {
                        if (req.data.success) {
                            th.interface = req.data.result;
                            if (!(JSON.stringify(th.interface) != '{}' && th.interface != null)) return callback('登录接口不存在或被禁用');
                            if (!th.interface.SSO_IsUse) return callback('禁用的登录接口');
                            if (th.interface.SSO_IsChkSource) {
                                var ref = th.getreferrer();
                                if (ref == '') {
                                    let err = [
                                        '1、请确认是否为通过点击超链接跳转',
                                        '2、请确认浏览器是否禁用了来源页信息',
                                        '3、请确认来源网站与当前站点的Https协议是否一致'
                                    ];
                                    return callback('来源页错误' + '<br />' + err.join('<br />'));
                                }
                                if (th.interface.SSO_Domain != ref) return callback('来源页错误，请求域不匹配');
                                return callback('禁止登录，请联系管理员');
                            }
                            callback('');
                        } else {
                            //console.error(req.data.exception);
                            throw req.config.way + ' ' + req.data.message;
                        }
                    }).catch(err => callback('登录接口异常，可能是APPID错误导致未能查询到登录接口，也可能是接口被管理员禁用。'))
                        .finally(() => th.loadstate.init = false);

                },
                //获取来源页域名
                getreferrer: function () {
                    var ref = document.referrer;
                    if (ref == '') return ref;
                    ref = ref.indexOf('http://') > -1 ? ref.replace('http://', '') : ref;
                    ref = ref.indexOf('https://') > -1 ? ref.replace('https://', '') : ref;
                    //ref = ref.indexOf(':') > -1 ? ref.substring(0, ref.indexOf(':')) : ref;
                    ref = ref.indexOf('?') > -1 ? ref.substring(0, ref.indexOf('?')) : ref;
                    ref = ref.indexOf('/') > -1 ? ref.substring(0, ref.indexOf('/')) : ref;
                    ref = ref.indexOf('#') > -1 ? ref.substring(0, ref.indexOf('#')) : ref;
                    return ref.toLowerCase();
                },
                //登录
                tologin: function (event) {
                    if (!event.isTrusted) return;
                    var th = this;
                    th.loadstate.login = true;
                    $api.post('Sso/Login', { 'appid': th.appid, 'user': th.user, 'name': th.name, 'sort': th.sort, 'nonce': th.interface.SSO_Nonce })
                        .then(function (req) {
                            if (req.data.success) {                               
                                //登录成功
                                var result = req.data.result;
                                //return;
                                th.$refs['login'].success(result, 'web端', th.referrer, '');
                                //console.error(result);
                            } else {
                                //console.error(req.data.exception);
                                throw req.config.way + ' ' + req.data.message;
                            }
                        }).catch(err => {
                            if (err.indexOf(' ') > -1) err = err.substring(err.indexOf(' '));
                            th.errmsg.login = err;
                            console.error(err);
                        }).finally(() => th.loadstate.login = false);
                },
                //登录成功后的事件,acc:当前登录的账户对象
                successful: function (acc) {
                    var th = this;
                    //跳转到指定页面
                    window.setTimeout(function () {
                        var gourl = th.goto == '' ? '/' : th.goto;
                        window.location.href = gourl;
                    }, 500);
                }
            }
        });

    });
