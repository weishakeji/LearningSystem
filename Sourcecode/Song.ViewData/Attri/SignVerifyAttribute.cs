using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Reflection;
using System.Web;
using System.IO;
using Song.ViewData.Helper;

namespace Song.ViewData.Attri
{
    /// <summary>
    /// 访问签名的验证
    /// </summary>
    [AttributeUsage(AttributeTargets.Method)]
    public class SignVerifyAttribute : WeishaAttr
    {
        /// <summary>
        /// 缓存管理
        /// </summary>
        private static readonly ICacheManager _cache = new MemoryCacheManager();
        /// <summary>
        /// 缓存过期时间
        /// </summary>
        public static int Expirminute { get; set; } = 60;
        /// <summary>
        /// 是否验证
        /// </summary>
        public bool IsVerify { get; set; } = false;   
        /// <summary>
        /// 校验
        /// </summary>
        /// <param name="method"></param>
        /// <param name="letter"></param>
        /// <returns></returns>
        public static bool Verify(MemberInfo method, Letter letter)
        {
            SignVerifyAttribute attr = WeishaAttr.GetAttr<SignVerifyAttribute>(method);
            if (attr != null && !attr.IsVerify) return true;

            string sign = letter.HTTP_Sign;
            if (!_cache.Exists(sign)) throw new Exception("当前请求需要验证签名！");
            if (_cache.Get<string>(sign) != letter.HTTP_Nonce) throw new Exception("签名验证失败");
            return true;
        }
        /// <summary>
        /// 创建签名
        /// </summary>
        /// <returns></returns>
        public static string IssueSign(Letter letter)
        {
            string sign = letter.HTTP_HOST + letter.WEB_PAGE + letter.SessionID + WeiSha.Core.Request.SnowID();           
            return _cache.CreateKey(sign);
        }
        /// <summary>
        /// 创建签名
        /// </summary>
        /// <returns></returns>
        public static string IssueNonce() => WeiSha.Core.Request.SnowID().ToString();
        /// <summary>
        /// 添加缓存
        /// </summary>
        /// <param name="key"></param>
        /// <param name="val"></param>
        public static void Set(string key,string val)
        {
            _cache.Set<string>(key, val, Expirminute);
        }
    }
}
