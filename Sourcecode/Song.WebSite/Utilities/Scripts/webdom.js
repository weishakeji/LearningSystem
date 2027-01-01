/*!
 * 主 题：一个简化版的Jquery
 * 说 明：
 * 1、类似JQuery，主要为了方便操作DOM;
 * 2、满足大多数DOM操作，不兼容IE678;
 * 3、另外写了动态加载css和js的方法，在最后面
 *
 * 作 者：微厦科技_宋雷鸣_10522779@qq.com
 * 开发时间: 2020年1月1日
 * 最后修订：2023年12月1日
 * github开源地址:https://gitee.com/weishakeji/LearningSystem
 */
(function () {
    //html节点查询，类似jquery
    var webdom = function (query, context) {
        return new webdom.init(query, context);
    };
    webdom.version = function () {
        var template = webdom('meta[build-number]');
        if (template.length < 1) return null;
        return template.attr("build-number");
    };
    webdom.init = function (query, context) {
        var nodes = [];
        if (typeof (query) == 'string') nodes = (context || document).querySelectorAll(query);
        if (query instanceof Node) nodes[0] = query;
        if (query instanceof NodeList || query instanceof Array) nodes = query;
        //查询结果附加到对象自身
        this.length = nodes.length;
        for (var i = 0; i < this.length; i++) this[i] = nodes[i];
        this.typeof = 'webui.element';
        return this;
    };
    var fn = webdom.init.prototype;
    //遍历节点元素，并执行fun函数
    //ret:默认返回自身对象，如果ret有值，则返回fun函的执行结果
    fn.each = function (fun, ret) {
        var results = [],
            res;
        for (var i = 0; i < this.length; i++) {
            res = fun.call(this[i], i);
            //实现continue和break方法
            if (typeof (res) == 'boolean') {
                results.push(res);
                if (res) continue;
                if (!res) break;
            }
            if (res instanceof NodeList || res instanceof Array) {
                for (var j = 0; j < res.length; j++) {
                    if (res[j] instanceof Node) {
                        if (res[j].nodeType == 1) results.push(res[j])
                    } else {
                        results.push(res[j]);
                    }
                }
            } else {
                switch (typeof (res)) {
                    case 'string':
                        results.push(res.replace(/^\s*|\s*$/g, ""));
                        break;
                    case 'boolean':
                    case 'number':
                        results.push(res);
                        break;
                    default:
                        if (res instanceof Node) {
                            if (res.nodeType && res.nodeType == 1)
                                results.push(res);
                        } else {
                            results.push(res);
                        }
                        break;
                }
            }
        }
        if (ret) {
            if (results instanceof NodeList || results instanceof Array)
                return results.length == 1 ? results[0] : results;
        }
        return this;
    };
    fn.find = function (query) {
        var nodes = [];
        var res = this.each(function () {
            return this.querySelectorAll(query);
        }, 1);
        if (res instanceof Array) {
            for (var i = 0; i < res.length; i++)
                nodes.push(res[i]);
        } else nodes = res;
        return new webdom(nodes);
    };
    //获取第n个元素,如果为负，则倒序取，例如-1为最后一个
    fn.get = function (index) {
        if (arguments.length < 1 || index == 0 || typeof index !== 'number') return this;
        //if (this.length < Math.abs(index)) throw 'webdom.get error : index greater than length';
        if (this.length < Math.abs(index)) return null;
        return index > 0 ? new webdom(this[index - 1]) : new webdom(this[this.length - Math.abs(index)]);
    };
    fn.first = function () {
        return this.length > 0 ? this.get(1) : null;
    };
    fn.last = function () {
        return this.length > 0 ? this.get(-1) : null;
    };
    fn.parent = function () {
        var nodes = this.each(function () {
            var p = this.parentNode;
            while (p.nodeType != 1) p = p.previousSibling;
            return p;
        }, 1);
        return new webdom(nodes);
    };
    fn.next = function () {
        var nodes = this.each(function () {
            var cur = this.nextSibling;
            if (cur == null) return cur;
            while (cur.nodeType != 1) cur = cur.nextSibling;
            return cur;
        }, 1);
        return new webdom(nodes);
    };
    fn.prev = function () {
        var nodes = this.each(function () {
            var p = this.previousSibling;
            if (p == null) return p;
            while (p.nodeType != 1) p = p.previousSibling;
            return p;
        }, 1);
        return new webdom(nodes);
    };
    fn.siblings = function (query) {
        return this.parent().childs(query);
    };
    fn.childs = function (query) {
        var nodes = this.each(function () {
            if (query == null) return this.childNodes;
            var chs = this.childNodes
            var tm = new Array();
            for (var i = 0; i < chs.length; i++) {
                if (chs[i].tagName.toLowerCase() == query.toLowerCase())
                    tm.push(chs[i]);
            }
            return tm;
        }, 1);
        return new webdom(nodes);
    }
    fn.hide = function () {
        return this.each(function () {
            this.style.display = "none";
        });
    };
    fn.show = function (display) {
        if (display == null) display = 'block';
        return this.each(function () {
            if (this.style.display === 'none') {
                this.style.removeProperty('display');
            }
        });
    };
    fn.toggle = function () {
        this.each(function () {
            var styles = document.defaultView.getComputedStyle(this, null);
            var display = styles.getPropertyValue('display');
            this.style.setProperty('display', display == 'none' ? 'block' : 'none', 'important');
            //this.css('display',display=='' ? 'none' : '','important');
        });
    };
    fn.text = function (str) {
        if (str != undefined) {
            return this.each(function () {
                this.innerText = str;
            });
        } else {
            return this.each(function () {
                var text = this.innerText ? this.innerText : this.textContent;
                if (text == null || text == "") return "";
                return text.replace(/(^\s*)|(\s*$)/g, "");
            }, 1);
        }
    };
    fn.html = function (str) {
        return this.each(function () {
            return str !== undefined ? this.innerHTML = str : this.innerHTML;
        }, str === undefined ? 1 : undefined);
    };
    fn.outHtml = function (str) {
        return this.each(function () {
            return str !== undefined ? this.outerHTML = str : this.outerHTML;
        }, str === undefined ? 1 : undefined);
    };
    fn.val = function (str) {
        if (str != undefined) {
            return this.each(function () {
                this.value = str;
            });
        } else {
            return this.each(function () {
                if (this.getAttribute('type') == 'checkbox') return this.checked;
                if (this.getAttribute('type') == 'radio') return this.checked;
                return this.value;
            }, 1);
        }
    };
    //设置焦点
    fn.focus = function () {
        this.each(function () {
            return this.focus();
        });
        return this;
    };
    //设置元素平滑效果
    fn.smooth = function (smooth) {
        smooth = smooth == null ? true : smooth;
        return this.each(function () {
            if (smooth) this.style.setProperty('transition', 'width 0.3s,height 0.3s,left 0.3s,top 0.3s');
            else this.style.setProperty('transition', '');
        });
    };
    //设置或获取属性
    //arguments:
    fn.attr = function () {
        var len = arguments.length;
        if (len < 1) return this;
        //如果只有一个参数
        if (len == 1) {
            var key = arguments[0];
            if (typeof (key) == 'string') {
                return this.each(function (index) {
                    return this.getAttribute(key);
                }, 1);
            }
            //批量设置属性
            if (typeof (key) == 'object') {
                for (var k in key) this.attr(k, key[k]);
                return this;
            }
        }
        //两个参数，则一个为key，一个为value
        if (len >= 2) {
            var key = arguments[0];
            var val = arguments[1];
            return this.each(function (index) {
                this.setAttribute(key, val);
            });
        }
    }
    //移除属性
    fn.removeAttr = function (key) {
        return this.each(function () {
            this.removeAttribute(key);
        });
    };
    //设置css样式
    fn.css = function (key, value, important) {
        if (typeof (key) == 'object') {
            for (var k in key) this.css(k, key[k]);
            return this;
        }
        if (value != undefined) {
            return this.each(function () {
                this.style.setProperty(key, value, important ? 'important' : '');
            });
        } else {
            return this.each(function () {
                var styles = document.defaultView.getComputedStyle(this, null);
                return styles.getPropertyValue(key);
            }, 1);
        }
    };
    fn.hasClass = function (str) {
        return this.each(function () {
            return this.classList.contains(str);
        }, 1);
    };
    fn.addClass = function (str) {
        return this.each(function () {
            return this.classList.add(str);
        });
    };
    fn.removeClass = function (str) {
        return this.each(function () {
            return this.classList.remove(str);
        });
    };
    fn.remove = function () {
        return this.each(function () {
            if (this.remove) this.remove();
            if (this.removeNode) this.removeNode(true);
        });
    };
    //设置或读取层深，即z-index的值
    fn.level = function (num) {
        if (arguments.length < 1) {
            var res = this.each(function () {
                return this.style.getPropertyValue("z-Index");
            }, 1);
            if (typeof (res) == 'string') return res == '' ? 0 : parseInt(res);
            var l = 0;
            for (var i = 0; i < res.length; i++) {
                var n = parseInt(res[i]);
                if (n > l) l = n;
            }
            return l;
        } else {
            this.css("z-Index", num);
        }
        return this;
    };
    fn.width = function (num) {
        if (arguments.length < 1) {
            var ele = this[0] ? this[0] : null;
            if (ele == null) return 0;
            var styles = document.defaultView.getComputedStyle(ele, null);
            var width = ele.offsetWidth;
            var attr = ['border-left-width', 'border-right-width', 'padding-left', 'padding-right'];
            for (let i = 0; i < attr.length; i++)
                width -= parseFloat(styles.getPropertyValue(attr[i]));
            return width;
        } else {
            if (typeof arguments[0] == 'number')
                return this.css('width', arguments[0] + 'px');
            if (typeof arguments[0] == 'string')
                return this.css('width', arguments[0]);
        }
    };
    fn.height = function (num) {
        if (arguments.length < 1) {
            var ele = this[0] ? this[0] : null;
            if (ele == null) return 0;
            var styles = document.defaultView.getComputedStyle(ele, null);
            var height = ele.offsetHeight;
            var attr = ['border-top-width', 'border-bottom-width', 'padding-top', 'padding-bottom'];
            for (let i = 0; i < attr.length; i++)
                height -= parseFloat(styles.getPropertyValue(attr[i]));
            return height;
        } else {
            if (typeof arguments[0] == 'number')
                return this.css('height', arguments[0] + 'px');
            if (typeof arguments[0] == 'string')
                return this.css('height', arguments[0]);
        }
    };
    fn.left = function (num) {
        if (arguments.length < 1) {
            var offset = this.offset();
            return offset.length ? offset[0].left : offset.left;
        } else {
            if (typeof arguments[0] == 'number')
                return this.css('left', arguments[0] + 'px');
        }
    };
    fn.top = function (num) {
        if (arguments.length < 1) {
            var offset = this.offset();
            return offset.length ? offset[0].top : offset.top;
        } else {
            if (typeof arguments[0] == 'number')
                return this.css('top', arguments[0] + 'px');
        }
    };
    //获取元素的坐标
    fn.offset = function () {
        var offset = {
            top: 0,
            left: 0
        };
        if (this.length < 1) return offset;
        var node = this[0];
        // 当前为IE11以下, 直接返回{top: 0, left: 0}
        if (!node.getClientRects().length) return offset;
        // 当前DOM节点的 display === 'node' 时, 直接返回{top: 0, left: 0}
        if (window.getComputedStyle(node)['display'] === 'none') return offset;
        // Element.getBoundingClientRect()方法返回元素的大小及其相对于视口的位置。
        // 返回值包含了一组用于描述边框的只读属性——left、top、right和bottom，单位为像素。除了 width 和 height 外的属性都是相对于视窗的左上角位置而言的。
        // 返回如{top: 8, right: 1432, bottom: 548, left: 8, width: 1424…}
        offset = node.getBoundingClientRect();
        var docElement = node.ownerDocument.documentElement;
        return {
            top: offset.top + window.pageYOffset - docElement.clientTop,
            left: offset.left + window.pageXOffset - docElement.clientLeft,
            width: this.width(),
            height: this.height()
        };
    };
    //追加一个子节点，返回自身对象
    fn.append = function (ele) {
        if (typeof (ele) == 'string') {
            return this.append(document.createElement(ele));
        }
        if (webdom.isdom(ele)) {
            return this.each(function () {
                for (var i = 0; i < ele.length; i++)
                    this.appendChild(webdom.clone(ele[i]));
            });
        }
        if (ele instanceof Node) {
            return this.each(function () {
                this.appendChild(ele);
            });
        }
    };
    //添加了一个子节点，返回子节点对象
    fn.add = function (ele) {
        if (typeof (ele) == 'string') {
            if (this.length == 1) return this.add(document.createElement(ele));
            if (this.length > 1) {
                var res = this.each(function () {
                    return this.appendChild(document.createElement(ele));
                }, 1);
                return webdom(res)
            }
        }
        if (webdom.isdom(ele)) {
            var nodes = this.each(function () {
                var chils = [];
                for (var i = 0; i < ele.length; i++)
                    chils.push(this.appendChild(webdom.clone(ele[i])));
                return chils;
            }, 1);
            return webdom(nodes);
        }
        if (ele instanceof Node) {
            return webdom(this.each(function () {
                this.appendChild(ele);
                return ele;
            }, 1));
        }
    };
    //合并两个对象，返回新对象
    fn.merge = function (obj) {
        var arr = new Array();
        this.each(function () {
            arr.push(this);
        });
        if (obj instanceof Node) {
            arr.push(obj);
        } else {
            if (webdom.isdom(obj)) {
                obj.each(function (index) {
                    arr.push(this);
                });
            }
        }
        return new webdom(arr);
    }
    //绑定事件
    fn.bind = function (events, func, useCapture) {
        var arr = events.split(',');
        for (var i = 0; i < arr.length; i++) {
            var event = arr[i];
            this.each(function () {
                this.addEventListener(event, func, useCapture);
                if (event == 'click') {
                    var iframe = this.querySelector('iframe');
                    if (iframe) {
                        webdom.IframeOnClick.track(iframe, function (sender, boxid) {
                            sender.click();
                        });
                    }
                }
            });
        }
        return this;
    };
    //触发事件
    fn.trigger = function (events) {
        var arr = events.split(',');
        for (var i = 0; i < arr.length; i++) {
            var event = arr[i];
            this.each(function () {
                var eObj = document.createEvent('HTMLEvents');
                eObj.initEvent(event, true, false);
                this.dispatchEvent(eObj);
            });
        }
        return this;
    };
    //若含有参数就注册事件，无参数就触发事件
    fn.click = function (f) {
        if (typeof (f) == "function") {
            this.bind('click', f, true);
        } else {
            this.trigger('click');
        }
    };
    fn.dblclick = function (f) {
        if (typeof (f) == "function") {
            this.bind('dblclick', f, true);
        } else {
            this.trigger('dblclick');
        }
        return this;
    };
    fn.mousedown = function (f) {
        if (typeof (f) == "function") {
            this.bind('mousedown', f, true);
        } else {
            this.trigger('mousedown');
        }
        return this;
    };
    /*
    静态方法
    */
    //当前页面的高度
    webdom.height = function (win) {
        win = win || window;
        const viewport = document.documentElement.clientHeight;
        let height = viewport <= 0 ? win.innerHeight : viewport;
        if (height <= 0) {
            if (win.parent != window.self)
                height = webdom.height(win.parent);
        }
        return height;
    };
    //当前页面的度度
    webdom.width = function (win) {
        win = win || window;
        const viewport = document.documentElement.clientWidth;
        let width = viewport <= 0 ? window.innerWidth : viewport;
        if (width <= 0) {
            if (win.parent != window.self)
                width = webdom.width(win.parent);
        }
        return width;
    };
    //是否是webdom对象
    webdom.isdom = function (obj) {
        return typeof (obj) == 'object' && obj.typeof == 'webui.element';
    };
    //去除两端空格
    webdom.trim = str => str.replace(/^\s*|\s*$/g, '').replace(/^\n+|\n+$/g, "");
    //当前页面的文件名，不包括路径和后缀名
    webdom.file = function () {
        var href = window.location.href;
        if (href.substring(href.length - 1) == '/') href = href.substring(0, href.length - 1);
        if (href.indexOf('?') > 0) href = href.substring(0, href.lastIndexOf('?'));
        if (href.indexOf('#') > 0) href = href.substring(0, href.lastIndexOf('#'));
        if (href.indexOf('/') > 0) href = href.substring(href.lastIndexOf('/') + 1);
        if (href.indexOf('.') > 0) href = href.substring(0, href.lastIndexOf('.'));
        return href;
    };
    //克隆对象
    webdom.clone = function (obj) {
        if (typeof obj == "object") {
            if (obj == null) return null;
            if (webdom.isdom(obj)) {
                var t = [];
                for (var i = 0; i < obj.length; i++)
                    t.push(obj[i]);
                return webdom(t);
            } else {
                if (obj instanceof Array) {
                    var t = [];
                    for (var i = 0, len = obj.length; i < len; i++)
                        t.push(webdom.clone(obj[i]));
                    return t;
                } else {
                    if (obj instanceof Node) {
                        return obj.cloneNode(true);
                    } else {
                        var t = {};
                        for (var j in obj)
                            t[j] = webdom.clone(obj[j]);
                        return t;
                    }
                }
            }
        }
        return obj;
    };
    webdom.ajax = function (options) {
        function empty() { }

        function obj2Url(obj) {
            var arr = [];
            for (var i in obj) {
                arr.push(encodeURI(i) + '=' + encodeURI(obj[i]));
            }
            return arr.join('&').replace(/%20/g, '+');
        }
        var opt = {
            url: '', //请求地址
            sync: true, //true，异步 | false　同步，会锁死浏览器，并且open方法会报浏览器警告
            method: 'GET', //提交方法
            data: null, //提交数据
            dataType: 'json', //返回数据类型
            username: null, //账号
            password: null, //密码
            success: empty, //成功返回回调
            error: empty, //错误信息回调
            timeout: 10000 //请求超时ms
        };
        for (var t in options) opt[t] = options[t];
        //Object.assign(opt, options); //直接合并对象,opt已有属性将会被options替换
        var abortTimeout = null;
        var xhr = new XMLHttpRequest();
        xhr.onreadystatechange = function () {
            if (xhr.readyState == 4) {
                xhr.onreadystatechange = empty;
                clearTimeout(abortTimeout);
                if ((xhr.status >= 200 && xhr.status < 300) || xhr.status == 304) {
                    var result = xhr.responseText;
                    try {
                        if (opt.dataType == 'json') {
                            result = result.replace(' ', '') == '' ? null : JSON.parse(result);
                        }
                    } catch (e) {
                        opt.error(e, xhr);
                        xhr.abort();
                    }
                    opt.success(result, xhr);
                } else if (0 == xhr.status) {
                    opt.error("跨域请求失败", xhr);
                } else {
                    opt.error(xhr.statusText, xhr);
                }
            }
        };
        var data = opt.data ? obj2Url(opt.data) : opt.data;
        opt.method = opt.method.toUpperCase();
        if (opt.method == 'GET') {
            opt.url += (opt.url.indexOf('?') == -1 ? '?' : '&') + data;
        }
        xhr.open(opt.method, opt.url, opt.sync, opt.username, opt.password);
        if (opt.method == 'POST') {
            xhr.setRequestHeader('Content-type', 'application/x-www-form-urlencoded');
        }
        if (opt.timeout > 0) {
            abortTimeout = setTimeout(function () {
                xhr.onreadystatechange = empty;
                xhr.abort();
                opt.error('网络请求超时', xhr);
            }, opt.timeout);
        }
        xhr.send(data);
    };
    webdom.get = function (url, func) {
        var opt = {
            url: url,
            success: func
        };
        this.ajax(opt);
    };
    //鼠标的坐标值
    webdom.mouse = function (e) {
        var x = 0,
            y = 0;
        var e = e || window.event;
        if (e.pageX || e.pageY) {
            x = e.pageX;
            y = e.pageY;
        } else if (e.clientX || e.clientY) {
            x = e.clientX;
            y = e.clientY;
        } else if (e.touches[0]) {
            x = e.touches[0].clientX;
            y = e.touches[0].clientY;
        }
        return {
            'x': x,
            'y': y
        };
    };
    //是否是手机端
    webdom.ismobi = function () {
        var regex_match = /(nokia|iphone|android|motorola|^mot-|softbank|foma|docomo|kddi|up.browser|up.link|htc|dopod|blazer|netfront|helio|hosin|huawei|novarra|CoolPad|webos|techfaith|palmsource|blackberry|alcatel|amoi|ktouch|nexian|samsung|^sam-|s[cg]h|^lge|ericsson|philips|sagem|wellcom|bunjalloo|maui|symbian|smartphone|midp|wap|phone|windows ce|iemobile|^spice|^bird|^zte-|longcos|pantech|gionee|^sie-|portalmmm|jigs browser|hiptop|^benq|haier|^lct|operas*mobi|opera*mini|320x320|240x320|176x220)/i;
        var u = navigator.userAgent;
        if (null == u) return true;
        return regex_match.exec(u) != null;
    };
    //是否是平板
    webdom.ispad = function () {
        var regex_match = /(ipad|Android.*Tablet)/i;
        var u = navigator.userAgent;
        if (null == u) return true;
        return regex_match.exec(u) != null;
    };
    //网页是否处于微信内置浏览器
    webdom.isWeixin = function () {
        var ua = window.navigator.userAgent.toLowerCase();
        return ua.match(/MicroMessenger/i) == 'micromessenger';
    };
    //网页是否处于微信小程序内置浏览器
    webdom.isWeixinApp = function () {
        var ua = window.navigator.userAgent.toLowerCase();
        return ua.match(/miniProgram/i) == 'miniprogram';
    };
    //是否存处于本机
    webdom.isLocalhost = function () {
        // 检查是否在浏览器环境中
        if (typeof window === 'undefined') return false;
        return (
            window.location.hostname === 'localhost' ||
            window.location.hostname === '127.0.0.1' ||
            // IPv6的本地地址
            window.location.hostname === '[::1]' ||
            // 或者检查是否以.localhost结尾 (开发时常用)
            window.location.hostname.endsWith('.localhost')
        );
    };
    //当click事件时，如果有iframe时，添加iframe的点击事件
    webdom.IframeOnClick = {
        resolution: 10,
        iframes: [],
        interval: null,
        Iframe: function () {
            this.element = arguments[0];
            this.cb = arguments[1];
            this.hasTracked = false;
        },
        track: function (element, cb) {
            this.iframes.push(new this.Iframe(element, cb));
            if (!this.interval) {
                var _this = this;
                this.interval = setInterval(function () {
                    _this.checkClick();
                }, this.resolution);
            }
        },
        checkClick: function () {
            if (document.activeElement) {
                var activeElement = document.activeElement;
                for (var i in this.iframes) {
                    var iframe = this.iframes[i];
                    if (!(iframe && iframe.element)) continue;
                    var name = iframe.element.getAttribute('name');
                    var pagebox = document.querySelector('.pagebox[boxid=\'' + name + '\']');
                    if (activeElement === this.iframes[i].element) { // user is in this Iframe  
                        if (this.iframes[i].hasTracked == false) {
                            this.iframes[i].cb.apply(window, [pagebox, name]);
                            this.iframes[i].hasTracked = true;
                        }
                    } else {
                        this.iframes[i].hasTracked = false;
                    }
                }
            }
        }
    };
    webdom.ready = (function () {
        var funcs = [], ready = false;
        function handler() {
            if (ready) return;
            ready = true;
            funcs.forEach(function (fn) { fn.call(document); });
            funcs = null;
        }
        if (document.readyState === 'loading')
            document.addEventListener('DOMContentLoaded', handler, false);
        else handler();
        return function whenReady(fn) {
            ready ? fn.call(document) : funcs.push(fn);
        };
    })();
    //加载css或js文件，并加调
    webdom.load = {
        css: function (src, callback, tagName) {
            webdom.load.arraySync(function (one, i, c) {
                //判断css文件是否存在，如果存在则不加载，主要用于组件的css加载
                const exist = Array.from(document.querySelectorAll("link[type='text/css']")).some(link => {
                    const href = link.getAttribute('href');
                    return href && one.toLowerCase() === href.split('?')[0].toLowerCase();
                });
                if (exist) return c(0, { i: i, v: {} });
                let cur_script = document.createElement("link");
                cur_script.type = 'text/css';
                cur_script.rel = "stylesheet";
                if (!webdom.isLocalhost() && !webdom.iscache()) one += (one.indexOf('?') > -1 ? '&' : '?') + 'gettimer=' + new Date().getTime();
                else if (webdom.version()) one += (one.indexOf('?') > -1 ? '&' : '?') + 'ver=' + webdom.version();
                cur_script.href = one;
                if (tagName != null)
                    cur_script.setAttribute('tag', tagName);
                cur_script.addEventListener('load', () => c(0, { i: i, v: {} }), false);
                document.head.appendChild(cur_script)
            }, src, function (err, r) {
                //全部加载完成后执行的回调函数
                if (err) {
                    alert(err.message);
                } else {
                    if (callback != null) callback();
                }
            });
        },
        js: function (src, callback, tagName) {
            webdom.load.arraySync(function (one, i, c) {
                //判断js文件是否存在，如果存在则不加载
                const exist = Array.from(document.querySelectorAll("script")).some(script => {
                    const src = script.getAttribute('src');
                    return src && one.toLowerCase() === src.split('?')[0].toLowerCase();
                });
                if (exist) return c(0, { i: i, v: {} });
                var cur_script = document.createElement("script");
                cur_script.type = 'text/javascript';
                if (!webdom.isLocalhost() && !webdom.iscache()) one += (one.indexOf('?') > -1 ? '&' : '?') + 'gettimer=' + new Date().getTime();
                else if (webdom.version()) one += (one.indexOf('?') > -1 ? '&' : '?') + 'ver=' + webdom.version();
                cur_script.src = one;
                if (tagName != null) cur_script.setAttribute('tag', tagName);
                cur_script.addEventListener('load', () => c(0, { i: i, v: {} }), false);
                document.head.appendChild(cur_script);
            }, src, function (err, r) {
                //全部加载完成后执行的回调函数
                if (err) {
                    alert(err.message);
                } else {
                    if (callback != null) callback();
                }
            });
        },
        //处理异步，不用promise的方案
        //arr:要加载对象的url，数组类型
        //callback:全部加载完成后执行的回调函数
        arraySync: function (bsFunc, arr, callback) {
            if (arr == null || !(arr instanceof Array)) arr = [arr];    //
            if (arr.length == 0 || (arr.length == 1 && arr[0] == null)) return callback(0, []);
            var sendErr = false;
            var finishNum = arr.length;
            var result = [];
            var args = [0, 0];
            for (let i = 2; i < arguments.length - 1; ++i)
                args.push(arguments[i]);
            args.push(function (err, r) {
                if (err) {
                    if (!sendErr) {
                        sendErr = true;
                        callback(err);
                    }
                    return;
                }
                --finishNum;
                result[r.i] = r.v;
                if (finishNum == 0) callback(0, result);
            });
            for (let i = 0; i < arr.length; ++i) {
                [args[0], args[1]] = [arr[i], i];
                bsFunc.apply(null, args);
            }
        }
    };
    //项目路径，此为模版库的路径
    webdom.path = function () {
        let template = webdom('meta[template]');
        return template.attr("path");
    };
    //模版文件的路径
    webdom.pagepath = function () {
        let view = webdom('meta[view]');
        let page = view.attr("page");
        return page.substring(0, page.lastIndexOf("/") + 1);
    };
    //模板是否启用缓存
    webdom.iscache = function () {
        let template = webdom('meta[template]');
        let iscache = template.attr("cache");
        return iscache == 'true';
    };
    //页面路由，和地址栏Url有一定区别
    webdom.route = function () {
        let template = webdom('meta[view]');
        return template.attr("route");
    };
    //页面路由的路径（不包括当前页面）
    webdom.routepath = function () {
        let route = this.route();
        if (route.indexOf('/') > -1) route = route.substring(0, route.lastIndexOf('/') + 1);
        return route;
    };
    //设备名称
    webdom.device = function () {
        let template = webdom('meta[device]');
        return template.attr("device");
    };
    //核心库的js文件
    webdom.corejsfile = function () {
        //要加载的js 
        let arr = ['vue.min', 'polyfill.min', 'axios_min',
            'api',      //axios封装
            'utils',    //工具类
            'position'  //获取GPS定位数据
        ];
        for (let t in arr) arr[t] = '/Utilities/Scripts/' + arr[t] + '.js';
        return arr;
    };
    //加载核心库的javascript文件
    //func:加载完成后的方法
    webdom.corejs = function (func, jsfile) {
        let arr = this.corejsfile();
        //附加js文件
        if (jsfile != null) {
            if (jsfile instanceof Array) arr = arr.concat(jsfile);
            else arr.push(jsfile);
        }
        //获取平台信息，其中包括接口签名信息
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
            window.__platinfo_timer = setInterval(refresh, intervalMs * 1000);
        };
        //获取当前机构以及一些基础信息
        webdom.load.js(arr, function () {
            $api.bat(
                $api.cache('Platform/PlatInfo:60'),
                $api.get('Organization/Current'),
                $api.cache('Question/Types:99999')      // 试题类型
            ).then(([p, o, q]) => {
                window.platinfo = p.data.result;
                window.org = o.data.result;
                window.config = $api.organ(window.org).config;
                document.title += ' - ' + window.org.Org_PlatformName;
                // 试题类型
                window.questypes = q.data.result;

            }).catch(err => console.error(err))
                .finally(() => {
                    if (func != null) func(window.org, window.config, window.platinfo, window.questypes);
                    window.$start_platinfo_refresh(50 * 60);
                });

        });
    };
    //加载组件，例如vue组件
    //func:加载完成后的方法
    webdom.componentjs = function (jsfile, func) {
        if (jsfile != null) {
            //如果引用的js不是绝对路径，则默认取当前默认库的根路径
            for (var i = 0; i < jsfile.length; i++) {
                if (jsfile[i].substring(0, 1) == "/") continue;
                if (jsfile[i].length >= 7 && jsfile[i].substring(0, 7).toLowerCase() == "http://") continue;
                if (jsfile[i].length >= 8 && jsfile[i].substring(0, 8).toLowerCase() == "https://") continue;
                jsfile[i] = $dom.pagepath() + jsfile[i];
            }
            //加载组件的css文件
            let cssfile = [];
            for (let i = 0; i < jsfile.length; i++) {
                const element = jsfile[i];
                if (element.toLowerCase().indexOf('components') > -1) {
                    let file = element.split('/').pop().replace(/\.[^.]*$/, '');
                    let path = element.split('/').slice(0, -1).join('/');
                    let css = path + '/Styles/' + file + '.css';
                    cssfile.push(css);
                }
            }
            window.$dom.load.js(jsfile, func);
            setTimeout(() => { window.$dom.load.css(cssfile); }, 0);
        } else if (func != null) func();
    };
    //加载自身相关的js或css  
    webdom.selfresource = async function () {
        //head 标签有resource属性,则加载自身相关的css和js
        if (webdom('head[resource]').length > 0) {
            var view = webdom('meta[view]');
            if (view != null && view.length > 0) {
                var file = view.attr("view");
                if (file.indexOf('/') > -1) file = file.substring(file.lastIndexOf('/'));
                setTimeout(() => {
                    webdom.load.css([webdom.pagepath() + 'styles/' + file + '.css']);
                    webdom.load.js([webdom.pagepath() + 'Scripts/' + file + '.js']);
                }, 0);
            } else {
                let file = window.location.pathname;
                if (file.indexOf('/') > -1) file = file.substring(file.lastIndexOf('/') + 1);
                if (file.indexOf('.') > -1) file = file.substring(0, file.lastIndexOf('.'));
                setTimeout(() => {
                    webdom.load.css(['styles/' + file + '.css']);
                    webdom.load.js(['Scripts/' + file + '.js']);
                }, 0);
            }
        }
        //禁用鼠标右键菜单
        if (webdom('head[disabledmenu]').length > 0) {
            document.addEventListener('contextmenu', e => e.preventDefault());
            webdom('body').attr('oncontextmenu', 'return false');
        }
        //禁用文本选择
        if (webdom('head[disabledselect]').length > 0) {
            document.addEventListener('selectstart', e => e.preventDefault());
        }
        //禁用复制
        if (webdom('head[disabledcopy]').length > 0) {
            document.addEventListener('copy', e => e.preventDefault());
            document.addEventListener('cut', e => e.preventDefault());
        }
    };
    //创建全局对象，方便调用
    window.$dom = webdom;
})();
