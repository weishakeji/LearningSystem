using System;
using System.Collections.Generic;
using System.Text;
using System.Data;
using System.Linq;
using WeiSha.Core;
using Song.Entities;

using WeiSha.Data;
using Song.ServiceInterfaces;
using System.IO;
using System.Collections;
using System.Web;
using System.Threading.Tasks;
using System.Threading;
using Newtonsoft.Json.Linq;

namespace Song.ServiceImpls
{
    public class OrganizationCom : IOrganization
    {
        #region 机构管理
        public void OrgAdd(Organization entity)
        {
            entity.Org_RegTime = DateTime.Now;
            entity.Org_IsRoot = false;
            entity.Org_IsPass = false;
            if (!string.IsNullOrWhiteSpace(entity.Org_Logo) && entity.Org_Logo.IndexOf("/") > -1)
            {
                entity.Org_Logo = entity.Org_Logo.Substring(entity.Org_Logo.LastIndexOf("/") + 1);
            }
            //所属机构等级
            Song.Entities.OrganLevel lv;
            if (entity.Olv_ID > 0)
            {
                lv = Gateway.Default.From<OrganLevel>().Where(OrganLevel._.Olv_ID == entity.Olv_ID).ToFirst<OrganLevel>();
                entity.Olv_Name = lv.Olv_Name;
            }
            else
            {
                lv = Gateway.Default.From<OrganLevel>().Where(OrganLevel._.Olv_IsDefault == true).ToFirst<OrganLevel>();
                entity.Olv_ID = lv.Olv_ID;
                entity.Olv_Name = lv.Olv_Name;
            }
            //解析地址
            WeiSha.Core.Param.Method.Position p = WeiSha.Core.Request.Position(entity.Org_Longitude, entity.Org_Latitude);
            entity.Org_Province = p.Province;
            entity.Org_City = p.City;
            entity.Org_District = p.District;
            entity.Org_Street = p.Street;
            //
            Gateway.Default.Save<Organization>(entity);
            //创建管理岗位
            Song.Entities.Position posi =new  Song.Entities.Position();
            posi.Posi_IsAdmin = true;
            posi.Posi_IsUse = true;
            posi.Posi_Name = "机构管理";
            posi.Org_ID = entity.Org_ID;
            Business.Do<IPosition>().Add(posi);

            this.OrgBuildCache();  //重新构建缓存
        }

