
$ready(['/Utilities/Scripts/qrcode.js'], function (org, cfg, plat, qtype) {
window.vapp = new Vue({
        el: '#vapp',
        data: {
            account: {},
            loading_init: true
        },
        mounted: function () {
            var th = this;
            th.loading_init = true;
            //当前登录学员
            $api.login.current('account', acc => {
                th.account = acc;
                th.$nextTick(function () {
                    th.buildQrcode();
                });
                th.loading_init = false;
            }, err => {
                console.error(err);
                th.loading_init = false;
            });
        },
        created: function () {

        },
        computed: {

        },
        watch: {
        },
        methods: {
            //生成分享链接
            shareurl: function () {
                var url = window.location.origin;
                url = $api.url.set(url, { 'sharekeyid': this.account.Ac_ID });
                return url;
            },
            //复制到粘贴板
            copytext: function (val, title) {
                this.copy(val, 'textarea').then(function (th) {
                    th.$message({
                        message: '复制 “' + title + '” 到粘贴板',
                        type: 'success'
                    });
                });
            },
            buildQrcode: function () {
                //生成课程二维码
                var url = this.shareurl();
                //未使用的，生成二维码
                new QRCode($dom("#qrcode")[0], {
                    text: url,
                    width: 150,
                    height: 150,
                    colorDark: "#000000",
                    colorLight: "#ffffff",
                    render: "img",
                    correctLevel: QRCode.CorrectLevel.H
                });
            }
        }
    });
});
