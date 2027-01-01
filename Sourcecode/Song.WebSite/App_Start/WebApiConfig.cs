using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.Http;

namespace Song.WebSite
{
    public static class WebApiConfig
    {
        public static void Register(HttpConfiguration config)
        {
            
            //注册全局异常过滤器：接口的未捕获异常统一返回JSON（含异常信息与堆栈），避免返回500错误页面
            config.Filters.Add(new ApiExceptionFilterAttribute());

            config.Routes.MapHttpRoute(
                name: "DefaultApi",
                routeTemplate: "api/{controller}/{classname}/{act}/{id}",
                defaults: new { id = RouteParameter.Optional }
            );
            GlobalConfiguration.Configuration.Formatters.XmlFormatter.SupportedMediaTypes.Clear();
            // 下面这句可省略
            GlobalConfiguration.Configuration.Formatters.JsonFormatter.MediaTypeMappings.Add(
                new System.Net.Http.Formatting.QueryStringMapping("datatype", "json", "application/json"));
        }
    }
}
