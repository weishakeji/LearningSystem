
(function () {
    setTimeout(() => {
        $dom.load.css([
            '/Utilities/Vant/Vant.css',
            '/Utilities/ElementUi/index.css',
            '/Utilities/styles/public.css',
            $dom.path() + 'styles/public.css',
            '/Utilities/Fonts/icon.css',
            '/Utilities/Fonts/SvgIcons/svg.css',
        ], $dom.selfresource);
    }, 0);
    //加载相关组件
    window.$components = function (jsfile, f) {
        var arr2 = [];
        //加载Vant
        arr2.push('/Utilities/Vant/vant.min.js');
        arr2.push('/Utilities/ElementUi/index.js');
        arr2 = arr2.concat(jsfile);
        window.$dom.componentjs(arr2, f);
    };
    window.$customize_componentjs = function (jsfile) {
        let arr = [];
         let webpath = $dom.path();    //
        return jsfile.concat(arr);
    };
    //加载必要的资源完成
    //f:加载完成要执行的方法
    //source:要加载的资源
    window.$ready = function (f, source) {
         //如果参数没有按顺序传，自动调整，例如原本第一个是方法，第二个是资源路径，调用时写反了也可以
        let func = null, jsfile = [], cssfile = [];
        for (const item of arguments) {
            if (typeof item === 'function') { func ||= item; continue; }
            for (const s of [].concat(item)) {
                if (typeof s !== 'string') continue;
                /\.js$/i.test(s) && jsfile.push(s);
                /\.css$/i.test(s) && cssfile.push(s);
            }
        }
        $dom.load.css(cssfile);        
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



//console.log(arr);