        /// <summary>
        /// 修改机构信息
        /// </summary>
        /// <param name="entity">业务实体</param>
        public void OrgSave(Organization entity)
        {
            if (entity.Org_ID < 1) return;
            //机构标志图片
            if (!string.IsNullOrWhiteSpace(entity.Org_Logo) && entity.Org_Logo.IndexOf("/") > -1)
            {
                entity.Org_Logo = entity.Org_Logo.Substring(entity.Org_Logo.LastIndexOf("/") + 1);
            }
            //解析地址
            WeiSha.Core.Param.Method.Position posi = WeiSha.Core.Request.Position(entity.Org_Longitude, entity.Org_Latitude);
            entity.Org_Province = posi.Province;
            entity.Org_City = posi.City;
            entity.Org_District = posi.District;
            entity.Org_Street = posi.Street;
           
            //机构等级
            Song.Entities.OrganLevel level= Gateway.Default.From<OrganLevel>().Where(OrganLevel._.Olv_ID == entity.Olv_ID).ToFirst<OrganLevel>();
            entity.Olv_Name = level == null ? "" : level.Olv_Name;

            using (DbTrans tran = Gateway.Default.BeginTrans())
            {
                try
                {
                    tran.Save<Organization>(entity);
                    ////员工所属机构名称
                    ////tran.Update<EmpAccount>(new Field[] { EmpAccount._.Org_Name }, new object[] { entity.Org_Name }, EmpAccount._.Org_ID == entity.Org_ID);
                    ////tran.Update<Depart>(new Field[] { Depart._.Org_Name }, new object[] { entity.Org_Name }, Depart._.Org_ID == entity.Org_ID);
                    ////专业、课程、试卷，考试
                    //tran.Update<Subject>(new Field[] { Subject._.Org_Name }, new object[] { entity.Org_Name }, Subject._.Org_ID == entity.Org_ID);
                    //tran.Update<Course>(new Field[] { Course._.Org_Name }, new object[] { entity.Org_Name }, Course._.Org_ID == entity.Org_ID);
                    //tran.Update<TestPaper>(new Field[] { TestPaper._.Org_Name }, new object[] { entity.Org_Name }, TestPaper._.Org_ID == entity.Org_ID);
                    //tran.Update<Examination>(new Field[] { Examination._.Org_Name }, new object[] { entity.Org_Name }, Examination._.Org_ID == entity.Org_ID);
                    ////学员与教师                  
                    //tran.Update<StudentSort>(new Field[] { StudentSort._.Org_Name }, new object[] { entity.Org_Name }, StudentSort._.Org_ID == entity.Org_ID);
                    //tran.Update<Teacher>(new Field[] { Teacher._.Org_Name }, new object[] { entity.Org_Name }, Teacher._.Org_ID == entity.Org_ID);
                    //tran.Update<TeacherSort>(new Field[] { TeacherSort._.Org_Name }, new object[] { entity.Org_Name }, TeacherSort._.Org_ID == entity.Org_ID);
                    tran.Commit();
                    this.OrgBuildCache();
                }
                catch(Exception ex)
                {
                    tran.Rollback();
                    throw ex;
                }
            }
            this.OrgBuildCache();  //重新构建缓存    
        }
        /// <summary>
        /// 按条件修改
        /// </summary>
        /// <param name="entity">对象的实体</param>
        /// <param name="fiels">要修改的字段</param>
        /// <param name="objs">fiels对应的值</param>
        public int OrgUpdate(Organization entity, Field[] fiels, object[] objs)
        {
            return this.OrgUpdate(entity.Org_ID, fiels, objs);
        }
        /// <summary>
        /// 按条件修改
        /// </summary>
        /// <param name="orgidid">机构ID</param>
        /// <param name="fiels">要修改的字段</param>
        /// <param name="objs">fiels对应的值</param>
        public int OrgUpdate(int orgidid, Field[] fiels, object[] objs)
        {
            return Gateway.Default.Update<Organization>(fiels, objs, Accounts._.Ac_ID == orgidid);
        }
        public void OrgSetDefault(int identify)
        {
            using (DbTrans trans = Gateway.Default.BeginTrans())
            {
                try
                {
                    trans.Update<Organization>(new Field[] { Organization._.Org_IsDefault },
                        new object[] { true }, Organization._.Org_ID == identify);
                    trans.Update<Organization>(new Field[] { Organization._.Org_IsDefault },
                        new object[] { false }, Organization._.Org_ID != identify);
                    trans.Commit();
                    this.OrgBuildCache();
                    //清除缓存
                    IDictionaryEnumerator cache = HttpRuntime.Cache.GetEnumerator();
                    while (cache.MoveNext())
                        HttpRuntime.Cache.Remove(cache.Key.ToString());
                }
                catch (Exception ex)
                {
                    trans.Rollback();
                    throw ex;
                }
                finally
                {
                    trans.Close();
                }
            }
            this.OrgBuildCache();  //重新构建缓存
        }
        /// <summary>
        /// 系统默认采用的机构（注：不是Root机构)
        /// </summary>
        /// <returns></returns>
        public Organization OrgDefault()
        {           
            //当前机构
            Organization curr = null;
            //从缓存中读取
            List<Organization> list = Cache.EntitiesCache.GetList<Organization>();
            if (list == null || list.Count < 1) list = this.OrgBuildCache();
            List<Organization> tm = (from l in list
                                     where l.Org_IsUse == true && l.Org_IsPass == true && l.Org_IsShow == true && l.Org_IsDefault == true
                                     select l).ToList<Organization>();
            if (tm.Count > 0) curr = tm[0];
            //如果缓存中没有，则读取数据库
            if (curr == null)
            {
                WhereClip wc = new WhereClip();
                wc &= Organization._.Org_IsUse == true;
                wc &= Organization._.Org_IsPass == true;
                wc &= Organization._.Org_IsShow == true;
                curr = Gateway.Default.From<Organization>().Where(wc && Organization._.Org_IsDefault == true).ToFirst<Organization>();
            }
            return curr == null ? this.OrgRoot() : curr;
        }
        /// <summary>
        /// 用于系统管理的机构（注：即Root机构)
        /// </summary>
        /// <returns></returns>
        public Organization OrgRoot()
        {
            //当前机构
            Organization curr = null;
            //从缓存中读取
            List<Organization> list = Cache.EntitiesCache.GetList<Organization>();
            if (list == null || list.Count < 1) list = this.OrgBuildCache();
            List<Organization> tm = (from l in list
                                     where l.Org_IsRoot == true
                                     select l).ToList<Organization>();
            if (tm.Count > 0) curr = tm[0];
             //如果缓存中没有，则读取数据库
            if (curr == null)
            {
                curr = Gateway.Default.From<Organization>().Where(Organization._.Org_IsRoot == true).ToFirst<Organization>();
                if (curr == null) curr = Gateway.Default.From<Organization>().ToFirst<Organization>();               
            }
            return curr;
        }
        /// <summary>
        /// 当前机构
        /// </summary>
        /// <returns></returns>
        public Organization OrgCurrent()
        {
            //当前机构
            Organization curr = null;
            WhereClip wc = new WhereClip();
            wc &= Organization._.Org_IsUse == true;
            wc &= Organization._.Org_IsPass == true;
            wc &= Organization._.Org_IsShow == true;
            List<Organization> list = Cache.EntitiesCache.GetList<Organization>();
            if (list == null || list.Count < 1) list = this.OrgBuildCache();
            //是否启用多机构，0为多机构，1为单机构
            int multi = Business.Do<ISystemPara>()["MultiOrgan"].Int32 ?? 0;
            if (multi == 1)
            {

                List<Organization> tm = (from l in list
                                         where l.Org_IsUse == true && l.Org_IsPass == true && l.Org_IsShow == true && l.Org_IsDefault == true
                                         select l).ToList<Organization>();
                if (tm.Count > 0) curr = tm[0];
                //如果缓存中没有，则读取数据库
                if (curr == null) curr = Gateway.Default.From<Organization>().Where(wc && Organization._.Org_IsDefault == true).ToFirst<Organization>();
            }
            else
            {
                //当前机构的二级域名
                string twoDomain = WeiSha.Core.Request.Domain.TwoDomain;
                List<Organization> tm = (from l in list
                                         where l.Org_IsUse == true && l.Org_IsPass == true && l.Org_IsShow == true && l.Org_TwoDomain == twoDomain
                                         select l).ToList<Organization>();
                if (tm.Count > 0) curr = tm[0];
                //如果缓存中没有，则读取数据库
                if (curr == null) curr = Gateway.Default.From<Organization>().Where(wc && Organization._.Org_TwoDomain == twoDomain).ToFirst<Organization>();
                if (curr == null) curr = this.OrgDefault();
            }
            return curr;
        }  
        public Organization OrgSingle(int identify)
        {
            //当前机构
            Organization curr = null;
            //从缓存中读取
            List<Organization> list = Cache.EntitiesCache.GetList<Organization>();
            if (list == null || list.Count < 1) list = this.OrgBuildCache();
            List<Organization> tm = (from l in list
                                     where l.Org_ID == identify
                                     select l).ToList<Organization>();
            if (tm.Count > 0) curr = tm[0];
            if (curr == null) curr = Gateway.Default.From<Organization>().Where(Organization._.Org_ID == identify).ToFirst<Organization>();
            return curr;
        }
        /// <summary>
        /// 当前机构是否重名
        /// </summary>
        /// <param name="name">机构的名称</param>
        /// <param name="id">机构的id</param>   
        /// <returns></returns>
        public bool OrgExistName(string name, int id)
        {
            Organization mm = Gateway.Default.From<Organization>()
                  .Where(Organization._.Org_ID != id && Organization._.Org_Name == name)
                  .ToFirst<Organization>();
            return mm != null;
        }
        /// <summary>
        /// 机构平台名称是否重复
        /// </summary>
        /// <param name="name">机构的平台名称</param>
        /// <param name="id">机构的id</param>
        /// <returns></returns>
        public bool OrgExistPlatform(string name, int id)
        {
            Organization mm = Gateway.Default.From<Organization>()
                  .Where(Organization._.Org_ID != id && Organization._.Org_PlatformName == name)
                  .ToFirst<Organization>();
            return mm != null;
        }
        /// <summary>
        /// 机构的二级域否重复
        /// </summary>
        /// <param name="name"></param>
        /// <param name="id">机构的id</param>
        /// <returns></returns>
        public bool OrgExistDomain(string name, int id)
        {
            Organization mm = Gateway.Default.From<Organization>()
                  .Where(Organization._.Org_ID != id && Organization._.Org_TwoDomain == name)
                  .ToFirst<Organization>();
            return mm != null;
        }
        /// <summary>
        /// 删除机构，按id
        /// </summary>
        /// <param name="identify"></param>
        public int OrgDelete(int identify)
        {
            Organization org = this.OrgSingle(identify);
            if (org.Org_IsRoot) return 0;
            int i = 0;
            using (DbTrans tran = Gateway.Default.BeginTrans())
            {
                try
                {
                    i = tran.Delete<Organization>(Organization._.Org_ID == identify);
                    //删除机构下属组织
                    tran.Delete<Depart>(Depart._.Org_ID == identify);               
                    tran.Delete<Position>(Position._.Org_ID == identify);
                    tran.Delete<EmpAccount>(EmpAccount._.Org_ID == identify);
                    tran.Delete<EmpGroup>(EmpGroup._.Org_ID == identify);
                    tran.Delete<EmpTitle>(EmpTitle._.Org_ID == identify);
                    //删除专业
                    tran.Delete<Subject>(Subject._.Org_ID == identify);
                    //删除教师与学生
                    tran.Delete<Teacher>(Teacher._.Org_ID == identify);
                    //tran.Delete<TeacherHistory>(TeacherHistory._.Org_ID == identify);
                    tran.Delete<TeacherSort>(TeacherSort._.Org_ID == identify);
                    tran.Delete<Accounts>(Accounts._.Org_ID == identify);
                    tran.Delete<StudentSort>(StudentSort._.Org_ID == identify);
                    //删除课程
                    tran.Delete<Course>(Course._.Org_ID == identify);
                    tran.Delete<Student_Course>(Student_Course._.Org_ID == identify);
                    //删除试题、试卷、考试、成绩
                    tran.Delete<Questions>(Questions._.Org_ID == identify);
                    //tran.Delete<Student_Ques>(Student_Ques._.Org_ID == identify);
                    tran.Delete<TestPaper>(TestPaper._.Org_ID == identify);
                    tran.Delete<Examination>(Examination._.Org_ID == identify);
                    //tran.Delete<ExamResults>(ExamResults._.Org_ID == identify);
                    //删除知识库
                    tran.Delete<KnowledgeSort>(KnowledgeSort._.Org_ID == identify);
                    tran.Delete<Knowledge>(Knowledge._.Org_ID == identify);
                    //删除新闻、通知
                    tran.Delete<Columns>(Columns._.Org_ID == identify);
                    tran.Delete<Article>(Article._.Org_ID == identify);
                    tran.Delete<Notice>(Notice._.Org_ID == identify);
                    tran.Commit();
                }
                catch (Exception ex) { tran.Rollback(); throw ex; }
            }
            this.OrgBuildCache();  //重新构建缓存
            return i;
        }       
        public List<Organization> OrgAll(bool? isUse, int level, string search)
        {
            List<Organization> list = Cache.EntitiesCache.GetList<Organization>();
            if (list == null || list.Count < 1) list = this.OrgBuildCache();
            //自定义查询条件
            Func<Organization, bool> exp = x =>
            {
                var use_exp = isUse != null ? x.Org_IsUse = (bool)isUse : true;
                var level_exp = level > 0 ? x.Olv_ID == level : true;
                var search_exp = !string.IsNullOrWhiteSpace(search) ? x.Org_Name.Contains(search) : true;
                return use_exp && level_exp && search_exp;
            };
            List<Organization> result = list.Where(exp).ToList<Organization>();
            return result;
            ////orm查询
            //WhereClip wc = new WhereClip();
            //if (isUse != null) wc.And(Organization._.Org_IsUse == (bool)isUse);
            //if (level > 0) wc.And(Organization._.Olv_ID == level);
            //if (!string.IsNullOrWhiteSpace(search)) wc.And(Organization._.Org_Name.Contains(search));
            //return Gateway.Default.From<Organization>().Where(wc)
            //    .OrderBy(Organization._.Org_RegTime.Desc).ToArray<Organization>();
        }

