using System;
using System.Collections.Generic;
using System.Text;
using System.Data;
using System.Data.Common;
using System.Linq;
using System.IO;
using System.Xml;

using WeiSha.Data;
using WeiSha.Core;
using Song.Entities;
using Song.ServiceInterfaces;

using NPOI.HSSF.UserModel;
using NPOI.SS.UserModel;
using Newtonsoft.Json.Linq;
using NPOI.XSSF.UserModel;

namespace Song.ServiceImpls
{
    public class TeacherCom : ITeacher
    {

        #region 教师管理
        public int TeacherAdd(Teacher entity)
        {
            entity.Th_CrtTime = DateTime.Now;
            entity.Th_IsUse = true;
            Song.Entities.Organization org = Business.Do<IOrganization>().OrganCurrent();
            if (org != null)
            {
                entity.Org_ID = org.Org_ID;
                entity.Org_Name = org.Org_Name;
            }
            //教师职称
            Song.Entities.TeacherSort title = this.SortSingle(entity.Ths_ID);
            if (title == null) title = this.SortDefault(entity.Org_ID);
            if (title != null)
            {
                entity.Ths_ID = title.Ths_ID;
                entity.Ths_Name = title.Ths_Name;
            }
            //如果账号为空
            if (string.IsNullOrWhiteSpace(entity.Th_AccName))
            {
                if (!string.IsNullOrWhiteSpace(entity.Th_PhoneMobi))
                {
                    entity.Th_AccName = entity.Th_PhoneMobi;
                }
                else
                {
                    entity.Th_AccName = WeiSha.Core.Request.UniqueID();
                }
            }
            //如果密码不为空
            if (!string.IsNullOrWhiteSpace(entity.Th_Pw))                
                entity.Th_Pw = new WeiSha.Core.Param.Method.ConvertToAnyValue(entity.Th_Pw).MD5;
            int row= Gateway.Default.Save<Teacher>(entity);
            //刷新教师分组的统计数据
            Business.Do<ITeacher>().SortUpdateCount(entity.Ths_ID);
            return row;
        }
        public bool TeacherCreateAccount(Teacher entity)
        {
            Song.Entities.Accounts acc = null;
            if (entity.Ac_ID > 0) acc = Gateway.Default.From<Accounts>().Where(Accounts._.Ac_ID == entity.Ac_ID).ToFirst<Accounts>();
            if (acc==null && !string.IsNullOrWhiteSpace(entity.Th_AccName)) 
                acc = Gateway.Default.From<Accounts>().Where(Accounts._.Ac_AccName == entity.Th_AccName).ToFirst<Accounts>();
            if (acc == null && !string.IsNullOrWhiteSpace(entity.Ac_UID))
                acc = Gateway.Default.From<Accounts>().Where(Accounts._.Ac_UID == entity.Ac_UID).ToFirst<Accounts>();
            if (acc != null)
            {
                Gateway.Default.Update<Teacher>(new Field[] { 
                    Teacher._.Ac_ID, Teacher._.Ac_UID }, 
                    new object[] { acc.Ac_ID,acc.Ac_UID }, Teacher._.Th_AccName == acc.Ac_AccName);
                return true;
            }
            //创建学员账号
            acc = new Accounts();
            acc.Ac_AccName = entity.Th_AccName;
            acc.Ac_Name = entity.Th_Name;
            acc.Ac_IsTeacher = true;
            acc.Ac_IsUse = true;
            acc.Ac_IsPass = true;
            acc.Ac_MobiTel1 = entity.Th_PhoneMobi;
               
            int acid = Business.Do<IAccounts>().AccountsAdd(acc);
            Gateway.Default.Update<Teacher>(new Field[] {
                    Teacher._.Ac_ID, Teacher._.Ac_UID },
                   new object[] { acc.Ac_ID, acc.Ac_UID }, Teacher._.Th_AccName == acc.Ac_AccName);
            return false;
        }
        public void TeacherSave(Teacher entity){

            //如果密码不为空
            //if (string.IsNullOrWhiteSpace(entity.Th_Pw))
            //    entity.Th_Pw = new WeiSha.Core.Param.Method.ConvertToAnyValue(entity.Th_Pw).MD5;  

            //教师职称
            Song.Entities.TeacherSort title = this.SortSingle(entity.Ths_ID);
            if (title == null) title = this.SortDefault(entity.Org_ID);
            if (title != null)
            {
                entity.Ths_ID = title.Ths_ID;
                entity.Ths_Name = title.Ths_Name;
            }
            //如果身份证不为空，则解析生日
            if (!string.IsNullOrWhiteSpace(entity.Th_IDCardNumber))
            {
                try
                {
                    IDCardNumber card = IDCardNumber.Get(entity.Th_IDCardNumber);
                    entity.Th_Age = card.Birthday.Year;
                    entity.Th_Gender = card.Gender;
                    entity.Th_Birthday = card.Birthday;
                    entity.Th_Native = card.Province + "," + card.City + "," + card.District;
                    entity.Th_IDCardNumber = card.CardNumber;
                }
                catch (Exception ex)
                {
                    throw ex;
                }
            }
            else
            {
                //如果用户自己设置了年龄，则记录出生年份
                if (entity.Th_Age > 0) entity.Th_Age = DateTime.Now.Year - entity.Th_Age;
                //计算年龄，如果设置了生日，则自动计算出生年月
                if (entity.Th_Birthday > DateTime.Now.AddYears(-100))
                    entity.Th_Age = entity.Th_Birthday.Year;
            }
            using (DbTrans tran = Gateway.Default.BeginTrans())
            {
                try
                {
                    //获取原有数据
                    Teacher old = tran.From<Teacher>().Where(Teacher._.Th_ID == entity.Th_ID).ToFirst<Teacher>();                  

                    tran.Save<Teacher>(entity);
                    //同步课程表中的教师名称
                    tran.Update<Course>(new Field[] { Course._.Th_Name }, new object[] { entity.Th_Name }, Course._.Th_ID == entity.Th_ID);
                    //同步教师评价中的名称
                    tran.Update<TeacherComment>(new Field[] { TeacherComment._.Th_Name }, new object[] { entity.Th_Name }, TeacherComment._.Th_ID == entity.Th_ID);
                    tran.Update<Accounts>(new Field[] { Accounts._.Ac_Gender, Accounts._.Ac_Birthday, Accounts._.Ac_IDCardNumber, Accounts._.Ac_Nation, Accounts._.Ac_Native },
                        new object[] { entity.Th_Gender, entity.Th_Birthday, entity.Th_IDCardNumber, entity.Th_Nation, entity.Th_Native }, Accounts._.Ac_ID == entity.Ac_ID);
                    tran.Commit();
                    //更新学员组的学员数量
                    if (old.Ths_ID != entity.Ths_ID)
                    {
                        Business.Do<ITeacher>().SortUpdateCount(new List<long> { entity.Ths_ID, old.Ths_ID });
                    }
                }
                catch (Exception ex)
                {
                    tran.Rollback();
                    throw ex;
                }              
            }
        }
        /// <summary>
        /// 导入教师信息
        /// </summary>
        public void TeacherInput(Teacher teacher, JArray mathing)
        {
            Teacher th = this.IsTeacherExist(teacher.Org_ID, teacher);
            if (th == null) th = teacher;
            else
            {
                //数据库字段的名称
                List<string> fields = new List<string>();
                for (int i = 0; i < mathing.Count; i++)
                    fields.Add(mathing[i]["field"].ToString());
                th.Copy<Teacher>(teacher, string.Join(",", fields));
            }
            //关联的账号
            Song.Entities.Accounts acc = Business.Do<IAccounts>().IsAccountsExist(teacher.Th_AccName);
            if (acc == null)
            {
                acc = new Accounts();
                acc.Org_ID= teacher.Org_ID;
                acc.Ac_AccName = teacher.Th_AccName;
                acc.Ac_Name = teacher.Th_Name;
                acc.Ac_IsTeacher = true;
                acc.Ac_IsUse = true;
                acc.Ac_IsPass = true;
                acc.Ac_MobiTel2 = teacher.Th_PhoneMobi;
                acc.Ac_Pw = new WeiSha.Core.Param.Method.ConvertToAnyValue(teacher.Th_Pw).MD5;    //密码     
                acc.Ac_Birthday = teacher.Th_Birthday;
                acc.Ac_Qq = teacher.Th_Qq;
                acc.Ac_Email = teacher.Th_Email;
                acc.Ac_IDCardNumber = teacher.Th_IDCardNumber;  //身份证  
                teacher.Ac_ID = Business.Do<IAccounts>().AccountsAdd(acc, false);
            }
            else
            {
                acc.Ac_Name = teacher.Th_Name;
                acc.Ac_AccName = teacher.Th_AccName;
                acc.Ac_IsTeacher = true;
            }
            acc.Ac_IsPass = teacher.Th_IsPass = true;
            teacher.Th_IsShow = true;
            teacher.Org_ID = acc.Org_ID;
            acc.Ac_IsUse = teacher.Th_IsUse = true;

            Gateway.Default.Save<Teacher>(teacher);

        }
        public int TeacherUpdate(int id, Field[] fiels, object[] objs)
        {
            return Gateway.Default.Update<Teacher>(fiels, objs, Teacher._.Th_ID == id);
        }
        public int TeacherDelete(int identify)
        {
            Song.Entities.Teacher th = this.TeacherSingle(identify);
            if (th == null) return 0;
            return this.TeacherDelete(th);   
        }

