using System;
using System.Text;
using System.Net.Http;
using System.Web.Http;
using System.Web.Http.Filters;
using System.Web.Configuration;
using Newtonsoft.Json;
using Newtonsoft.Json.Linq;

namespace Song.WebSite
{
    /// <summary>
    /// RESTful API 的统一异常出口。
    /// 作用：接口内部未捕获的异常，一律封装成 JSON（含异常类型、消息、堆栈）返回，
    /// 不再向外抛出，从而避免被 IIS 替换成 HTML 的 500 错误页面。
    /// 是否输出堆栈：web.config 的 appSettings 中 ApiErrorDetail 配置项，默认输出。
    /// </summary>
    public static class ApiExceptionHandler
    {
        #region 配置与请求头

        /// <summary>
        /// 是否输出异常详情（类型与堆栈），默认为 true
        /// </summary>
        public static bool ShowDetail
        {
            get
            {
                try
                {
                    string val = WebConfigurationManager.AppSettings["ApiErrorDetail"];
                    if (string.IsNullOrWhiteSpace(val)) return true;
                    return !"false".Equals(val.Trim(), StringComparison.OrdinalIgnoreCase);
                }
                catch
                {
                    return true;
                }
            }
        }

        /// <summary>
        /// 读取请求头的值
        /// </summary>
        private static string HeaderValue(HttpRequestMessage request, string name)
        {
            if (request == null || request.Headers == null) return string.Empty;
            try
            {
                System.Collections.Generic.IEnumerable<string> vals;
                if (request.Headers.TryGetValues(name, out vals))
                {
                    if (vals != null)
                    {
                        foreach (string s in vals) return s == null ? string.Empty : s;
                    }
                }
            }
            catch { }
            return string.Empty;
        }

        /// <summary>
        /// 是否按加密报文返回，与接口约定一致（请求头 Encrypt）
        /// </summary>
        private static bool IsEncrypt(HttpRequestMessage request)
        {
            try
            {
                return "true".Equals(HeaderValue(request, "Encrypt"), StringComparison.OrdinalIgnoreCase);
            }
            catch { return false; }
        }

        /// <summary>
        /// 返回格式是否为 xml，与接口约定一致（请求头 X-Custom-Return）
        /// </summary>
        private static bool IsXml(HttpRequestMessage request)
        {
            try
            {
                return "xml".Equals(HeaderValue(request, "X-Custom-Return"), StringComparison.OrdinalIgnoreCase);
            }
            catch { return false; }
        }

        #endregion

        #region 对外方法

        /// <summary>
        /// 把异常转换为接口要返回的报文（按请求头决定是否加密、是json还是xml）
        /// </summary>
        public static string ToData(HttpRequestMessage request, Exception ex)
        {
            string content = IsXml(request) ? ToXml(ex) : ToJson(ex);
            return IsEncrypt(request) ? Base64(content) : content;
        }

        /// <summary>
        /// 生成异常 JSON
        /// </summary>
        public static string ToJson(Exception ex)
        {
            JObject jo = new JObject();
            jo["success"] = false;
            jo["state"] = 0;
            jo["result"] = JValue.CreateNull();
            jo["datatype"] = "String";
            jo["message"] = Message(ex);
            jo["datetime"] = DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss");
            jo["timestamp"] = Timestamp();
            if (ShowDetail)
            {
                jo["exceptionType"] = TypeName(ex);
                jo["stackTrace"] = StackTrace(ex);
                JObject inners = InnerExceptions(ex);
                if (inners != null && inners.HasValues) jo["innerException"] = inners;
            }
            return jo.ToString(Formatting.None);
        }

        /// <summary>
        /// 生成异常 XML
        /// </summary>
        public static string ToXml(Exception ex)
        {
            StringBuilder sb = new StringBuilder();
            sb.Append("<DataResult>");
            sb.Append("<success>false</success>");
            sb.AppendFormat("<message>{0}</message>", XmlEscape(Message(ex)));
            sb.AppendFormat("<datetime>{0}</datetime>", DateTime.Now.ToString("yyyy/MM/dd HH:mm:ss"));
            if (ShowDetail)
            {
                sb.AppendFormat("<exceptionType>{0}</exceptionType>", XmlEscape(TypeName(ex)));
                sb.AppendFormat("<stackTrace>{0}</stackTrace>", XmlEscape(StackTrace(ex)));
            }
            sb.Append("</DataResult>");
            return sb.ToString();
        }