        public List<Organization> OrgCount(bool? isUse, bool? isShow, int level, int count)
        {
            WhereClip wc = new WhereClip();
            if (isUse != null) wc.And(Organization._.Org_IsUse == (bool)isUse);
            if (isShow != null) wc.And(Organization._.Org_IsShow == (bool)isShow);
            if (level > 0) wc.And(Organization._.Olv_ID == level);
            count = count > 0 ? count : int.MaxValue;
            return Gateway.Default.From<Organization>().Where(wc)
                .OrderBy(Organization._.Org_RegTime.Desc).ToList<Organization>(count);
        }
        /// <summary>
        /// 清理缓存文件
        /// </summary>
        /// <param name="orgid">机构id</param>
        /// <param name="day">清理多少天之前的</param>
        public void OrgClearTemp(int orgid, int day)
        {
            string tmpPath = WeiSha.Core.Upload.Get["Temp"].Physics;
            System.IO.DirectoryInfo di = new System.IO.DirectoryInfo(tmpPath);
            foreach (System.IO.FileInfo fi in di.GetFiles())
            {
                if (fi.CreationTime < DateTime.Now.AddDays(-day)) fi.Delete();
            }
        }
        /// <summary>
        /// 清理当前机构的数据
        /// </summary>
        /// <param name="orgid"></param>
        public void OrgClear(int identify)
        {
            Organization org = this.OrgSingle(identify);
            if (org.Org_IsRoot) return;
            using (DbTrans tran = Gateway.Default.BeginTrans())
            {
                try
                {
                    //删除教师与学生
                    tran.Delete<Teacher>(Teacher._.Org_ID == identify);
                    //tran.Delete<TeacherHistory>(TeacherHistory._.Org_ID == identify);
                    tran.Delete<TeacherSort>(TeacherSort._.Org_ID == identify);
                    tran.Delete<Accounts>(Accounts._.Org_ID == identify);
                    tran.Delete<StudentSort>(StudentSort._.Org_ID == identify);
                    //删除课程
                    tran.Delete<Course>(Course._.Org_ID == identify);
                    tran.Delete<Student_Course>(Student_Course._.Org_ID == identify);
                    //删除试题、试卷、考试、成绩
                    tran.Delete<Questions>(Questions._.Org_ID == identify);
                    //tran.Delete<Student_Ques>(Student_Ques._.Org_ID == identify);
                    tran.Delete<TestPaper>(TestPaper._.Org_ID == identify);
                    tran.Delete<Examination>(Examination._.Org_ID == identify);
                    //tran.Delete<ExamResults>(ExamResults._.Org_ID == identify);
                    //删除知识库
                    tran.Delete<KnowledgeSort>(KnowledgeSort._.Org_ID == identify);
                    tran.Delete<Knowledge>(Knowledge._.Org_ID == identify);
                    //删除新闻、通知
                    tran.Delete<Columns>(Columns._.Org_ID == identify);
                    tran.Delete<Article>(Article._.Org_ID == identify);
                    tran.Delete<Notice>(Notice._.Org_ID == identify);
                    tran.Commit();
                }
                catch (Exception ex) { tran.Rollback(); throw ex; }
            }
        }
        private static readonly object lock_cache_build = new object();
        /// <summary>
        /// 构建缓存
        /// </summary>
        public List<Organization> OrgBuildCache()
        {
            lock (lock_cache_build)
            {
                Cache.EntitiesCache.Clear<Organization>();
                List<Organization> orgs = Gateway.Default.From<Organization>()
                    .OrderBy(Organization._.Org_ID.Desc).ToList<Organization>();
                Cache.EntitiesCache.Save<Organization>(orgs);
                //刷新模板相关配置
                WeiSha.Core.Business.Do<ITemplate>().SetPlateOrganInfo();
                return Cache.EntitiesCache.GetList<Organization>();
            }
        }
        public List<Organization> OrgPager(bool? isUse, int level, string searTxt, int size, int index, out int countSum)
        {
            WhereClip wc = new WhereClip();
            if (isUse != null) wc.And(Organization._.Org_IsUse == (bool)isUse);
            if (level > 0) wc.And(Organization._.Olv_ID == level);
            if (!string.IsNullOrWhiteSpace(searTxt))
                wc.And(Organization._.Org_Name.Contains(searTxt));
            countSum = Gateway.Default.Count<Organization>(wc);
            return Gateway.Default.From<Organization>().Where(wc)
                .OrderBy(Organization._.Org_RegTime.Desc)
                .ToList<Organization>(size, (index - 1) * size);
        }
        #endregion