        public int TeacherDelete(Teacher entity)
        {
            using (DbTrans tran = Gateway.Default.BeginTrans())
            {
                return TeacherDelete(entity, tran, true);
            }
        }
        /// <summary>
        /// 删除教师
        /// </summary>
        /// <param name="entity">教师数据实体</param>
        /// <param name="tran">事务</param>
        /// <param name="updateAccount">是否更新账号accounts表中的状态，true为更新，当教师删除后账号不具有教师角色</param>
        public int TeacherDelete(Teacher entity, DbTrans tran, bool updateAccount)
        {
            if (tran == null) tran = Gateway.Default.BeginTrans();
            int i = 0;
            try
            {
                i = tran.Delete<Teacher>(Teacher._.Th_ID == entity.Th_ID);
                tran.Delete<TeacherHistory>(TeacherHistory._.Th_ID == entity.Th_ID);
                if (updateAccount)
                {
                    tran.Update<Accounts>(new Field[] { Accounts._.Ac_IsTeacher }, new object[] { false }, Accounts._.Ac_ID == entity.Ac_ID);
                }

                WeiSha.Core.Upload.Get["Teacher"].DeleteFile(entity.Th_Photo);
                WeiSha.Core.Upload.Get["Teacher"].DeleteDirectory(entity.Th_ID.ToString());
                tran.Commit();               
            }
            catch (Exception ex)
            {
                tran.Rollback();
                throw ex;
            }
            return i;
        }
        public Teacher TeacherSingle(int identify)
        {
            return Gateway.Default.From<Teacher>().Where(Teacher._.Th_ID == identify).ToFirst<Teacher>();
        }

        /// <summary>
        /// 获取单一实体对象，按学员id；
        /// </summary>
        /// <param name="accid"></param>
        /// <returns></returns>
        public Teacher TeacherForAccount(int accid)
        {
            return Gateway.Default.From<Teacher>().Where(Teacher._.Ac_ID == accid).ToFirst<Teacher>();
        }

