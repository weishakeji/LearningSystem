using System;
using System.Collections.Generic;
using System.Text;
using System.Data;
using WeiSha.Core;
using Song.Entities;
using WeiSha.Data;
using Song.ServiceInterfaces;
using System.Linq;

namespace Song.ServiceImpls
{
    /// <summary>
    /// 权限管理
    /// </summary>
    public class PurviewCom : IPurview
    {
        #region 事件
        /// <summary>
        /// 当菜单项变化时，包括增删改、权限设置
        /// </summary>
        public event EventHandler OnChanged;

        #endregion
        /// <summary>
        /// 添加
        /// </summary>
        /// <param name="entity">业务实体</param>
        public void Add(Purview entity)
        {
            Gateway.Default.Save<Purview>(entity);
            //执行事件
            OnChanged?.Invoke(this, EventArgs.Empty);
        }
        /// <summary>
        /// 批量添加
        /// </summary>
        /// <param name="memberid">成员id，即权限赋予对象的id</param>
        /// <param name="mmids">管理菜单的id</param>
        /// <param name="type">成员类型</param>
        public void BatchAdd(int memberid, string[] mmids, string type)
        {
            using (DbTrans tran = Gateway.Default.BeginTrans())
            {
                try
                {
                    type = type.ToLower();
                    WhereClip wc = Purview._.Pur_Type == type;
                    //删除所有
                    switch (type)
                    {
                        case "posi":
                            tran.Delete<Purview>(wc && Purview._.Posi_Id == memberid);
                            break;
                        case "group":
                            tran.Delete<Purview>(wc && Purview._.EGrp_Id == memberid);
                            break;
                        case "depart":
                            tran.Delete<Purview>(wc && Purview._.Dep_Id == memberid);
                            break;
                        case "orglevel":
                            tran.Delete<Purview>(wc && Purview._.Olv_ID == memberid);
                            break;
                    }
                    foreach (string uid in mmids)
                    {
                        Song.Entities.Purview p = new Song.Entities.Purview();
                        p.Pur_Type = type;
                        p.MM_UID = uid;
                        switch (type)
                        {
                            case "posi":
                                p.Posi_Id = memberid;
                                break;
                            case "group":
                                p.EGrp_Id = memberid;
                                break;
                            case "depart":
                                p.Dep_Id = memberid;
                                break;
                            case "orglevel":
                                p.Olv_ID = memberid;
                                break;
                        }
                        tran.Save<Purview>(p);
                    }
                    tran.Commit();
                    //执行事件
                    OnChanged?.Invoke(this, EventArgs.Empty);
                }
                catch (Exception ex)
                {
                    tran.Rollback();
                    throw ex;
                }
            }
        }