        #region 机构配置
        /// <summary>
        /// 机构配置的设置
        /// </summary>
        /// <param name="orgid"></param>
        /// <param name="key"></param>
        /// <param name="val"></param>
        public bool OrgConfig(int orgid, string key, object val)
        {
            Organization org = this.OrgSingle(orgid);
            CustomConfig cf = CustomConfig.Load(org.Org_Config);
            cf[key].Text = val.ToString();
            org.Org_Config = cf.XmlString;
            this.OrgSave(org);
            return true;
        }
        /// <summary>
        /// 批量保存机构配置
        /// </summary>
        public bool OrgConfig(int orgid, JObject config)
        {
            Organization org = this.OrgSingle(orgid);
            CustomConfig cf = CustomConfig.Load(org.Org_Config);
            IEnumerable<JProperty> properties = config.Properties();
            foreach (JProperty item in properties)
            {
                string key = item.Name;
                string val = item.Value.ToString();
                cf[key].Text = val;
            }
            org.Org_Config = cf.XmlString;
            this.OrgSave(org);
            return true;
        }
        /// <summary>
        /// 获取机构配置
        /// </summary>
        public T OrgConfigValue<T>(int orgid, string key)
        {
            Organization org = this.OrgSingle(orgid);
            CustomConfig cf = CustomConfig.Load(org.Org_Config);
            return cf[key].Text.Convert<T>();
        }
        /// <summary>
        /// 获取机构配置
        /// </summary>
        public List<T> OrgConfigList<T>(int orgid, string key)
        {
            Organization org = this.OrgSingle(orgid);
            CustomConfig cf = CustomConfig.Load(org.Org_Config);
            return cf[key].Text.ToList<T>();
        }
        /// <summary>
        /// 获取机构配置
        /// </summary>
        public Dictionary<string, object> OrgConfig(int orgid)
        {
            Organization org = this.OrgSingle(orgid);
            CustomConfig cf = CustomConfig.Load(org.Org_Config);
            Dictionary<string, object> dic=new Dictionary<string, object>();
            foreach (CustomConfigItem item in cf)           
                dic.Add(item.Key, item.Text);            
            return dic;
        }
        #endregion

