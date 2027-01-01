using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Web.Http;
using System.Web;
using Newtonsoft.Json.Linq;
using Newtonsoft.Json;
using Song.ViewData;
using System.Text;

namespace Song.WebSite.Controllers
{
    /// <summary>
    /// api接口调用，2.0版本
    /// </summary>
    public class V2Controller : ApiController
    {
        //public IHttpActionResult Get()
        //{
        //    //给当前进度一个ID
        //    long sessionid = WeiSha.Core.Request.SnowID();
        //    this.Request.Properties["SessionID"] = sessionid;
        //    System.Web.HttpContext.Current.Items["SessionID"] = sessionid;

        //    Song.ViewData.Letter letter = new Song.ViewData.Letter_v2(this.Request);
        //    //letter.SessionID = this.Request.Properties["SessionID"].ToString();
        //    LetterBox.Insert(sessionid, letter);

        //    DataResult result = Song.ViewData.ExecuteMethod.ExecToResult(letter);
        //    if (!letter.Encrypt) return Ok(result);
           
        //    return Ok(WeiSha.Core.DataConvert.EncryptForBase64(result.ToString()));
        //}

        // GET api/values
        public System.Net.Http.HttpResponseMessage Get()
        {
            return GetInfo();
        }
        //public string Get(int id)
        //{
        //    return GetInfo();
        //}

        // POST api/values
        [HttpPost,HttpPut]        
        public System.Net.Http.HttpResponseMessage Post()
        {
            return GetInfo();
        }

        //public string Post()
        //{
        //    return GetInfo();
        //}
        public System.Net.Http.HttpResponseMessage Patch()
        {
            return GetInfo();
        }
        public System.Net.Http.HttpResponseMessage Options()
        {
            return GetInfo();
        }
        // PUT api/values/5
        //public string Put(int id, [FromBody]string value)
        //{
        //    return GetInfo();
        //}
        public System.Net.Http.HttpResponseMessage Put(string value)
        {
            return GetInfo();
        }
        // DELETE api/values/5
        public System.Net.Http.HttpResponseMessage Delete()
        {
            return GetInfo();
        }

        private System.Net.Http.HttpResponseMessage GetInfo()
        {
            return new System.Net.Http.HttpResponseMessage
            {
                Content = new System.Net.Http.StringContent(GetInfo(string.Empty), Encoding.UTF8, "application/json"),
                StatusCode = System.Net.HttpStatusCode.OK,
                Version = new Version("2.0")
            };
        }
        private string GetInfo(string id)
        {
            Song.ViewData.Letter letter = null;
            try
            {
                //给当前进度一个ID
                long sessionid = WeiSha.Core.Request.SnowID();
                this.Request.Properties["SessionID"] = sessionid;
                System.Web.HttpContext.Current.Items["SessionID"] = sessionid;

                letter = new Song.ViewData.Letter_v2(this.Request);
                //letter.SessionID = this.Request.Properties["SessionID"].ToString();
                LetterBox.Insert(sessionid, letter);

                DataResult result = Song.ViewData.ExecuteMethod.ExecToResult(letter);
                string data = letter.ReturnType == "xml" ? result.ToXml() : result.ToJson();
                if (!letter.Encrypt) return data;
                return WeiSha.Core.DataConvert.EncryptForBase64(data);
            }
            catch (Exception ex)
            {
                //接口内部异常一律转成JSON返回（含异常信息与堆栈），不再向外抛成IIS的500错误页面
                //记录日志，失败不影响异常信息的返回
                try { Song.ViewData.Helper.Logs.Error(letter, ex); } catch { }
                return ApiExceptionHandler.ToData(this.Request, ex);
            }
        }
    }
}