        /// <summary>
        /// 修改
        /// </summary>
        /// <param name="entity">业务实体</param>
        public void Save(Purview entity)
        {
            Gateway.Default.Save<Purview>(entity);
            //执行事件
            OnChanged?.Invoke(this, EventArgs.Empty);
        }
        /// <summary>
        /// 删除
        /// </summary>
        /// <param name="entity">业务实体</param>
        public void Delete(Purview entity)
        {
            Gateway.Default.Delete<Purview>(entity);
            //执行事件
            OnChanged?.Invoke(this, EventArgs.Empty);
        }
        /// <summary>
        /// 根据分类、对象id删除
        /// </summary>
        /// <param name="memberId">角色或院系、组的id</param>
        /// <param name="type">用于区分不同权限分配，"Posi"角色(岗位)、"Group"组、"Depart"院系</param>
        public void Delete(int memberId, string type)
        {
            type = type.ToLower();
            WhereClip wc = Purview._.Pur_Type == type;
            switch (type)
            {
                case "posi":
                    Gateway.Default.Delete<Purview>(wc && Purview._.Posi_Id == memberId);
                    break;
                case "group":
                    Gateway.Default.Delete<Purview>(wc && Purview._.EGrp_Id == memberId);
                    break;
                case "depart":
                    Gateway.Default.Delete<Purview>(wc && Purview._.Dep_Id == memberId);
                    break;
                case "organ":
                    Gateway.Default.Delete<Purview>(wc && Purview._.Org_ID == memberId);
                    break;
                case "orglevel":
                    Gateway.Default.Delete<Purview>(wc && Purview._.Olv_ID == memberId);
                    break;
            }
            //执行事件
            OnChanged?.Invoke(this, EventArgs.Empty);
        }
        /// <summary>
        /// 删除，按主键ID；
        /// </summary>
        /// <param name="identify">实体的主键</param>
        public void Delete(int identify)
        {
            Gateway.Default.Delete<Purview>(Purview._.Pur_Id == identify);
            //执行事件
            OnChanged?.Invoke(this, EventArgs.Empty);
        }
        /// <summary>
        /// 获取单一实体对象，按主键ID；
        /// </summary>
        /// <param name="identify">实体的主键</param>
        /// <returns></returns>
        public Purview GetSingle(int identify)
        {
            return Gateway.Default.From<Purview>().Where(Purview._.Pur_Id == identify).ToFirst<Purview>();
        }
        /// <summary>
        /// 获取单一实体对象，按权限主题的id
        /// </summary>
        /// <param name="mmUid">功能菜单的id</param>
        /// <param name="type">用于区分不同权限分配，"Posi"角色(岗位)、"Group"组、"Depart"院系</param>
        /// <returns></returns>
        public Purview GetSingle4Member(string mmUid, string type)
        {
            type = type.ToLower();
            WhereClip wc = Purview._.Pur_Type == type;
            return Gateway.Default.From<Purview>().Where(wc && Purview._.MM_UID == mmUid).ToFirst<Purview>(); ;
        }
        /// <summary>
        /// 获取所有对象，按权限主题的id
        /// </summary>
        /// <param name="memberId"></param>
        /// <param name="type">用于区分不同权限分配，"Posi"角色(岗位)、"Group"组、"Depart"院系</param>
        /// <returns></returns>
        public Purview[] GetAll(int memberId, string type)
        {
            type = type.ToLower();
            Song.Entities.Purview[] pur = null;
            WhereClip wc = Purview._.Pur_Type == type;
            switch (type)
            {
                case "posi":
                    pur = Gateway.Default.From<Purview>().Where(wc && Purview._.Posi_Id == memberId).ToArray<Purview>();
                    break;
                case "group":
                    pur = Gateway.Default.From<Purview>().Where(wc && Purview._.EGrp_Id == memberId).ToArray<Purview>();
                    break;
                case "depart":
                    pur = Gateway.Default.From<Purview>().Where(wc && Purview._.Dep_Id == memberId).ToArray<Purview>();
                    break;
                case "organ":
                    pur = Gateway.Default.From<Purview>().Where(wc && Purview._.Org_ID == memberId).ToArray<Purview>();
                    break;
                case "orglevel":
                    pur = Gateway.Default.From<Purview>().Where(wc && Purview._.Olv_ID == memberId).ToArray<Purview>();
                    if (pur.Length < 1)
                    {
                        pur = Gateway.Default.From<Purview>().Where(Purview._.Pur_Type == "organ" && Purview._.Org_ID == -1).ToArray<Purview>();
                    }
                    break;
            }
            return pur;
        }

        ///// <summary>
        ///// 获取某个员工所拥用的全部操作权限，包括所在组、所属角色、所在院系的所有权限
        ///// </summary>
        ///// <param name="accid"></param>
        ///// <returns></returns>
        //public ManageMenu[] GetAll4Emplyee(int accid)
        //{
        //    //以下代码，先取员工所在组的权限；
        //    //员工所属角色权限
        //    //员工所在院系的权限
        //    string sql = @"select * from 
        //        (select [mm].* from [ManageMenu] as mm inner join
        //        (SELECT [pu].* from [EmpGroup] as em inner join [Purview] as pu on ([em].EGrp_Id=[pu].EGrp_Id)
        //        where [pu].EGrp_Id in
        //        (Select [ea].EGrp_Id from [EmpAccount] as e inner join [EmpAcc_Group] as ea 
        //        on ([e].Acc_Id=[ea].Acc_Id)
        //        where [ea].Acc_Id={{acid}})  and [em].EGrp_IsUse=true
        //        ) as p 
        //        on ([mm].MM_uId=[p].MM_uId)

        //        UNION