        #region 机构参数获取
        /// <summary>
        /// 获取机构配置，如果不存在，则获取机构等级的参数
        /// </summary>
        public string ConfigValue(int orgid, string key)
        {
            Organization org = this.OrgSingle(orgid);
            CustomConfig cf = CustomConfig.Load(org.Org_Config);
            if (!string.IsNullOrWhiteSpace(cf[key].Text))
            {
                return cf[key].Text;
            }
            //如果机构中不存在，则从机构等级中取
            OrganLevel lvl = org.Olv_ID > 0 ? this.LevelSingle(org.Olv_ID) : this.LevelDefault();
            if (lvl == null) lvl = this.LevelDefault();
            CustomConfig cf2 = CustomConfig.Load(lvl.Olv_Config);
            return cf2[key].Text;
        }
        // 判断是否是数字类型
        private static bool IsNumericType<T>()
        {           
            Type t = Nullable.GetUnderlyingType(typeof(T)) ?? typeof(T);
            return t == typeof(byte) || t == typeof(sbyte)
                || t == typeof(short) || t == typeof(ushort)
                || t == typeof(int) || t == typeof(uint)
                || t == typeof(long) || t == typeof(ulong)
                || t == typeof(float) || t == typeof(double)
                || t == typeof(decimal);
        }
        /// <summary>
        /// 获取机构配置，如果不存在，则获取机构等级的参数
        /// </summary>
        public T ConfigValue<T>(int orgid, string key)
        {
            Organization org = this.OrgSingle(orgid);
            CustomConfig cf = CustomConfig.Load(org.Org_Config);
            if (!string.IsNullOrWhiteSpace(cf[key].Text))
            {
                //如果为数字，则返回数字
                if (IsNumericType<T>())
                {
                    decimal tm= cf[key].Text.Convert<decimal>();
                    if (tm > 0) return cf[key].Text.Convert<T>();                   
                }               
            }
            //如果机构中不存在，则从机构等级中取
            OrganLevel lvl = org.Olv_ID > 0 ? this.LevelSingle(org.Olv_ID) : this.LevelDefault();
            if (lvl == null) lvl = this.LevelDefault();
            CustomConfig cf2 = CustomConfig.Load(lvl.Olv_Config);
            return cf2[key].Text.Convert<T>();
        }
        /// <summary>
        /// 获取机构配置，如果不存在，则获取机构等级的参数
        /// </summary>
        public List<T> ConfigList<T>(int orgid, string key)
        {
            string val = this.ConfigValue(orgid, key);
            return val.ToList<T>();
        }

        #endregion

        #region 机构的数据限制
        /// <summary>
        /// 机构学员注册数限制
        /// </summary>
        /// <param name="orgid">机构id</param>
        /// <param name="addorsave">true为添加学员，save为修改学员时</param>
        /// <returns></returns>
        public bool OrgAccountLimit(int orgid, bool addorsave)
        {
            int limitcount = this.ConfigValue<int>(orgid, "AccountCount");
            if (limitcount <= 0) return true;
            int account = Gateway.Default.Count<Accounts>(Accounts._.Org_ID == orgid);
            if ((addorsave && account >= limitcount) || (!addorsave && account > limitcount))
                throw new Exception($"当前机构的学员数量（{account}）超出限制的数量{limitcount},被禁止操作");
            return true;
        }
        #endregion