        /// <summary>
        /// UTF8 文本转 Base64，与 WeiSha.Core.DataConvert.EncryptForBase64 一致
        /// </summary>
        public static string Base64(string text)
        {
            if (text == null) return string.Empty;
            return Convert.ToBase64String(Encoding.UTF8.GetBytes(text));
        }

        #endregion

        #region 异常内容提取

        /// <summary>
        /// 最内层异常的提示信息
        /// </summary>
        private static string Message(Exception ex)
        {
            if (ex == null) return "服务器内部错误";
            try
            {
                Exception inner = ex;
                while (inner.InnerException != null) inner = inner.InnerException;
                string msg = inner.Message;
                if (string.IsNullOrWhiteSpace(msg)) msg = ex.Message;
                return string.IsNullOrWhiteSpace(msg) ? "服务器内部错误" : msg;
            }
            catch { return "服务器内部错误"; }
        }

        /// <summary>
        /// 异常类型的完整名称，附带程序集版本，便于排查程序集版本错配
        /// </summary>
        private static string TypeName(Exception ex)
        {
            if (ex == null) return string.Empty;
            try
            {
                string name = ex.GetType().FullName;
                try { name = name + ", " + ex.GetType().Assembly.GetName().Version; }
                catch { }
                return name;
            }
            catch { return string.Empty; }
        }

        /// <summary>
        /// 异常堆栈，包含内层异常
        /// </summary>
        private static string StackTrace(Exception ex)
        {
            if (ex == null) return string.Empty;
            StringBuilder sb = new StringBuilder();
            try
            {
                Exception cur = ex;
                int level = 0;
                while (cur != null && level < 10)
                {
                    if (level > 0) sb.AppendLine().AppendLine("--- InnerException ---");
                    sb.AppendFormat("[{0}] {1}", cur.GetType().FullName, cur.Message).AppendLine();
                    string st = cur.StackTrace;
                    if (!string.IsNullOrWhiteSpace(st)) sb.AppendLine(st);
                    cur = cur.InnerException;
                    level++;
                }
            }
            catch { }
            return sb.ToString();
        }

        /// <summary>
        /// 内层异常的结构化输出
        /// </summary>
        private static JObject InnerExceptions(Exception ex)
        {
            JObject root = null;
            try
            {
                JObject cur = null;
                Exception e = ex == null ? null : ex.InnerException;
                int level = 0;
                while (e != null && level < 10)
                {
                    JObject one = new JObject();
                    one["exceptionType"] = e.GetType().FullName;
                    one["message"] = e.Message;
                    if (ShowDetail) one["stackTrace"] = e.StackTrace;
                    if (cur == null) root = one;
                    else cur["innerException"] = one;
                    cur = one;
                    e = e.InnerException;
                    level++;
                }
            }
            catch { }
            return root;
        }

        private static string XmlEscape(string text)
        {
            if (string.IsNullOrEmpty(text)) return string.Empty;
            return text.Replace("&", "&amp;").Replace("<", "&lt;").Replace(">", "&gt;")
                       .Replace("\"", "&quot;").Replace("'", "&apos;")
                       .Replace("\r", string.Empty).Replace("\n", "&#10;");
        }

        private static long Timestamp()
        {
            try
            {
                return (long)(DateTime.Now - new DateTime(1970, 1, 1, 0, 0, 0, DateTimeKind.Local)).TotalMilliseconds;
            }
            catch { return 0; }
        }

        #endregion
    }

    /// <summary>
    /// WebApi 全局异常过滤器：拦截所有未被控制器 catch 的异常，改为返回 JSON 报文
    /// </summary>
    public class ApiExceptionFilterAttribute : ExceptionFilterAttribute
    {
        public override void OnException(HttpActionExecutedContext context)
        {
            if (context == null || context.Exception == null) return;
            Exception ex = context.Exception;
            //记录日志，失败不影响异常返回
            try { WeiSha.Core.Log.Error(this.GetType().ToString(), ex); }
            catch { }
            try
            {
                string data = ApiExceptionHandler.ToData(context.Request, ex);
                HttpResponseMessage response = new HttpResponseMessage(System.Net.HttpStatusCode.OK);
                response.Content = new StringContent(data, Encoding.UTF8, "application/json");
                context.Response = response;
            }
            catch
            {
                //极端情况：连异常报文都构造不出来时，返回最简信息
                try
                {
                    context.Response = new HttpResponseMessage(System.Net.HttpStatusCode.OK)
                    {
                        Content = new StringContent("{\"success\":false,\"message\":\"服务器内部错误\"}", Encoding.UTF8, "application/json")
                    };
                }
                catch { }
            }
        }
    }
}