        //        SELECT [mm].*
        //        FROM [ManageMenu] AS mm INNER JOIN 
        //        (SELECT [pu].* from [Position] as po inner join [Purview] as pu on ([po].Posi_Id=[pu].Posi_Id)
        //        where [pu].Posi_id = (Select [Posi_Id] from [EmpAccount] where [Acc_Id]={{acid}})  and [po].Posi_IsUse=true)  AS p ON ([mm].MM_uId=[p].MM_uId)

        //        UNION 

        //        SELECT [mm].*
        //        FROM [ManageMenu] AS mm INNER JOIN (SELECT [pu].* from [Depart] as d inner join [Purview] as pu on ([d].Dep_Id=[pu].Dep_Id)
        //        where [pu].Dep_Id =
        //        (Select [Dep_Id] from [EmpAccount] where [Acc_Id]={{acid}})  and [d].Dep_IsUse=true)  AS p ON ([mm].MM_uId=[p].MM_uId)
        //        ) as tm where MM_IsUse=true";
        //    sql = sql.Replace("{{acid}}", accid.ToString());
        //    return Gateway.Default.FromSql(sql).ToArray<ManageMenu>();
        //}


        ///// <summary>
        ///// 某个机构的权限
        ///// </summary>
        ///// <param name="orgid"></param>
        ///// <returns></returns>
        //public ManageMenu[] GetAll4Org(int orgid)
        //{
        //    //取当前机构等级
        //    object objid = Gateway.Default.Max<Organization>(Organization._.Olv_ID, 
        //        Organization._.Org_ID == orgid && Organization._.Org_IsUse==true && Organization._.Org_IsPass==true);
        //    int olv = objid is int ? (int)objid : 0;
        //    if (olv == 0) return null;
        //    //判断当前机构等级是否可用
        //    objid = Gateway.Default.Max<OrganLevel>(OrganLevel._.Olv_ID, OrganLevel._.Olv_IsUse == true && OrganLevel._.Olv_ID == olv);
        //    olv = objid is int ? (int)objid : 0;
        //    if (olv == 0) return null;
        //    //当前机构是否有权限
        //    int num = Gateway.Default.Count<Purview>(Purview._.Pur_Type == "orglevel" && Purview._.Olv_ID == olv);
        //    string sql = "";
        //    if (num < 1)
        //    {
        //        //如果当前机构等级没有设置权限，则返回基础权限
        //        //return GetOrganPurview();
        //        return null;
        //    }
        //    else
        //    {
        //        //获取当前机构等级的权限，与基础专权为交集
        //        sql = @"select m2.* from
        //            (select [mm].* from [ManageMenu] as mm inner join [Purview] as pur on mm.mm_id=pur.mm_id
        //            where pur.org_id={orgid}
        //            UNION ALL
        //            select [mm].* from [ManageMenu] as mm inner join [Purview] as pur on mm.mm_id=pur.mm_id
        //            where pur.olv_id={olvid} ) as m2  where m2.mm_isuse=true order by m2.mm_tax asc";
        //        sql = sql.Replace("{orgid}", orgid.ToString());
        //        sql = sql.Replace("{olvid}", olv.ToString());
        //    }
        //    ////如果不是access，就是sqlserver
        //    //if (WeiSha.Core.Server.DatabaseType != "Access")
        //    //    sql = sql.Replace("true", "1");
        //    return Gateway.Default.FromSql(sql).ToArray<ManageMenu>();
        //}
        ///// <summary>
        ///// 获取机构的某一个根菜单项的权限
        ///// </summary>
        ///// <param name="orgid"></param>
        ///// <param name="marker">例如教师管理teacher,学生管理student,机构管理organAdmin</param>
        ///// <returns></returns>
        //public ManageMenu[] GetAll4Org(int orgid, string marker)
        //{
        //    if (string.IsNullOrWhiteSpace(marker)) return this.GetAll4Org(orgid);
        //    //取当前机构等级
        //    object objid = Gateway.Default.Max<Organization>(Organization._.Olv_ID,
        //        Organization._.Org_ID == orgid && Organization._.Org_IsUse == true && Organization._.Org_IsPass == true);
        //    int olv = objid is int ? (int)objid : 0;
        //    if (olv == 0) return null;
        //    //判断当前机构等级是否可用
        //    objid = Gateway.Default.Max<OrganLevel>(OrganLevel._.Olv_ID, OrganLevel._.Olv_IsUse == true && OrganLevel._.Olv_ID == olv);
        //    olv = objid is int ? (int)objid : 0;
        //    if (olv == 0) return null;
        //    //当前机构是否有权限
        //    int num = Gateway.Default.Count<Purview>(Purview._.Pur_Type == "orglevel" && Purview._.Olv_ID == olv);
        //    string sql = "";
        //    if (num < 1)
        //    {
        //        //如果当前机构等级没有设置权限，则返回基础权限
        //        //return GetOrganPurview(marker);
        //        return null;
        //    }
        //    else
        //    {
        //        //根菜单项
        //        ManageMenu root = Gateway.Default.From<ManageMenu>().Where(ManageMenu._.MM_Marker == marker && ManageMenu._.MM_PatId == 0).ToFirst<ManageMenu>();
        //        int rootid = root == null ? 0 : (int)root.MM_Root;
        //        //获取当前机构等级的权限，与基础专权为交集
        //        sql = @"select m2.* from
        //            (select [mm].* from [ManageMenu] as mm inner join [Purview] as pur on mm.mm_id=pur.mm_id
        //            where pur.org_id={orgid}
        //            UNION ALL
        //            select [mm].* from [ManageMenu] as mm inner join [Purview] as pur on mm.mm_id=pur.mm_id
        //            where pur.olv_id={olvid}) as m2
        //           where m2.mm_isuse=true and m2.mm_root={root} order by m2.mm_tax asc";
        //        sql = sql.Replace("{orgid}", orgid.ToString());
        //        sql = sql.Replace("{olvid}", olv.ToString());
        //        sql = sql.Replace("{root}", rootid.ToString());
        //    }
        //    ////如果不是access，就是sqlserver
        //    //if (WeiSha.Core.Server.DatabaseType != "Access")
        //    //    sql = sql.Replace("true", "1");
        //    return Gateway.Default.FromSql(sql).ToArray<ManageMenu>();
        //}