        #region 机构等级管理
        /// <summary>
        /// 添加机构等级
        /// </summary>
        /// <param name="entity">业务实体</param>
        public void LevelAdd(OrganLevel entity)
        {
            bool nameexist = this.LevelNameExist(entity.Olv_Name, entity.Olv_ID);
            if (nameexist) throw new Exception("名称已经存在");
            bool tageexist = this.LevelTagExist(entity.Olv_Name, entity.Olv_ID);
            if (tageexist) throw new Exception("标识已经存在");

            //添加对象，并设置排序号
            object obj = Gateway.Default.Max<OrganLevel>(OrganLevel._.Olv_Order, OrganLevel._.Olv_Order > -1);
            int tax = obj != null ? Convert.ToInt32(obj) + 1 : 0;
            entity.Olv_Order = tax + 1;
            //判断是否默认
            obj = Gateway.Default.Count<OrganLevel>(OrganLevel._.Olv_IsDefault==true);
            bool isDef = (obj != null ? Convert.ToInt32(obj) : 0) > 0;
            if (!isDef) entity.Olv_IsDefault = true;
            Gateway.Default.Save<OrganLevel>(entity);
        }
        /// <summary>
        /// 修改
        /// </summary>
        /// <param name="entity">业务实体</param>
        public void LevelSave(OrganLevel entity)
        {
            bool nameexist = this.LevelNameExist(entity.Olv_Name, entity.Olv_ID);
            if (nameexist) throw new Exception("名称已经存在");
            bool tageexist = this.LevelTagExist(entity.Olv_Name, entity.Olv_ID);
            if (tageexist) throw new Exception("标识已经存在");

            using (DbTrans trans = Gateway.Default.BeginTrans())
            {
                try
                {
                    trans.Save<OrganLevel>(entity);
                    trans.Update<Organization>(new Field[] { Organization._.Olv_Name },
                        new object[] { entity.Olv_Name },
                        Organization._.Olv_ID == entity.Olv_ID);
                    trans.Commit();
                }
                catch (Exception ex)
                {
                    trans.Rollback();
                    throw ex;
                }
                finally
                {
                    trans.Close();
                }
            }          
        }
        public void LevelSetDefault(int identify)
        {
            using (DbTrans trans = Gateway.Default.BeginTrans())
            {
                try
                {
                    trans.Update<OrganLevel>(new Field[] { OrganLevel._.Olv_IsDefault },
                        new object[] { true }, OrganLevel._.Olv_ID == identify);
                    trans.Update<OrganLevel>(new Field[] { OrganLevel._.Olv_IsDefault },
                        new object[] { false }, OrganLevel._.Olv_ID != identify);
                    trans.Commit();
                }
                catch (Exception ex)
                {
                    trans.Rollback();
                    throw ex;
                }
                finally
                {
                    trans.Close();
                }
            }
        }
        /// <summary>
        /// 获取对象
        /// </summary>
        /// <returns></returns>
        public OrganLevel LevelSingle(int identify)
        {
            return Gateway.Default.From<OrganLevel>().Where(OrganLevel._.Olv_ID == identify).ToFirst<OrganLevel>();
        }
        /// <summary>
        /// 默认的机构等级
        /// </summary>
        /// <returns></returns>
        public OrganLevel LevelDefault()
        {
            return Gateway.Default.From<OrganLevel>().Where(OrganLevel._.Olv_IsDefault == true).ToFirst<OrganLevel>();
        }
        /// <summary>
        /// 获取所有对象
        /// </summary>
        /// <returns></returns>
        public OrganLevel[] LevelAll(string search, bool? isUse)
        {
            WhereClip wc = new WhereClip();
            if (isUse != null) wc.And(OrganLevel._.Olv_IsUse == (bool)isUse);
            if (!string.IsNullOrWhiteSpace(search)) wc.And(OrganLevel._.Olv_Name.Contains(search));
            return Gateway.Default.From<OrganLevel>().Where(wc).OrderBy(OrganLevel._.Olv_Order.Asc).ToArray<OrganLevel>();

        }
        /// <summary>
        /// 当前机构等级下，有几个机构
        /// </summary>
        /// <param name="lvid">机构等级id</param>
        /// <returns></returns>
        public int LevelOrganCount(int lvid)
        {
            return Gateway.Default.Count<Organization>(Organization._.Olv_ID == lvid);
        }
        /// <summary>
        /// 根据主键删除机构等级。
        /// </summary>
        /// <param name="identify">主键id</param>
        public int LevelDelete(int identify)
        {
            int count = this.LevelOrganCount(identify);
            if (count > 0) throw new Exception("请删除等级下的机构");

            int i = Gateway.Default.Delete<OrganLevel>(OrganLevel._.Olv_ID == identify);
            //设置默认机构等级
            int defcount = Gateway.Default.Count<OrganLevel>(OrganLevel._.Olv_IsDefault == true);
            if (defcount < 1)
            {
                OrganLevel def = Gateway.Default.From<OrganLevel>().OrderBy(OrganLevel._.Olv_Level.Asc).ToFirst<OrganLevel>();
                if (def != null)
                {
                    Gateway.Default.Update<OrganLevel>(new Field[] { OrganLevel._.Olv_IsDefault }, new object[] { true },
                        OrganLevel._.Olv_ID == def.Olv_ID);                    
                }
            }
            return i;
        }
        /// <summary>
        /// 当前对象名称是否重名
        /// </summary>
        /// <param name="name">机构等级的名称</param>
        /// <param name="id">机构等级的id</param>   
        /// <returns></returns>
        public bool LevelNameExist(string name, int id)
        {
            WhereClip wc = new WhereClip();         
            if (id > 0) wc.And(OrganLevel._.Olv_ID != id);
            //如果是一个已经存在的对象，则不匹配自己
            OrganLevel mm = Gateway.Default.From<OrganLevel>()
                   .Where(wc && OrganLevel._.Olv_Name == name)
                   .ToFirst<OrganLevel>();
            return mm != null;
        }
        /// <summary>
        /// 机构等级的tag标识是否重名
        /// </summary>
        /// <param name="tag">机构等级的tag标识</param>
        /// <param name="id">机构等级的id</param>   
        /// <returns></returns>
        public bool LevelTagExist(string tag, int id)
        {
            WhereClip wc = new WhereClip();
            if (id > 0) wc.And(OrganLevel._.Olv_ID != id);
            //如果是一个已经存在的对象，则不匹配自己
            OrganLevel mm = Gateway.Default.From<OrganLevel>()
                   .Where(wc && OrganLevel._.Olv_Tag == tag)
                   .ToFirst<OrganLevel>();
            return mm != null;
        }
        /// <summary>
        /// 更改机构等级的排序
        /// </summary>
        /// <param name="items"></param>
        /// <returns></returns>
        public bool LevelUpdateTaxis(OrganLevel[] items)
        {
            using (DbTrans tran = Gateway.Default.BeginTrans())
            {
                try
                {
                    foreach (OrganLevel item in items)
                    {
                        tran.Update<OrganLevel>(
                            new Field[] { OrganLevel._.Olv_Order },
                            new object[] { item.Olv_Order },
                            OrganLevel._.Olv_ID == item.Olv_ID);
                    }
                    tran.Commit();
                    return true;
                }
                catch(Exception ex)
                {
                    tran.Rollback();
                    throw ex;
                }                
            }
        }
        #region 机构等级的配置项
        /// <summary>
        /// 保存机构配置的设置
        /// </summary>
        /// <param name="lvid"></param>
        /// <param name="key"></param>
        /// <param name="val"></param>
        public bool LevelConfig(int lvid, string key, object val)
        {
            OrganLevel lvl = this.LevelSingle(lvid);
            CustomConfig cf = CustomConfig.Load(lvl.Olv_Config);
            cf[key].Text = val.ToString();
            lvl.Olv_Config = cf.XmlString;
            this.LevelSave(lvl);
            return true;
        }
        /// <summary>
        /// 批量保存机构配置
        /// </summary>
        public bool LevelConfig(int lvid, JObject config)
        {
            OrganLevel lvl = this.LevelSingle(lvid);
            CustomConfig cf = CustomConfig.Load(lvl.Olv_Config);   
            IEnumerable<JProperty> properties = config.Properties();
            foreach (JProperty item in properties)
            {
                string key = item.Name;
                string val = item.Value.ToString();
                cf[key].Text = val;
            }
            lvl.Olv_Config = cf.XmlString;
            this.LevelSave(lvl);
            return true;
        }
        /// <summary>
        /// 获取机构配置
        /// </summary>
        public T LevelConfigValue<T>(int lvid, string key)
        {
            OrganLevel lvl = this.LevelSingle(lvid);
            CustomConfig cf = CustomConfig.Load(lvl.Olv_Config);
            return cf[key].Text.Convert<T>();
        }
        /// <summary>
        /// 获取机构配置
        /// </summary>
        public List<T> LevelConfigList<T>(int lvid, string key)
        {
            OrganLevel lvl = this.LevelSingle(lvid);
            CustomConfig cf = CustomConfig.Load(lvl.Olv_Config);
            return cf[key].Text.ToList<T>();
        }
        /// <summary>
        /// 获取获取机构所有配置
        /// </summary>
        public Dictionary<string, object> LevelConfig(int lvid)
        {
            OrganLevel lvl = this.LevelSingle(lvid);
            CustomConfig cf = CustomConfig.Load(lvl.Olv_Config);
            Dictionary<string, object> dic = new Dictionary<string, object>();
            foreach (CustomConfigItem item in cf)
                dic.Add(item.Key, item.Text);
            return dic;
        }
        #endregion 
        #endregion