        public Teacher TeacherSingle(string accname, string pw, int orgid)
        {
            pw = new WeiSha.Core.Param.Method.ConvertToAnyValue(pw).MD5;
            WhereClip wc = new WhereClip();
            if (orgid > 0) wc.And(Teacher._.Org_ID == orgid);
            wc.And(Teacher._.Th_AccName == accname || Teacher._.Th_IDCardNumber == accname);
            wc.And(Teacher._.Th_Pw == pw);
            return Gateway.Default.From<Teacher>().Where(wc).ToFirst<Teacher>();
        }
        /// <summary>
        /// 教师登录
        /// </summary>
        /// <param name="acc">账号，或身份证，或手机</param>
        /// <param name="pw">密码</param>
        /// <param name="orgid"></param>
        /// <returns></returns>
        public Teacher TeacherLogin(string acc, string pw, int orgid)
        {
            WhereClip wc = Teacher._.Org_ID == orgid && Teacher._.Th_IsUse == true && Teacher._.Th_IsPass == true;
            wc.And(Teacher._.Th_Pw == new WeiSha.Core.Param.Method.ConvertToAnyValue(pw).MD5);
            Song.Entities.Teacher entity = null;
            if (entity == null) entity = Gateway.Default.From<Teacher>().Where(wc && Teacher._.Th_AccName == acc).ToFirst<Teacher>();
            if (entity == null) entity = Gateway.Default.From<Teacher>().Where(wc && Teacher._.Th_PhoneMobi == acc).ToFirst<Teacher>();
            if (entity == null) entity = Gateway.Default.From<Teacher>().Where(wc && Teacher._.Th_IDCardNumber == acc).ToFirst<Teacher>();            
            return entity;
        }
        public Teacher IsTeacherExist(int orgid, string accname)
        {
            Teacher mm = Gateway.Default.From<Teacher>()
                .Where(Teacher._.Org_ID == orgid && Teacher._.Th_AccName == accname).ToFirst<Teacher>();
            if (mm == null) return null;
            //如果是一个已经存在的对象，则不匹配自己
            mm = Gateway.Default.From<Teacher>()
                   .Where(Teacher._.Org_ID == orgid && Teacher._.Th_AccName == accname && Teacher._.Th_ID != mm.Th_ID)
                   .ToFirst<Teacher>();
            return mm;
        }
        public Teacher IsTeacherExist(int orgid, Teacher entity)
        {
            WhereClip wc = Teacher._.Org_ID == orgid;
            if (orgid > 0) wc &= Teacher._.Th_AccName == entity.Th_AccName;
            wc &= Teacher._.Th_ID != entity.Th_ID;
            return Gateway.Default.From<Teacher>().Where(wc).ToFirst<Teacher>();            
        }
        public Teacher[] TeacherAll(int orgid, bool? isUse)
        {
            WhereClip wc = new WhereClip();
            if (orgid > 0) wc.And(Teacher._.Org_ID == orgid);
            if (isUse != null) wc.And(Teacher._.Th_IsUse == isUse);
            return Gateway.Default.From<Teacher>().Where(wc).OrderBy(Teacher._.Th_RegTime.Desc).ToArray<Teacher>();
        }

        public Teacher[] TeacherCount(int orgid, bool? isUse, int count)
        {
            WhereClip wc = new WhereClip();
            if (orgid > 0) wc.And(Teacher._.Org_ID == orgid);
            if (isUse != null) wc.And(Teacher._.Th_IsUse == isUse);
            count = count > 0 ? count : int.MaxValue;
            return Gateway.Default.From<Teacher>().Where(wc).OrderBy(Teacher._.Th_RegTime.Desc).ToArray<Teacher>(count);
        }

        public int TeacherOfCount(int orgid, bool? isUse)
        {
            WhereClip wc = new WhereClip();
            if (orgid > 0) wc.And(Teacher._.Org_ID == orgid);
            if (isUse != null) wc.And(Teacher._.Th_IsUse == isUse);          
            return Gateway.Default.Count<Teacher>(wc);
        }
        /// <summary>
        /// 教师的课程数
        /// </summary>
        public int CourseCount(int thid)
        {
            WhereClip wc = new WhereClip();
            if (thid > 0) wc.And(Course._.Th_ID == thid);         
            return Gateway.Default.Count<Course>(wc);
        }
        /// <summary>
        /// 导出Excel格式的教师信息
        /// </summary>
        /// <param name="path">导出文件的路径（服务器端）</param>
        /// <param name="orgid">机构id</param>
        /// <param name="sortid">教师分组id，小于0为全部</param>
        /// <returns></returns>
        public string TeacherExport4Excel(string path, int orgid, int sortid)
        {
            HSSFWorkbook hssfworkbook = new HSSFWorkbook();
            //xml配置文件
            XmlDocument xmldoc = new XmlDocument();
            string confing = WeiSha.Core.App.Get["ExcelInputConfig"].VirtualPath + "教师信息.xml";
            xmldoc.Load(WeiSha.Core.Server.MapPath(confing));
            XmlNodeList nodes = xmldoc.GetElementsByTagName("item");
            //创建工作簿对象
            ISheet sheet = hssfworkbook.CreateSheet("教师信息");
            //sheet.DefaultColumnWidth = 30;
            //创建数据行对象
            IRow rowHead = sheet.CreateRow(0);
            for (int i = 0; i < nodes.Count; i++)
            {
                string exExport = nodes[i].Attributes["export"] != null ? nodes[i].Attributes["export"].Value : ""; //是否导出
                if (exExport.ToLower() == "false") continue;
                rowHead.CreateCell(i).SetCellValue(nodes[i].Attributes["Column"].Value);
            }
            //生成数据行
            ICellStyle style_size = hssfworkbook.CreateCellStyle();
            style_size.WrapText = true;
            WhereClip wc = Teacher._.Org_ID == orgid;
            if (sortid >= 0) wc.And(Teacher._.Ths_ID == sortid);
            Teacher[] Teachers = Gateway.Default.From<Teacher>().Where(wc).OrderBy(Teacher._.Th_RegTime.Desc).ToArray<Teacher>();
            for (int i = 0; i < Teachers.Length; i++)
                Teachers[i].Th_Intro = WeiSha.Core.HTML.ClearTag(Teachers[i].Th_Intro);
            for (int i = 0; i < Teachers.Length; i++)
            {
                IRow row = sheet.CreateRow(i + 1);
                for (int j = 0; j < nodes.Count; j++)
                {
                    Type type = Teachers[i].GetType();
                    System.Reflection.PropertyInfo propertyInfo = type.GetProperty(nodes[j].Attributes["Field"].Value); //获取指定名称的属性
                    object obj = propertyInfo.GetValue(Teachers[i], null);
                    if (obj != null)
                    {
                        string exExport = nodes[j].Attributes["export"] != null ? nodes[j].Attributes["export"].Value : ""; //是否导出
                        if (exExport.ToLower() == "false") continue;
                        string format = nodes[j].Attributes["Format"] != null ? nodes[j].Attributes["Format"].Value : "";
                        string datatype = nodes[j].Attributes["DataType"] != null ? nodes[j].Attributes["DataType"].Value : "";
                        string defvalue = nodes[j].Attributes["DefautValue"] != null ? nodes[j].Attributes["DefautValue"].Value : "";
                        string value = "";
                        switch (datatype)
                        {
                            case "date":
                                DateTime tm = Convert.ToDateTime(obj);
                                value = tm > DateTime.Now.AddYears(-100) ? tm.ToString(format) : "";
                                break;
                            default:
                                value = obj.ToString();
                                break;
                        }
                        if (defvalue.Trim() != "")
                        {
                            foreach (string s in defvalue.Split('|'))
                            {
                                string h = s.Substring(0, s.IndexOf("="));
                                string f = s.Substring(s.LastIndexOf("=") + 1);
                                if (value == h) value = f;
                            }
                        }
                        row.CreateCell(j).SetCellValue(value);
                    }
                }
            }
            FileStream file = new FileStream(path, FileMode.Create);
            hssfworkbook.Write(file);
            file.Close();
            return path;
        }
        public Teacher[] TeacherPager(int orgid, int size, int index, out int countSum)
        {
            WhereClip wc = new WhereClip();
            if (orgid > 0) wc.And(Teacher._.Org_ID == orgid);
            countSum = Gateway.Default.Count<Teacher>(wc);
            index = index > 0 ? index : 1;
            return Gateway.Default.From<Teacher>().Where(wc).OrderBy(Teacher._.Th_ID.Desc).ToArray<Teacher>(size, (index - 1) * size);
        }