        /// <summary>
        /// 获取机构的基础权限，如果不设置机构所在等级的所权，则获取此权限
        /// </summary>
        /// <returns></returns>
        public List<Purview> OrganLevelPurview(int lvid)
        {
            return Gateway.Default.From<Purview>().Where(Purview._.Olv_ID == lvid).ToList<Purview>();
        }
        /// <summary>
        /// 岗位的权限
        /// </summary>
        /// <param name="posid">岗位的id</param>
        /// <returns></returns>
        public List<Purview> PositionPurview(int posid)
        {
            return Gateway.Default.From<Purview>().Where(Purview._.Posi_Id == posid).ToList<Purview>();
        }
        /// <summary>
        /// 获取机构的某一个根菜单项的权限
        /// </summary>
        /// <param name="org"></param>
        /// <param name="marker">例如教师管理teacher,学生管理student,机构管理organAdmin</param>
        /// <returns></returns>
        public List<ManageMenu> OrganPurviewMenu(Song.Entities.Organization org, string marker)
        {
            //实际选中的菜单(即权限中选中的菜单项）
            List<ManageMenu> selected = new List<ManageMenu>();
            //marker标识下的所有菜单项
            ManageMenu root = Gateway.Default.From<ManageMenu>().Where(ManageMenu._.MM_Marker == marker && ManageMenu._.MM_PatId == "0").ToFirst<ManageMenu>();
            List<ManageMenu> mms = Business.Do<IManageMenu>().GetFunctionMenu(root.MM_UID, true, false);
            if (mms == null || mms.Count < 1) return selected;
            else if(!mms.Exists(x => x.MM_Id == root.MM_Id)) mms.Add(root);

            //在权限表中记录的MM_UID
            List<Purview> purview = Gateway.Default.From<Purview>().Where(Purview._.Olv_ID == org.Olv_ID).ToList<Purview>();
            if (purview == null || purview.Count < 1) return mms;

            //如果设置了权限，则按权限进行过滤
            foreach (Purview p in purview)
            {
                //当前菜单的所有父级（因为Purview表中记录了最底一级菜单，所以要上溯直到root菜单）
                List<ManageMenu> parents = new List<ManageMenu>();
                string uid = p.MM_UID;
                while (uid != root.MM_UID)
                {
                    ManageMenu mm = mms.Find(i => i.MM_UID == uid);
                    if (mm == null) break;
                    parents.Add(mm);
                    uid = mm.MM_PatId;
                }
                //将当前菜单所有父级菜单添加到selected
                foreach (ManageMenu m in parents)
                {
                    if (selected.Exists(i => i.MM_UID == m.MM_UID)) continue;
                    selected.Add(m);
                }
            }
            if (!selected.Exists(x => x.MM_Id == root.MM_Id)) selected.Insert(0, root);
            //
            return selected.Count<1 || (selected.Count==1 && selected[0].MM_Id == root.MM_Id) ? mms : selected;
        }
        /// <summary>
        /// 获取某机构的某一个根菜单项的权限
        /// </summary>
        /// <param name="orgid">机构id</param>
        /// <param name="marker">例如教师管理teacher,学生管理student,机构管理organAdmin</param>
        /// <returns></returns>
        public List<ManageMenu> OrganPurviewMenu(int orgid, string marker)
        {
            Organization org = Business.Do<IOrganization>().OrgSingle(orgid);
            return this.OrganPurviewMenu(org, marker);
        }
        /// <summary>
        /// 岗位的管理菜单
        /// </summary>
        /// <param name="posi">岗位对象</param>
        /// <returns></returns>
        public List<ManageMenu> PosiPurviewMenu(Position posi)
        {
            if (posi == null) return null;
            //如果是管理岗，则取所有菜单
            if (posi.Posi_IsAdmin) return this.OrganPurviewMenu(posi.Org_ID, "organAdmin");
            //
            //当前岗位的权限
            List<Purview> purview = Gateway.Default.From<Purview>().Where(Purview._.Posi_Id == posi.Posi_Id).ToList<Purview>();
            if (purview == null || purview.Count < 1) return null;

            //实际选中的菜单(即权限中选中的菜单项）
            List<ManageMenu> selected = new List<ManageMenu>();
            //marker标识下的所有菜单项
            ManageMenu root = Gateway.Default.From<ManageMenu>().Where(ManageMenu._.MM_Marker == "organAdmin" && ManageMenu._.MM_PatId == "0").ToFirst<ManageMenu>();
            List<ManageMenu> mms = Business.Do<IManageMenu>().GetFunctionMenu(root.MM_UID, true, false);
            if (mms == null || mms.Count < 1) return selected;
            else if (!mms.Exists(x => x.MM_Id == root.MM_Id)) mms.Add(root);
           

            //如果设置了权限，则按权限进行过滤
            foreach (Purview p in purview)
            {
                //当前菜单的所有父级（因为Purview表中记录了最底一级菜单，所以要上溯直到root菜单）
                List<ManageMenu> parents = new List<ManageMenu>();
                string uid = p.MM_UID;
                while (uid != root.MM_UID)
                {
                    ManageMenu mm = mms.Find(i => i.MM_UID == uid);
                    if (mm == null) break;
                    parents.Add(mm);
                    uid = mm.MM_PatId;
                }
                //将当前菜单所有父级菜单添加到selected
                foreach (ManageMenu m in parents)
                {
                    if (selected.Exists(i => i.MM_UID == m.MM_UID)) continue;
                    selected.Add(m);
                }
            }
            if (!selected.Exists(x => x.MM_Id == root.MM_Id)) selected.Insert(0, root);
            //
            List<ManageMenu> results = selected.Count < 1 || (selected.Count == 1 && selected[0].MM_Id == root.MM_Id) ? mms : selected;
            if (results == null) return null;
            return results.OrderBy(m => m.MM_Order).ToList();
        }
        /// <summary>
        /// 岗位的管理菜单
        /// </summary>
        /// <param name="posid">岗位对象的id</param>
        /// <returns></returns>
        public List<ManageMenu> PosiPurviewMenu(int posid)
        {
            Position posi = Gateway.Default.From<Position>().Where(Position._.Posi_Id == posid).ToFirst<Position>();
            return PosiPurviewMenu(posi);
        }
    }
}
