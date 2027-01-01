
$ready(function (org, cfg, plat, qtype) {
    window.vapp = new Vue({
        el: '#app',
        data: {
            //平台信息
            platinfo: {
                title: '',
                intro: ''
            },
            MultiOrgan: '1',
            loading: false,
            rules: {
                title: [{ required: true, message: '不得为空', trigger: 'blur' }]
            }
        },
        created: function () {
            var th = this;
            th.loading = true;
            $api.bat(
                $api.post('Platform/PlatInfo'),
                $api.get("Platform/MultiOrgan")
            ).then(([p, m]) => {
                if (p.data.success)
                    th.platinfo = p.data.result;
                if (m.data.success)
                    th.MultiOrgan = String(m.data.result);                
            }).catch(err => console.error(err))
                .finally(() => th.loading = false);

        },
        methods: {
            btnEnter: function (formName) {
                if (this.loading) return;
                var th=this;
                this.$refs[formName].validate((valid) => {
                    if (valid) {
                        var th = this;
                        th.loading = true;
                        $api.post('Platform/PlatInfoUpdate', this.platinfo).then(function (req) {
                            if (req.data.success) {
                                var result = req.data.result;                              
                                top.window.login.onlayout();
                                top.window.$settitle(th.platinfo);
                                th.$message({
                                    type: 'success',
                                    message: '操作成功!',
                                    center: true
                                });
                            } else {
                                throw req.data.message;
                            }
                        }).catch(function (err) {
                            alert(err);
                            console.error(err);
                        }).finally(() => th.loading = false);
                    } else {
                        console.log('error submit!!');
                        return false;
                    }
                });
            },
            //保存多机构的设置
            btnMultiOrgan: function () {
                var th = this;
                $api.post('Platform/MultiOrganUpdate', { 'multi': th.MultiOrgan }).then(function (req) {
                    if (req.data.success) {
                        th.$message({
                            type: 'success',
                            message: '操作成功!',
                            center: true
                        });
                    } else {
                        throw req.data.message;
                    }
                }).catch(function (err) {
                    alert(err);
                    console.error(err);
                });
            }
        }
    });

});


