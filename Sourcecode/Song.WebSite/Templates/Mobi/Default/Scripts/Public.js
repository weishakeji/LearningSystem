(function () {
    //加载主要的Css文件
    setTimeout(() => {
        window.$dom.load.css([
            '/Utilities/Vant/Vant.css',
            '/Utilities/styles/public.css',
            $dom.path() + 'styles/public.css',
            '/Utilities/Fonts/icon.css',
            '/Utilities/Fonts/SvgIcons/svg.css',
        ], $dom.selfresource);
    }, 0);
    //加载相关组件
    window.$components = function (jsfile, f) {
        var arr = [];
        //加载Vant
        arr.push('/Utilities/Vant/vant.min.js');
        arr = arr.concat(jsfile);
        //增加试题相关组件
        let arr2 = window.$quesjs();
        for (let i = 0; i < arr2.length; i++)
            arr.push(arr2[i]);
        window.$dom.componentjs(arr, f);
    };
    //试题所有的js
    window.$quesjs = function () {
        var arr = ['hammer.min', 'vue-touch'];
        for (var t in arr) arr[t] = '/Utilities/Scripts/' + arr[t] + '.js';
        //mathjax，解析latex公式
        arr.push('/Utilities/MathJax/globalVariable.js');
        arr.push('/Utilities/MathJax/tex-mml-chtml.js');
        return arr;
    };
    //一些自定义组件
    window.$customize_componentjs = function (jsfile) {
        let arr = [];
        let webpath = $dom.path();
        //
        arr.push(webpath + 'Components/footer_menu.js');
        arr.push(webpath + 'Components/aside_menu.js');
        //头像组件
        arr.push('/Utilities/Components/avatar.js');
        //通用组件，用于获取学员登录，机构信息等
        arr.push(webpath + 'Components/generic.js');
        //未登录的样式
        arr.push(webpath + 'Components/nologin.js');
        return jsfile.concat(arr);
    };
    //加载必要的资源完成
    //f:加载完成要执行的方法
    //source:要加载的资源
    window.$ready = function (f, source) {
        var route = $dom.route().toLowerCase();
        //如果设备不是手机端，转向web端页面
        if (!($dom.ismobi() || $dom.isWeixinApp() || $dom.ispad()) && route.indexOf('/mobi/') > -1) {
            var search = window.location.search;
            var href = route.replace('/mobi/', '/web/');
            var pathname = window.location.pathname;
            var dot = pathname.indexOf('.') > -1 ? pathname.substring(pathname.lastIndexOf('.')) : '';
            window.navigateTo(href + dot + search);
            return;
        }
        //如果参数没有按顺序传，自动调整，例如原本第一个是方法，第二个是资源路径，调用时写反了也可以
        var func = null, jsfile = [];
        for (let i = 0; i < arguments.length; i++) {
            if (arguments[i].constructor === Function) func = arguments[i];
            if (arguments[i] instanceof Array) {
                for (let j = 0; j < arguments[i].length; j++)
                    if (typeof arguments[i][j] === 'string') jsfile.push(arguments[i][j]);
            }
            if (typeof arguments[i] === 'string') jsfile.push(arguments[i]);
        }
        $dom.ready(function () {
            $dom.corejs(function () {
                let jsfilearr = window.$customize_componentjs(jsfile);
                window.$components(jsfilearr, function () {
                    window.$init_load(func);
                    window.$init_func();
                });
            });
        });
    };
    //加载完成后的初始化方法
    window.$init_func = function () {
        //设置ElementUI的一些参数
        Vue.prototype.$ELEMENT = { size: 'small', zIndex: 3000 };
        window.setTimeout(function () {
            //关闭按钮的事件
            $dom('button.el-button--close').click(function () {
                if (window.top.$pagebox) window.top.$pagebox.shut($dom.trim(window.name));
            });
        }, 300);
        //渲染函数的方法，需要vue对象中updated中引用this.$mathjax()              
        //elements可以是一个DOM节点的数组(注意getXXXsByYYY的结果是collection，必须手动转为数组才行)
        Vue.prototype.$mathjax = function (elements) {
            // 判断是否初始配置，若⽆则配置
            if (window.globalVariable.isMathjaxConfig)
                window.globalVariable.initMathjaxConfig();
            window.globalVariable.TypeSet(elements);
        };
        //全屏的预载效果
        Vue.prototype.$fulloading = function () {
            return this.$loading({
                lock: true,
                text: '正在处理...',
                spinner: 'el-icon-loading',
                background: 'rgba(255, 255, 255, 0.5)'
            });
        };
        //将查询结果高亮显示
        Vue.prototype.showsearch = function (txt, search) {
            if (txt == null || txt == '') return '';
            if (search == null || search == '') return txt;
            var regExp = new RegExp('(' + search + ')', 'ig');
            return txt.replace(regExp, function (match, p1) {
                return '<red>' + p1 + '</red>';
            });
        };
        //常用地址
        Vue.prototype.commonaddr = function (key) {
            var urls = {
                'signin': '/mobi/sign/in',      //登录地址
                'myself': '/mobi/account/index'        //个人中心
            };
            if (urls[key] == undefined) return '';
            return $api.url.set(urls[key], {
                'referrer': encodeURIComponent(location.href)
            });
        };

    };
   // 初始加载
    window.$init_load = async function (func) {
        try {
            const [platinfo, org, questypes] = await $api.bat(
                $api.cache('Platform/PlatInfo:60'),
                $api.get('Organization/Current'),
                $api.cache('Question/Types:99999')      // 试题类型
            );
            // 平台信息
            window.platinfo = platinfo.data.result;
            // 机构信息与机构配置
            window.org = org.data.result;
            window.config = $api.organ(window.org).config;
            document.title += ' - ' + window.org.Org_PlatformName;
            // 试题类型
            window.questypes = questypes.data.result;
        } catch (err) {
            console.error('[init_load] 初始化失败:', err);
        } finally {
            if (func != null) func(window.org, window.platinfo, window.config, window.questypes);
            //
            window.$start_platinfo_refresh(50);
        }
    };
    // 每 5 分钟刷新一次平台信息
    window.$start_platinfo_refresh = function (intervalMs = 5) {
        // 防止重复启动多个定时器
        if (window.__platinfo_timer) clearInterval(window.__platinfo_timer);
        const refresh = async () => {
            try {
                const platinfo = await $api.cache('Platform/PlatInfo:60');
                window.platinfo = platinfo.data.result;

            } catch (err) {
                console.error('[platinfo_refresh] 刷新失败:', err);
            }
        };
        window.__platinfo_timer = setInterval(refresh, intervalMs * 60 * 1000);
        return window.__platinfo_timer;
    };
    //重构一些方法
    //页面跳转
    window.navigateTo = function (url) {
        if (url == null || url == '' || window.location.href == url) return;
        //如果处在微信小程序中
        if ($dom.isWeixinApp()) {
            //alert(wx);
            //wx.navigateTo({ url: url });
            window.location.href = url;
        } else {
            window.location.href = url;
        }
    }
})();

