
$ready(function (org, cfg, plat, qtype) {

    window.vapp = new Vue({
        el: '#vapp',
        data: {
            activeName: 'all',   //选项卡
            org: {},
            config: {},      //当前机构配置项    

            //查询学员组
            sortsquery: { 'orgid': '', 'use': null, 'mode': 1, 'search': '', 'index': 1, 'size': 10 },
            sorts: [],           //学员组
            total: 1, //总记录数
            totalpages: 1, //总页数

            checkAll: false,
            checkedSorts: [],       //已经选中的分组      
            cheackedSearch: '',   //查询已经选中的分组 

            //导出的表单设置,mode:0为导出全部，1所有学员组，2指定学员组导出(sorts不得为空），3所有未分组学员
            exportform: { 'orgid': '', 'sorts': '', 'mode': 0 },
            modearr: [
                { 'value': 0, 'label': '导出全部' },
                { 'value': 1, 'label': '所有学员组' },
                //{ 'value': 2, 'label': '指定学员组导出' },
                { 'value': 3, 'label': '所有未分组学员' },
            ],
            loading: false,
            loading_export: false,       //生成的预载

            files: [],  //已经导出的文件列表
        },
        created: function () {
            var th = this;
            th.org = window.org;
            th.config = window.config;
            th.sortsquery.orgid = th.org.Org_ID;
            th.exportform.orgid = th.org.Org_ID;
            th.getStudentSorts(1);
            th.getFiles();
        },
        computed: {
            //已经选择的学员组
            checkedSortList: function () {
                if (this.cheackedSearch == '') return this.checkedSorts;
                var search = this.cheackedSearch;
                this.checkedSorts.sort((a, b) => {
                    const aMatch = a.Sts_Name.includes(search);
                    const bMatch = b.Sts_Name.includes(search);

                    if (aMatch && !bMatch) return -1;  // a 匹配，b 不匹配，a 排前
                    if (!aMatch && bMatch) return 1;   // a 不匹配，b 匹配，b 排前
                    return 0;                          // 都不匹配或都匹配，保持原顺序
                });
                return this.checkedSorts;
            }
        },
        watch: {
            //选择当前页的所有
            'checkAll': function (nv, ov) {
                for (var i = 0; i < this.sorts.length; i++) {
                    const element = this.sorts[i];
                    //计算当前项是否存在于被选中的数组
                    var index = this.checkedSorts.findIndex(m => {
                        return element.Sts_ID == m.Sts_ID;
                    });
                    //如果全选
                    if (nv) {
                        if (index < 0) {
                            element.selected = true;
                            this.$set(this.checkedSorts, this.checkedSorts.length, element);
                        }
                    } else {
                        if (index > 0) {
                            element.selected = false;
                            this.$delete(this.checkedSorts, index);
                        }
                    }
                }
                //console.log(nv);
                //console.log(this.checkedSorts);
            }
        },
        methods: {
            //获取学员组
            getStudentSorts: function (index) {
                if (index != null) this.sortsquery.index = index;
                var th = this;
                //每页多少条，通过界面高度自动计算
                let area = $dom.height() - 190;
                th.sortsquery.size = Math.floor(area / 26);
                th.sortsquery.size = th.sortsquery.size <= 2 ? 2 : th.sortsquery.size;
                th.sortsquery.size = th.sortsquery.size >= 50 ? 50 : th.sortsquery.size;
                th.loading = true;
                $api.get("Account/SortPager", th.sortsquery).then(function (d) {
                    if (d.data.success) {
                        var result = d.data.result;
                        for (var i = 0; i < result.length; i++) {
                            const element = result[i];
                            var index = th.checkedSorts.findIndex(m => {
                                return element.Sts_ID == m.Sts_ID;
                            });
                            result[i].selected = index >= 0;
                        }

                        th.sorts = result;
                        th.totalpages = Number(d.data.totalpages);
                        th.total = d.data.total;
                    } else {
                        console.error(d.data.exception);
                        throw d.data.message;
                    }
                }).catch(err => console.error(err))
                    .finally(() => th.loading = false);
            },
            //查询模式，是查询所有学员组，还是只查询有学员的学员组
            sortquery_mode: function (val) {
                if (val) this.sortsquery.mode = 0;
                else this.sortsquery.mode = 1;
                this.getStudentSorts(1);
            },
            //全选,nv:为true全选,false取消全选
            selectAll: function (nv) {
                this.sorts.forEach(item => {
                    item.selected = nv;
                    if (nv) {
                        if (!this.checkedSorts.some(m => m.Sts_ID === item.Sts_ID)) {
                            this.checkedSorts.push(item);
                        }
                    } else {
                        const index = this.checkedSorts.findIndex(m => m.Sts_ID === item.Sts_ID);
                        if (index > -1) this.checkedSorts.splice(index, 1);
                    }
                });
            },
            //反选
            selectReverse: function () {
                this.sorts.forEach(item => {
                    const index = this.checkedSorts.findIndex(m => m.Sts_ID === item.Sts_ID);
                    item.selected = index < 0;
                    if (index < 0) this.checkedSorts.push(item);
                    else this.checkedSorts.splice(index, 1);
                });
            },
            //选中单个项
            selectSingle: function (item) {
                const index = this.checkedSorts.findIndex(m => m.Sts_ID === item.Sts_ID);
                if (item.selected) {
                    if (index === -1) this.checkedSorts.push(item);
                } else if (index > -1) this.checkedSorts.splice(index, 1);
            },
            //移除单个项
            removeSort: function (item) {
                item.selected = false;
                this.selectSingle(item);
            },
            //取消选择
            selectCancel: function (item) {
                const index = this.checkedSorts.findIndex(m => m.Sts_ID === item.Sts_ID);
                if (index > -1) this.$delete(this.checkedSorts, index);
                const idx = this.sorts.findIndex(s => s.Sts_ID === item.Sts_ID);
                if (idx > -1) this.$set(this.sorts[idx], 'selected', false);
            },
            //取消所有
            removeAllSorts: function () {
                this.checkedSorts.forEach(item => { item.selected = false; });
                this.checkedSorts = [];
            },
            btnOutput: function () {
                var total = 0, count = 0;
                var msg = '', sorts = '';
                if (this.activeName == 'sort') {
                    if (this.checkedSorts.length > 0) {
                        this.checkedSorts.map(function (v) {
                            total += v.Sts_Count;
                            sorts += v.Sts_ID + ',';
                        });
                        count = this.checkedSorts.length;
                        msg = '选中' + count + '个学员组，共' + total + '学员，是否导出?';
                    } else {
                        msg = '没有选择学员组，将导出未分组的学员，是否导出?';
                    }

                } else {

                    const item = this.modearr.find(item => item.value === this.exportform.mode);
                    msg = item.label + '，是否导出?';
                }
                this.$confirm(msg, '提示', {
                    confirmButtonText: '确定',
                    cancelButtonText: '取消',
                    type: 'warning'
                }).then(() => {
                    this.excelOutput(sorts);
                }).catch(() => { });
            },
            //导出
            excelOutput: function (sorts) {
                var th = this;
                //创建生成Excel
                th.loading_export = true;
                var loading = th.$fulloading();
                th.exportform.sorts = th.activeName == 'sort' ? sorts : '';
                $api.get('Account/OutputToExcel', th.exportform).then(function (req) {

                    if (req.data.success) {
                        var result = req.data.result;
                        th.$notify({
                            message: '成功生成Excel文件！',
                            type: 'success',
                            position: 'bottom-left',
                            duration: 2000
                        });
                        th.getFiles(result);
                        th.activeName = 'files';
                    } else {
                        console.error(req.data.exception);
                        throw req.data.message;
                    }
                }).catch(err => console.error(err))
                    .finally(() => {
                        th.$nextTick(() => loading.close());
                        th.loading_export = false;
                    });
            },
            //获取文件列表
            getFiles: function () {
                var th = this;
                $api.get('Account/OutputExcelFiles', { 'orgid': th.org.Org_ID }).then(function (req) {
                    if (req.data.success) {
                        th.files = req.data.result;
                    } else {
                        console.error(req.data.exception);
                        throw req.data.message;
                    }
                }).catch(err => console.error(err))
                    .finally(() => th.loading = false);
            },
            //删除文件
            deleteFile: function (file) {
                var th = this;
                th.loading = true;
                $api.delete('Account/OutputExcelDelete', { 'filename': file, 'orgid': th.org.Org_ID }).then(function (req) {
                    if (req.data.success) {
                        var result = req.data.result;
                        th.getFiles();
                        th.$notify({
                            message: '文件删除成功！',
                            type: 'success',
                            position: 'bottom-left',
                            duration: 2000
                        });
                    } else {
                        console.error(req.data.exception);
                        throw req.data.message;
                    }
                }).catch(function (err) {
                    alert(err);
                    console.error(err);
                }).finally(() => th.loading = false);
            },
        },
    });
    //分组下的学员数
    Vue.component('student_count', {
        props: ["sort"],
        data: function () {
            return {
                count: 0,
                loading: true
            }
        },
        watch: {
            'sort': {
                handler: function (nv, ov) {
                    this.getcount(nv, nv.Sts_ID);
                }, immediate: true
            }
        },
        computed: {},
        mounted: function () { },
        methods: {
            getcount: function (item, sortid) {
                var th = this;
                th.loading = true;
                $api.cache('Account/SortOfNumber', { 'sortid': sortid }).then(function (req) {
                    th.loading = false;
                    if (req.data.success) {
                        th.count = req.data.result;
                        item.count = th.count;
                    } else {
                        console.error(req.data.exception);
                        throw req.data.message;
                    }
                }).catch(function (err) {
                    console.error(err);
                });
            }
        },
        template: `<span title="学员数"  :class="{'count':true,'zero':count<=0}">
                <span class="el-icon-loading" v-if="loading"></span>
                <el-tooltip v-else effect="light" content="当前组的学员数" placement="right">
                    <span>( {{count}} )</span>
                </el-tooltip>      
             </span> `
    });
});
