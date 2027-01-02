$ready(function (org, cfg, plat, qtype) {

    window.vapp = new Vue({
        el: '#vapp',
        data: {
            organ: {},
            config: {},      //当前机构配置项        
            datas: {},
            init: {
                language_url: "/lib/js/zh_CN.js",
                language: "zh_CN",
                height: 430,
                plugins: "link lists image code table colorpicker textcolor wordcount contextmenu",
                toolbar: "bold italic underline strikethrough | fontsizeselect | forecolor backcolor | alignleft aligncenter alignright alignjustify|bullist numlist |outdent indent blockquote | undo redo | link unlink image code | removeformat",
                branding: false,
                images_upload_handler: (blobInfo, success, failure) => {
                    success('data:image/jpeg;base64,' + blobInfo.base64())
                }
            },
         
        },
        components: {
            "tinymce-editor": Editor
        },
        mounted: function () {
            var th = this;
            th.organ = org;
            th.config = cfg;

        },
        created: function () {

        },
        computed: {

        },
        watch: {
        },
        methods: {
        }
    });

});
