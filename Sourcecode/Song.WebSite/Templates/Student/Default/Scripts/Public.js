(function () {
    setTimeout(() => {
        window.$dom.load.css([
            '/Utilities/ElementUi/index.css',
            '/Utilities/styles/public.css',
            $dom.path() + 'styles/public.css',
            //$dom.path() + 'styles/dropmenu.css',
            '/Utilities/Fonts/icon.css',
            '/Utilities/Fonts/SvgIcons/svg.css',
        ], $dom.selfresource);
    }, 0);
    //加载相关组件
    window.$components = function (jsfile, f) {
        var arr2 = new Array();
        //加载ElementUI
        arr2.push('/Utilities/ElementUi/index.js');
        //编辑器
        arr2.push('/Utilities/TinyMCE/tinymce.js');
        arr2.push('/Utilities/TinyMCE/tinymce.vue.js');
        //加载Sortable拖动
        arr2.push('/Utilities/Scripts/Sortable.min.js');
        arr2.push('/Utilities/Scripts/vuedraggable.min.js');
        //mathjax，解析latex公式
        arr2.push('/Utilities/MathJax/tex-mml-chtml.js');
        arr2.push('/Utilities/MathJax/globalVariable.js');
        arr2 = arr2.concat(jsfile);
        window.$dom.componentjs(arr2, f);
    };
    window.$customize_componentjs = function (jsfile) {
        let arr = [];
        let webpath = $dom.path();    //
        //加载相关组件；图标、上传组件，头像组件
        var comp = ['icons', 'upload-img', 'upload-file', 'avatar', 'btngroup'];
        for (var c in comp) arr.push('/Utilities/Components/' + comp[c] + '.js');
        //查询面板与控件面板
        arr.push('/Utilities/Components/query_panel.js');
        arr.push('/Utilities/Components/panel.js');
        //日期区间选择器
        arr.push('/Utilities/Components/date_range.js');
        return jsfile.concat(arr);
    };
    //加载组件所需的javascript文件
    $dom.ctrljs = function (f) {
        $dom.corejs(function () {
            var arr = ['ctrls', 'pagebox', 'treemenu', 'dropmenu', 'tabs', 'verticalbar', 'timer', 'skins', 'login'];
            for (var t in arr) arr[t] = '/Utilities/Panel/Scripts/' + arr[t] + '.js';
            window.$dom.load.js(arr, f);
        });
    };
    //加载必要的资源完成
    //f:加载完成要执行的方法
    //source:要加载的资源
    window.$ready = function (f, source) {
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
        //关闭按钮的事件
        window.closebtn_event_count = 100;
        window.closebtn_event = window.setInterval(function () {
            if (window.closebtn_event_count-- < 0) window.clearInterval(window.closebtn_event);
            let btns = $dom('button.el-button--close:not([event_close])');
            btns.each(function () {
                let btn = $dom(this);
                if (btn.attr('event_close') == null || btn.attr('event_close') == '') {
                    btn.attr('event_close', true);
                    btn.click(function () {
                        window.top.$pagebox.shut($dom.trim(window.name));
                    });
                }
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
                'myself': '/mobi/account/myself'        //个人中心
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
})();
