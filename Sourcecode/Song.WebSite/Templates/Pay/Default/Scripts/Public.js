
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
            $dom.corejs(function (org, config, platinfo, questypes) {
                let jsfilearr = window.$customize_componentjs(jsfile);
                window.$components(jsfilearr, function () {
                    window.$init_func();
                    if (func) func(org, config, platinfo, questypes);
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
})();



//console.log(arr);