        #region 统计数据
        /// <summary>
        /// 有多少课程被选修过
        /// </summary>
        /// <param name="orgid">机构id</param>    
        /// <param name="isfree">是否包括免费的</param>
        /// <param name="start"></param>
        /// <param name="end"></param>
        /// <returns></returns>
        public int CourseCountBuy(int orgid, bool? isfree, DateTime? start, DateTime? end)
        {
            WhereClip wc = new WhereClip();
            if (orgid > 0) wc &= Student_Course._.Org_ID == orgid;
            if (isfree != null) wc &= Student_Course._.Stc_IsFree == (bool)isfree;
            if (start != null) wc &= Student_Course._.Stc_StartTime >= (DateTime)start;
            if (end != null) wc &= Student_Course._.Stc_StartTime < (DateTime)end;

            object o = Gateway.Default.From<Student_Course>().Where(wc).SubQuery("c")
            .Select(Student_Course._.Cou_ID.At("c"))
            .GroupBy(Student_Course._.Cou_ID.At("c").Group)
            .Count();          
          
            return o==null ? 0 : Convert.ToInt32(o);
        }
    
        /// <summary>
        /// 有多少学员进行过学习
        /// </summary>
        /// <param name="orgid">机构id</param>
        /// <param name="isfree">是否包括免费的</param>
        /// <param name="start"></param>
        /// <param name="end"></param>
        /// <returns></returns>
        public int StudentCountBuy(int orgid, bool? isfree, DateTime? start, DateTime? end)
        {
            WhereClip wc = new WhereClip();
            if (orgid > 0) wc &= Student_Course._.Org_ID == orgid;
            if (isfree != null) wc &= Student_Course._.Stc_IsFree == (bool)isfree;
            if (start != null) wc &= Student_Course._.Stc_StartTime >= (DateTime)start;
            if (end != null) wc &= Student_Course._.Stc_StartTime < (DateTime)end;

            object o = Gateway.Default.From<Student_Course>().Where(wc).SubQuery("c")
            .Select(Student_Course._.Ac_ID.At("c"))
            .GroupBy(Student_Course._.Ac_ID.At("c").Group)
            .Count();

            return o == null ? 0 : Convert.ToInt32(o);
        }
        /// <summary>
        /// 学习人次，即学员学习课程的次数
        /// </summary>
        /// <param name="orgid">机构id</param>
        /// <param name="isfree">是否包括免费的</param>
        /// <param name="start"></param>
        /// <param name="end"></param>
        /// <returns></returns>
        public int CourseSumBuy(int orgid, bool? isfree, DateTime? start, DateTime? end)
        {

            WhereClip wc = new WhereClip();
            if (orgid > 0) wc &= Student_Course._.Org_ID == orgid;
            if (isfree != null) wc &= Student_Course._.Stc_IsFree == (bool)isfree;
            if (start != null) wc &= Student_Course._.Stc_StartTime >= (DateTime)start;
            if (end != null) wc &= Student_Course._.Stc_StartTime < (DateTime)end;

            object o = Gateway.Default.From<Student_Course>().Where(wc).Count();

            return o == null ? 0 : Convert.ToInt32(o);
        }