        public Teacher[] TeacherPager(int orgid, int thsid, int gender, bool? isUse, bool? isShow, string searName, string phone, string acc, string idcard, string order, int size, int index, out int countSum)
        {
            WhereClip wc = new WhereClip();
            if (orgid > 0) wc.And(Teacher._.Org_ID == orgid);
            if (thsid > 0) wc.And(Teacher._.Ths_ID == thsid);
            if (isUse != null) wc.And(Teacher._.Th_IsUse == (bool)isUse);
            if (isShow != null) wc.And(Teacher._.Th_IsShow == (bool)isShow);
            if (gender >=0) wc.And(Teacher._.Th_Gender == gender);
            if (!string.IsNullOrWhiteSpace(acc)) wc.And(Teacher._.Th_AccName.Contains(acc));
            if (!string.IsNullOrWhiteSpace(searName)) wc.And(Teacher._.Th_Name.Contains(searName));
            if (!string.IsNullOrWhiteSpace(idcard)) wc.And(Teacher._.Th_IDCardNumber.Contains(idcard));
            if (!string.IsNullOrWhiteSpace(phone))
            {
                WhereClip wcphone = new WhereClip();
                wcphone.Or(Teacher._.Th_Phone.Contains(phone));
                wcphone.Or(Teacher._.Th_PhoneMobi.Contains(phone));
                wc.And(wcphone);
            }
            //排序方式
            OrderByClip orderByClip = new OrderByClip();
            if (!string.IsNullOrWhiteSpace(order)) orderByClip = Teacher._.Th_Pinyin.Asc;
             countSum = Gateway.Default.Count<Teacher>(wc);
            index = index > 0 ? index : 1;
            return Gateway.Default.From<Teacher>().Where(wc).OrderBy(orderByClip && Teacher._.Th_ID.Desc).ToArray<Teacher>(size, (index - 1) * size);
        }
        #endregion

        #region 教师分类
        public void SortAdd(TeacherSort entity)
        {
            Song.Entities.Organization org = Business.Do<IOrganization>().OrganCurrent();                    
            if (org != null)
            {
                entity.Org_ID = org.Org_ID;
                entity.Org_Name = org.Org_Name;
            }
            //添加对象，并设置排序号
            object obj = Gateway.Default.Max<TeacherSort>(TeacherSort._.Ths_Order, TeacherSort._.Org_ID == org.Org_ID);
            entity.Ths_Order = obj != null ? Convert.ToInt32(obj) + 1 : 0;
            Gateway.Default.Save<TeacherSort>(entity);
        }

        public void SortSave(TeacherSort entity)
        {
            using (DbTrans tran = Gateway.Default.BeginTrans())
            {
                try
                {
                    if (entity.Ths_IsDefault)
                    {
                        tran.Update<TeacherSort>(new Field[] { TeacherSort._.Ths_IsDefault }, new object[] { false },
                            TeacherSort._.Ths_ID != entity.Ths_ID && TeacherSort._.Org_ID == entity.Org_ID);
                    }
                    tran.Save<TeacherSort>(entity);
                    tran.Update<Teacher>(new Field[] { Teacher._.Ths_Name }, new object[] { entity.Ths_Name }, Teacher._.Ths_ID == entity.Ths_ID);                    
                    tran.Commit();
                }
                catch (Exception ex)
                {
                    tran.Rollback();
                    throw ex;
                }
            }
        }

        public int SortDelete(int identify)
        {
            Teacher st = Gateway.Default.From<Teacher>().Where(Teacher._.Ths_ID == identify).ToFirst<Teacher>();
            if (st != null) throw new WeiSha.Core.ExceptionForAlert("请先删除其所属的教师信息");
            return Gateway.Default.Delete<TeacherSort>(TeacherSort._.Ths_ID == identify);
        }

        public TeacherSort SortSingle(int identify)
        {
            return Gateway.Default.From<TeacherSort>().Where(TeacherSort._.Ths_ID == identify).ToFirst<TeacherSort>();
        }

        public TeacherSort SortDefault(int orgid)
        {
            return Gateway.Default.From<TeacherSort>().Where(TeacherSort._.Org_ID == orgid && TeacherSort._.Ths_IsDefault == true).ToFirst<TeacherSort>();
        }