        #endregion

        #region 定时统计数据
        ////调度器
        //private static IScheduler scheduler = null;

        private static System.Timers.Timer _cronTimer;
        /// <summary>
        /// 创建统计数据的定时任务
        /// </summary>
        public void UpdateStatisticalData_CronJob()
        {
            DateTime now = DateTime.Now;
            DateTime nextRunTime = new DateTime(now.Year, now.Month, now.Day, 2, 0, 0); // Next run time at 2 AM today  

            // If it's already past 2 AM today, schedule for tomorrow  
            if (now > nextRunTime)                         
                nextRunTime = nextRunTime.AddDays(1);
            // Calculate the interval in milliseconds  
            double interval = (nextRunTime - now).TotalMilliseconds; 

            _cronTimer = new System.Timers.Timer(interval);
            _cronTimer.Elapsed += (Object source, System.Timers.ElapsedEventArgs e) =>
            {
                WeiSha.Core.Log.Info("开始定时任务", "每天凌晨两点执行");
                WeiSha.Core.Business.Do<IOrganization>().UpdateStatisticalData_CronJob();
                //更新统计数据
                WeiSha.Core.Business.Do<IOrganization>().UpdateStatisticalData();
            }; 
            _cronTimer.AutoReset = false; // Set to false to prevent repeated execution  
            _cronTimer.Enabled = true; // Start the timer  
        }
        private static System.Timers.Timer _delayTimer;
        /// <summary>
        /// 统计数据延迟执行
        /// </summary>
        /// <param name="minute">延迟的分钟数</param>
        public void UpdateStatisticalData_Delay(int minute)
        {
            WeiSha.Core.Log.Info("创建延迟任务", "更新机构的所有统计数据");
            // 创建一个定时器，单位毫秒
            _delayTimer = new System.Timers.Timer(minute * 60 * 1000);
            _delayTimer.Elapsed += (Object source, System.Timers.ElapsedEventArgs e) =>
            {
                //更新统计数据
                WeiSha.Core.Business.Do<IOrganization>().UpdateStatisticalData();
            };
            _delayTimer.AutoReset = false; // 设置为 false 以确保只执行一次  
            _delayTimer.Enabled = true; // 启动定时器  
        }
        /// <summary>
        /// 更新机构的统计数据
        /// </summary>
        public void UpdateStatisticalData()
        {
            if (!Gateway.Default.IsCorrect) return;
            WeiSha.Core.Log.Info("开始统计数据", "更新机构的统计数据");

            List<Organization> orgs = this.OrgCount(null, null, -1, 0);
            foreach (Organization org in orgs)
            {
                //统计机构的课程数
                int org_count = Business.Do<IQuestions>().Total(org.Org_ID, -1, -1, -1, 0, -1, null, false);
                Gateway.Default.Update<Organization>(new Field[] { Organization._.Org_QuesCount }, new object[] { org_count }, Organization._.Org_ID == org.Org_ID);
            }

            //
            //异步任务
            List<Task> tasks = new List<Task>();
            //计算专业
            List<Subject> subjects = Business.Do<ISubject>().SubjectCount(-1, null, null, null, 0, 0);
            foreach (Subject item in subjects)           
                tasks.Add(Task.Run(() => _update_Subject_StatisticalData_task(item)));
            //计算课程
            List<Course> courses = Business.Do<ICourse>().CourseCount(-1, -1, -1, -1, null, null, false, 0);
            foreach (Course item in courses)           
                tasks.Add(Task.Run(() => _update_Course_StatisticalData_task(item)));
            // 逐个等待任务完成
            foreach (Task task in tasks) task.Wait();           
        }

        /// <summary>
        /// 更新专业的数据，包括试题数，试卷数，课程数
        /// </summary>
        /// <param name="subject">专业</param>
        private static void _update_Subject_StatisticalData_task(Subject subject)
        {
            try
            {
                //试题数，试卷数，课程数
                int ques_count = Business.Do<IQuestions>().Total(-1, subject.Sbj_ID, -1, -1, 0, -1, null, false);
                int paper_count = Business.Do<ITestPaper>().PaperOfCount(-1, subject.Sbj_ID, -1, -1, null);
                int course_count = Business.Do<ICourse>().CourseOfCount(subject.Sbj_ID);
                Business.Do<ISubject>().SubjectUpdate(subject.Sbj_ID,
                    new Field[] { Subject._.Sbj_QuesCount, Subject._.Sbj_TestCount, Subject._.Sbj_CourseCount },
                    new object[] { ques_count, paper_count, course_count });
            }
            catch { }
        }
      
        /// <summary>
        /// 统计课程的相关数据，包括课程的试题数、章节数等
        /// </summary>
        /// <param name="course"></param>
        private static void _update_Course_StatisticalData_task(Course course)
        {
            try
            {
                //更新课程的试卷数，章节数，视频数
                int paper_count = Business.Do<ITestPaper>().PaperOfCount(-1, -1, course.Cou_ID, -1, null);
                int outline_count = Business.Do<IOutline>().OutlineOfCount(course.Cou_ID, -1, null);
                int video_count = Business.Do<IOutline>().OutlineOfCount(course.Cou_ID, -1, null, true, null, null);
                Business.Do<ICourse>().CourseUpdate(course.Cou_ID,
                    new Field[] { Course._.Cou_TestCount, Course._.Cou_OutlineCount, Course._.Cou_VideoCount },
                    new object[] { paper_count, outline_count, video_count });
                //更新课程与章节下的试题数量
                Business.Do<IQuestions>().QuesCountUpdateForCourse(new long[] { course.Cou_ID });
            }
            catch { }
        }

        #endregion

    }
}