        public void SortSetDefault(int orgid, int identify)
        {
            using (DbTrans tran = Gateway.Default.BeginTrans())
            {
                try
                {
                    tran.Update<TeacherSort>(new Field[] { TeacherSort._.Ths_IsDefault }, new object[] { false }, TeacherSort._.Org_ID == orgid);
                    tran.Update<TeacherSort>(new Field[] { TeacherSort._.Ths_IsDefault }, new object[] { true }, TeacherSort._.Ths_ID == identify);
                    tran.Commit();
                }
                catch (Exception ex)
                {
                    tran.Rollback();
                    throw ex;
                }              
            }
        }

        public TeacherSort[] SortAll(int orgid, string search, bool? isUse)
        {
            WhereClip wc = TeacherSort._.Org_ID == orgid;
            if (isUse != null) wc.And(TeacherSort._.Ths_IsUse == isUse);
            if(!string.IsNullOrWhiteSpace(search)) wc.And(TeacherSort._.Ths_Name.Contains(search));
            return Gateway.Default.From<TeacherSort>().Where(wc).OrderBy(TeacherSort._.Ths_Order.Asc).ToArray<TeacherSort>();
        }

        public List<TeacherSort> SortCount(int orgid, bool? isUse, int count)
        {
            WhereClip wc = TeacherSort._.Org_ID == orgid;
            if (isUse != null) wc.And(TeacherSort._.Ths_IsUse == isUse);
            count = count > 0 ? count : int.MaxValue;
            return Gateway.Default.From<TeacherSort>().Where(wc).ToList<TeacherSort>(count);
        }
        public int SortTeacherCount(int sortid)
        {
            if (sortid <= 0) return 0;
            TeacherSort sort=this.SortSingle(sortid);
            if (sort == null) return 0;
            return Gateway.Default.Count<Teacher>(Teacher._.Ths_ID == sortid && Teacher._.Org_ID == sort.Org_ID);
        }

        /// <summary>
        /// 教师职称的课程数量
        /// </summary>
        /// <param name="sortid"></param>
        /// <returns></returns>
        public int SortCourseCount(int sortid)
        {
            var query = Gateway.Default.From<Teacher>()
                .LeftJoin<TeacherSort>(Teacher._.Ths_ID == TeacherSort._.Ths_ID)      // 教师表关联职称表
                .LeftJoin<Course>(Teacher._.Th_ID == Course._.Th_ID) // 教师表左关联课程表
                .Where(TeacherSort._.Ths_ID == sortid);
            return query.Count();
        }
        public TeacherSort Sort4Teacher(int thid)
        {
            Teacher st = this.TeacherSingle(thid);
            if (st == null) return null;
            return Gateway.Default.From<TeacherSort>().Where(TeacherSort._.Ths_ID == st.Ths_ID).ToFirst<TeacherSort>();
        }

        public Teacher[] Teacher4Sort(int sortid, bool? isUse)
        {
            WhereClip wc = Teacher._.Ths_ID == sortid;
            if (isUse != null) wc.And(Teacher._.Th_IsUse == isUse);
            return Gateway.Default.From<Teacher>().Where(wc).ToArray<Teacher>();
        }

        public bool SortIsExist(TeacherSort entity)
        {
            //如果是一个已经存在的对象，则不匹配自己
            TeacherSort mm = Gateway.Default.From<TeacherSort>()
                   .Where(TeacherSort._.Org_ID == entity.Org_ID && TeacherSort._.Ths_Name == entity.Ths_Name && TeacherSort._.Ths_ID != entity.Ths_ID)
                   .ToFirst<TeacherSort>();
            return mm != null;
        }

        /// <summary>
        /// 更改的排序
        /// </summary>
        /// <param name="items">实体数组</param>
        /// <returns></returns>
        public bool SortUpdateTaxis(Song.Entities.TeacherSort[] items)
        {
            using (DbTrans tran = Gateway.Default.BeginTrans())
            {
                try
                {
                    foreach (TeacherSort item in items)
                    {
                        tran.Update<TeacherSort>(
                            new Field[] { TeacherSort._.Ths_Order },
                            new object[] { item.Ths_Order },
                            TeacherSort._.Ths_ID == item.Ths_ID);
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
        /// <summary>
        /// 教师信息导出
        /// </summary>
        /// <param name="path">导出文件的路径（服务器端）</param>
        /// <param name="orgid"></param>
        /// <param name="sorts"></param>
        /// <param name="isall"></param>
        /// <param name="orgs">机构id,用逗号分隔</param>
        /// <returns></returns>
        public string Export4Excel(string path, int orgid, string sorts, bool isall)
        {
            XSSFWorkbook xssfworkbook = new XSSFWorkbook();
            //xml配置文件
            XmlDocument xmldoc = new XmlDocument();
            string confing = WeiSha.Core.App.Get["ExcelInputConfig"].VirtualPath + "教师信息.xml";
            xmldoc.Load(WeiSha.Core.Server.MapPath(confing));
            XmlNodeList itemnodes = xmldoc.GetElementsByTagName("item");
            //去除不需要导出的列
            List<XmlNode> xmlnodes = itemnodes.Cast<XmlNode>()
            .Where(n =>
            {
                var attr = n.Attributes?["export"];
                return attr == null || !string.Equals(attr.Value, "false", StringComparison.OrdinalIgnoreCase);
            }).ToList();
            //
            WhereClip wc = new WhereClip();
            if (orgid > 0) wc &= Teacher._.Org_ID == orgid;
            Teacher[] accounts = null;
            //如果没有分组信息，则取当前机构的所有
            if (string.IsNullOrWhiteSpace(sorts))
            {
                if (isall)
                {
                    accounts = Gateway.Default.From<Teacher>().Where(wc).OrderBy(Teacher._.Th_ID.Desc).ToArray<Teacher>();
                    _export4Excel_to_sheet(xssfworkbook, "教师信息", accounts, xmlnodes);
                }
                else
                {
                    wc &= Accounts._.Org_ID == orgid;
                    accounts = Gateway.Default.From<Teacher>().Where(wc && Teacher._.Ths_ID <= 0).OrderBy(Teacher._.Th_ID.Desc).ToArray<Teacher>();
                    _export4Excel_to_sheet(xssfworkbook, "未设置职称", accounts, xmlnodes);
                }
            }
            else
            {
                //按学员组生成工作簿
                foreach (string s in sorts.Split(','))
                {
                    if (string.IsNullOrWhiteSpace(s)) continue;
                    int sortid = 0;
                    int.TryParse(s, out sortid);
                    if (sortid == 0) continue;
                    //
                    Song.Entities.TeacherSort sts = Gateway.Default.From<TeacherSort>().Where(TeacherSort._.Ths_ID == sortid).ToFirst<TeacherSort>();
                    if (sts == null) continue;
                    accounts = Gateway.Default.From<Teacher>().Where(Teacher._.Org_ID == orgid && Teacher._.Ths_ID == sts.Ths_ID)
                        .OrderBy(Teacher._.Th_ID.Desc).ToArray<Teacher>();
                    _export4Excel_to_sheet(xssfworkbook, sts.Ths_Name, accounts, xmlnodes);
                }
            }

            FileStream file = new FileStream(path, FileMode.Create);
            xssfworkbook.Write(file);
            file.Close();
            return path;
        }
        private void _export4Excel_to_sheet(XSSFWorkbook xssfworkbook, string sheetName, Teacher[] accounts, List<XmlNode> nodes)
        {
            ISheet sheet = xssfworkbook.CreateSheet(sheetName);   //创建工作簿对象
                                                                  //创建数据行对象
            IRow rowHead = sheet.CreateRow(0);
            for (int i = 0; i < nodes.Count; i++)
            {
                string exExport = nodes[i].Attributes["export"] != null ? nodes[i].Attributes["export"].Value : ""; //是否导出
                if (exExport.ToLower() == "false") continue;
                rowHead.CreateCell(i).SetCellValue(nodes[i].Attributes["Column"].Value);
            }
            //生成数据行
            ICellStyle style_size = xssfworkbook.CreateCellStyle();
            style_size.WrapText = true;

            for (int i = 0; i < accounts.Length; i++)
            {
                IRow row = sheet.CreateRow(i + 1);
                for (int j = 0; j < nodes.Count; j++)
                {
                    Type type = accounts[i].GetType();
                    System.Reflection.PropertyInfo propertyInfo = type.GetProperty(nodes[j].Attributes["Field"].Value); //获取指定名称的属性
                    object obj = propertyInfo.GetValue(accounts[i], null);
                    if (obj != null)
                    {
                        string exExport = nodes[j].Attributes["export"] != null ? nodes[j].Attributes["export"].Value : ""; //是否导出
                        if (exExport.ToLower() == "false") continue;
                        string format = nodes[j].Attributes["Format"] != null ? nodes[j].Attributes["Format"].Value : "";
                        string datatype = nodes[j].Attributes["DataType"] != null ? nodes[j].Attributes["DataType"].Value : "";
                        string defvalue = nodes[j].Attributes["DefautValue"] != null ? nodes[j].Attributes["DefautValue"].Value : "";

                        string value = "";
                        switch (datatype)
                        {
                            case "date":
                                DateTime tm = Convert.ToDateTime(obj);
                                value = tm > DateTime.Now.AddYears(-100) ? tm.ToString(format) : "";
                                break;
                            default:
                                value = obj.ToString();
                                break;
                        }
                        if (defvalue.Trim() != "")
                        {
                            foreach (string s in defvalue.Split('|'))
                            {
                                string h = s.Substring(0, s.IndexOf("="));
                                string f = s.Substring(s.LastIndexOf("=") + 1);
                                if (value == h) value = f;
                            }
                        }
                        row.CreateCell(j).SetCellValue(value);
                    }
                }
            }
            return;
        }
        #endregion

        #region 统计数量
        /// <summary>
        /// 更新教师组中的教师数量
        /// </summary>
        /// <param name="stsid">教师组的ID</param>
        /// <returns></returns>
        public int SortUpdateCount(long stsid) => SortUpdateCount(new List<long> { stsid });
        /// <summary>
        /// 更新教师组中的教师数量
        /// </summary>
        /// <param name="stsid">教师组的ID</param>
        /// <returns></returns>
        public int SortUpdateCount(List<long> stsid) => SortUpdateCount(stsid, 0);
        /// <summary>
        /// 更新所有教师组的教师数量
        /// </summary>
        public int SortUpdateCount() => SortUpdateCount(new List<long>(), 0);
        /// <summary>
        /// 更新所有教师组的教师数量
        /// </summary>
        /// <param name="stsid">教师组id</param>
        /// <param name="orgid">机构id</param>
        public int SortUpdateCount(List<long> stsid, int orgid)
        {
            //机构ID的过滤条件
            string orgfilter = orgid < 1 ? "1=1" : $@"""Org_ID""={orgid}";
            var ids = stsid?.Distinct().ToList();
            // Ths_ID 是整数主键，拼接无注入风险
            string idfilte = ids.Count < 1 ? "" : $@"WHERE ""TeacherSort"".""Ths_ID"" IN ({string.Join(",", ids)})";
            //
            string sql = $@"UPDATE ""TeacherSort""
                            SET ""Ths_Count"" = (
                                SELECT COUNT(*)
                                FROM ""Teacher""
                                WHERE ""Teacher"".""Ths_ID"" = ""TeacherSort"".""Ths_ID""
                                  AND ""Teacher"".""Ths_ID"" IS NOT NULL
                                  AND {orgfilter}
                            ){idfilte}";

            return Gateway.Default.FromSql(sql).Execute();
        }
        #endregion

        #region 教师履历管理
        /// <summary>
        /// 添加教师
        /// </summary>
        /// <param name="entity">业务实体</param>
        /// <returns>如果已经存在该教师，则返回-1</returns>
        public int HistoryAdd(TeacherHistory entity)
        {
            entity.Thh_CrtTime = DateTime.Now;
            return Gateway.Default.Save<TeacherHistory>(entity);
        }
        /// <summary>
        /// 修改教师
        /// </summary>
        /// <param name="entity">业务实体</param>
        public void HistorySave(TeacherHistory entity)
        {
            Gateway.Default.Save<TeacherHistory>(entity);
        }
        /// <summary>
        /// 删除，按主键ID；
        /// </summary>
        /// <param name="identify">实体的主键</param>
        public void HistoryDelete(int identify)
        {
            Gateway.Default.Delete<TeacherHistory>(TeacherHistory._.Thh_ID==identify);
        }
        /// <summary>
        /// 获取单一实体对象，按主键ID；
        /// </summary>
        /// <param name="identify">实体的主键</param>
        /// <returns></returns>
        public TeacherHistory HistorySingle(int identify)
        {
            return Gateway.Default.From<TeacherHistory>().Where(TeacherHistory._.Thh_ID == identify).ToFirst<TeacherHistory>();
        }
        /// <summary>
        /// 获取对象；即所有网站教师；
        /// </summary>
        /// <returns></returns>
        public TeacherHistory[] HistoryAll(int thid)
        {
            WhereClip wc = TeacherHistory._.Th_ID == thid;
            return Gateway.Default.From<TeacherHistory>().Where(wc).OrderBy(TeacherHistory._.Thh_StartTime.Asc).ToArray<TeacherHistory>();
        }
        /// <summary>
        /// 获取教师
        /// </summary>
        /// <param name="thid"></param>
        /// <param name="count"></param>
        /// <returns></returns>
        public TeacherHistory[] HistoryCount(int thid, int count)
        {
            if (count < 1) return this.HistoryAll(thid);
            WhereClip wc = TeacherHistory._.Th_ID == thid;
            return Gateway.Default.From<TeacherHistory>().Where(wc).OrderBy(TeacherHistory._.Thh_StartTime.Asc).ToArray<TeacherHistory>(count);
        }
        #endregion

        #region 教师评价管理
        /// <summary>
        /// 添加教师评价
        /// </summary>
        /// <param name="entity">业务实体</param>
        /// <returns></returns>
        public int CommentAdd(TeacherComment entity)
        {
            if (entity.Org_ID < 1)
            {
                Song.Entities.Organization org = Business.Do<IOrganization>().OrganCurrent();
                entity.Org_ID = org.Org_ID;
            }
            entity.Thc_CrtTime = DateTime.Now;
            entity.Thc_IP = WeiSha.Core.Browser.IP;
            entity.Thc_Device = WeiSha.Core.Browser.IsMobile ? "Mobi" : "PC";
            return Gateway.Default.Save<TeacherComment>(entity);
        }
        /// <summary>
        /// 修改教师评价信息
        /// </summary>
        /// <param name="entity">业务实体</param>
        public void CommentSave(TeacherComment entity)
        {
            Gateway.Default.Save<TeacherComment>(entity);
        }
        /// <summary>
        /// 删除，按主键ID；
        /// </summary>
        /// <param name="identify">实体的主键</param>
        public void CommentDelete(int identify)
        {
            Gateway.Default.Delete<TeacherComment>(TeacherComment._.Thc_ID == identify);
        }
        /// <summary>
        /// 获取单一实体对象，按主键ID；
        /// </summary>
        /// <param name="identify">实体的主键</param>
        /// <returns></returns>
        public TeacherComment CommentSingle(int identify)
        {
            return Gateway.Default.From<TeacherComment>().Where(TeacherComment._.Thc_ID == identify).ToFirst<TeacherComment>();
        }
        /// <summary>
        /// 某天内，最近一次学员给教师的评价
        /// </summary>
        /// <param name="thid">教师id</param>
        /// <param name="accid">学员id</param>
        /// <param name="day">当前天数</param>
        /// <returns></returns>
        public TeacherComment CommentSingle(int thid, int accid, int day)
        {
            WhereClip wc = new WhereClip();
            if (thid > 0) wc.And(TeacherComment._.Th_ID == thid);
            if (accid > 0) wc.And(TeacherComment._.Ac_ID == accid);
            if (day > 0)
            {
                DateTime start = DateTime.Now.AddDays(-day);
                wc.And(TeacherComment._.Thc_CrtTime >= start);
            }
            return Gateway.Default.From<TeacherComment>().Where(wc).OrderBy(TeacherComment._.Thc_CrtTime.Desc).ToFirst<TeacherComment>();
        }
        /// <summary>
        /// 计算教师的评分，从当前日期之前的多少天内
        /// </summary>
        /// <param name="thid">评分教师的id</param>
        /// <param name="day">从当前日期之前的多少天内，小于或等于0表示取所有</param>
        /// <returns></returns>
        public double CommentScore(int thid, int day)
        {
            DateTime end = DateTime.Now;
            DateTime start = end.AddDays(-day);
            return CommentScore(thid, start, end);
        }
        /// <summary>
        /// 计算教师的评分，通过起始时间
        /// </summary>
        /// <param name="thid">评分教师的id</param>
        /// <param name="start">开始时间</param>
        /// <param name="end">结束时间</param>
        /// <returns></returns>
        public double CommentScore(int thid, DateTime? start, DateTime? end)
        {
            WhereClip wc = new WhereClip();
            wc.And(TeacherComment._.Thc_IsUse == true);
            if (thid > 0) wc.And(TeacherComment._.Th_ID == thid);             
            if (start != null) wc.And(TeacherComment._.Thc_CrtTime > (DateTime)start);
            if (end != null) wc.And(TeacherComment._.Thc_CrtTime <= (DateTime)end);
            //
            object obj = Gateway.Default.Avg<TeacherComment>(TeacherComment._.Thc_Score, wc);
            if (obj == null) return 0;
            double avg = 0;
            double.TryParse(obj.ToString(), out avg);
            return avg;
        }
        /// <summary>
        /// 获取教师的评价
        /// </summary>
        /// <param name="thid">教师id</param>
        /// <param name="isUse"></param>
        /// <param name="count"></param>
        /// <returns></returns>
        public TeacherComment[] CommentCount(int thid, bool? isUse, bool? isShow, int count)
        {
            WhereClip wc = new WhereClip();
            if (thid > 0) wc.And(TeacherComment._.Th_ID == thid);
            if (isUse != null) wc.And(TeacherComment._.Thc_IsUse == (bool)isUse);
            if (isShow != null) wc.And(TeacherComment._.Thc_IsShow == (bool)isShow);
            return Gateway.Default.From<TeacherComment>().Where(wc).OrderBy(TeacherComment._.Thc_CrtTime.Desc).ToArray<TeacherComment>(count);
        }
        /// <summary>
        /// 教师评分排行
        /// </summary>
        /// <param name="orgid"></param>
        /// <param name="isUse"></param>
        /// <param name="isShow"></param>
        /// <param name="count">获取个数</param>
        /// <returns></returns>
        public TeacherComment[] CommentOrder(int orgid, bool? isUse, bool? isShow, int day, int count)
        {
            WhereClip wc = new WhereClip();
            if (orgid > 0) wc.And(TeacherComment._.Org_ID == orgid);
            if (isUse != null) wc.And(TeacherComment._.Thc_IsUse == (bool)isUse);
            if (isShow != null) wc.And(TeacherComment._.Thc_IsShow == (bool)isShow);
            //时间区间
            if (day > 0)
            {
                DateTime end = DateTime.Now;
                DateTime start = end.AddDays(-day);
                if (start != null) wc.And(TeacherComment._.Thc_CrtTime > (DateTime)start);
                if (end != null) wc.And(TeacherComment._.Thc_CrtTime <= (DateTime)end);
            }
            TeacherComment[] tcs=Gateway.Default.From<TeacherComment>()
                .Select(TeacherComment._.Th_Name, TeacherComment._.Thc_Score.Avg())
                .GroupBy(TeacherComment._.Th_Name.Group).Where(wc).OrderBy(new OrderByClip("Thc_Score desc")).ToArray<TeacherComment>(count);
            foreach (TeacherComment t in tcs)
            {
                t.Thc_Score = (float)Math.Round(t.Thc_Score * 100) / 100;
            }
            return tcs;
        }
        /// <summary>
        /// 某天内，学员给教师的评价数
        /// </summary>
        /// <param name="thid">教师id</param>
        /// <param name="accid">学员id</param>
        /// <param name="day">当前天数</param>
        /// <returns></returns>
        public int CommentOfCount(int thid, int accid, int day)
        {           
            WhereClip wc = new WhereClip();
            if (thid > 0) wc.And(TeacherComment._.Th_ID == thid);
            if (accid > 0) wc.And(TeacherComment._.Ac_ID == accid);
            if (day > 0)
            {
                DateTime start = DateTime.Now.AddDays(-day);
                wc.And(TeacherComment._.Thc_CrtTime >= start);
            }
            return Gateway.Default.Count<TeacherComment>(wc);
        }
        public TeacherComment[] CommentPager(int orgid, bool? isUse, bool? isShow, int size, int index, out int countSum)
        {
            WhereClip wc = new WhereClip();
            if (orgid > 0) wc.And(TeacherComment._.Org_ID == orgid);
            if (isUse != null) wc.And(TeacherComment._.Thc_IsUse == (bool)isUse);
            if (isShow != null) wc.And(TeacherComment._.Thc_IsShow == (bool)isShow);
            countSum = Gateway.Default.Count<TeacherComment>(wc);
            index = index > 0 ? index : 1;
            return Gateway.Default.From<TeacherComment>().Where(wc).OrderBy(TeacherComment._.Thc_CrtTime.Desc).ToArray<TeacherComment>(size, (index - 1) * size);
        }
        /// <summary>
        /// 当前机构下某个教师的评价信息
        /// </summary>
        /// <param name="orgid"></param>
        /// <param name="thid">教师id</param>
        /// <param name="isUse"></param>
        /// <param name="isShow"></param>
        /// <param name="size"></param>
        /// <param name="index"></param>
        /// <param name="countSum"></param>
        /// <returns></returns>
        public TeacherComment[] CommentPager(int orgid, int thid, bool? isUse, bool? isShow, int size, int index, out int countSum)
        {
            WhereClip wc = new WhereClip();
            if (orgid > 0) wc.And(TeacherComment._.Org_ID == orgid);
            if (thid > 0) wc.And(TeacherComment._.Th_ID == thid);
            if (isUse != null) wc.And(TeacherComment._.Thc_IsUse == (bool)isUse);
            if (isShow != null) wc.And(TeacherComment._.Thc_IsShow == (bool)isShow);
            countSum = Gateway.Default.Count<TeacherComment>(wc);
            index = index > 0 ? index : 1;
            return Gateway.Default.From<TeacherComment>().Where(wc).OrderBy(TeacherComment._.Thc_CrtTime.Desc).ToArray<TeacherComment>(size, (index - 1) * size);
        }
        /// <summary>
        /// 当前机构下某个教师的评价信息
        /// </summary>
        /// <param name="orgid"></param>
        /// <param name="thname">教师姓名</param>
        /// <param name="isUse"></param>
        /// <param name="isShow"></param>
        /// <param name="size"></param>
        /// <param name="index"></param>
        /// <param name="countSum"></param>
        /// <returns></returns>
        public TeacherComment[] CommentPager(int orgid, string thname, bool? isUse, bool? isShow, int size, int index, out int countSum)
        {
            WhereClip wc = new WhereClip();
            if (orgid > 0) wc.And(TeacherComment._.Org_ID == orgid);
            if (!string.IsNullOrWhiteSpace(thname)) wc.And(TeacherComment._.Th_Name == thname);
            if (isUse != null) wc.And(TeacherComment._.Thc_IsUse == (bool)isUse);
            if (isShow != null) wc.And(TeacherComment._.Thc_IsShow == (bool)isShow);
            countSum = Gateway.Default.Count<TeacherComment>(wc);
            index = index > 0 ? index : 1;
            return Gateway.Default.From<TeacherComment>().Where(wc).OrderBy(TeacherComment._.Thc_CrtTime.Desc).ToArray<TeacherComment>(size, (index - 1) * size);
        }
        #endregion
    }
}
