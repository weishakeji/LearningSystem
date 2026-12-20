using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using Newtonsoft.Json.Linq;
using Song.Entities;
using Song.ServiceInterfaces;
using Song.ViewData.Attri;
using WeiSha.Core;

namespace Song.ViewData.Methods
{
    /// <summary>
    /// 知识库
    /// </summary>
    [HttpPut, HttpGet]
    public class Knowledge : ViewMethod, IViewAPI
    {
        #region 分类
        /// <summary>
        /// 课程知识库的分类
        /// </summary>
        /// <param name="entity"></param>
        /// <returns></returns>
        [Admin]
        [HttpPost]
        public bool SortAdd(Song.Entities.KnowledgeSort entity)
        {
            Business.Do<IKnowledge>().SortAdd(entity);
            return true;
        }
        /// <summary>
        /// 课程知识库的分类，树形
        /// </summary>
        /// <param name="couid">课程id</param>
        /// <param name="search"></param>
        /// <param name="isuse"></param>
        /// <returns></returns>
        [HttpGet]
        public JArray SortTree(long couid, string search, bool? isuse)
        {
            //顶级分类
            List<KnowledgeSort> kns = Business.Do<IKnowledge>().GetSortAll(-1, couid, search, isuse);
            return kns.Count > 0 ? _sortTree(null, kns) : null; ;
        }
        private JArray _sortTree(Song.Entities.KnowledgeSort item, List<KnowledgeSort> items)
        {
            List<Song.Entities.KnowledgeSort> childs = new List<Song.Entities.KnowledgeSort>();
            for (int i = 0; i < items.Count; i++)
            {
                Entities.KnowledgeSort m = items[i];
                if (item == null && m.Kns_PID != 0) continue;
                if (item != null && m.Kns_PID != item.Kns_ID) continue;
                childs.Add(m);
                items.RemoveAt(i);
                i--;
            }
            JArray jarr = new JArray();
            for (int i = 0; i < childs.Count; i++)
            {
                Entities.KnowledgeSort m = childs[i];
                JObject jo = m.ToJObject("", "Kns_CrtTime");
                jarr.Add(jo);
                //计算下级
                JArray charray = _sortTree(m, items);
                if (charray.Count > 0) jo.Add("children", charray);
            }
            return jarr;
        }
        /// <summary>
        /// 获取知识库分类的对象
        /// </summary>
        /// <param name="id">分类id</param>
        /// <returns></returns>
        [HttpGet]
        public Song.Entities.KnowledgeSort SortForID(long id)
        {
            return Business.Do<IKnowledge>().SortSingle(id);
        }
        /// <summary>
        /// 删除分类
        /// </summary>
        /// <param name="id">分类id</param>
        /// <returns></returns>
        [HttpDelete]
        [Teacher, Admin]
        public bool SortDelete(long id)
        {

            Business.Do<IKnowledge>().SortDelete(id);
            return true;
        }
        /// <summary>
        /// 修改知识库分类
        /// </summary>
        /// <param name="entity">分类的实体</param>
        /// <returns></returns>
        [HttpPut]
        [HttpPost]
        public bool SortModify(KnowledgeSort entity)
        {
            Song.Entities.KnowledgeSort old = Business.Do<IKnowledge>().SortSingle(entity.Kns_ID);
            if (old == null) throw new Exception("Not found entity for KnowledgeSort！");

            old.Copy<Song.Entities.KnowledgeSort>(entity);
            Business.Do<IKnowledge>().SortSave(old);
            return true;
        }
        /// <summary>
        /// 更改分类的排序
        /// </summary>
        /// <param name="items">分类的数组</param>
        /// <returns></returns>
        [HttpPost]
        [Admin]
        public bool SortUpdateTaxis(JArray items)
        {
            List<KnowledgeSort> list=new List<KnowledgeSort>();
            for (int i = 0; i < items.Count; i++)
            {
                JObject item = items[i] as JObject;
                KnowledgeSort entity = new KnowledgeSort();
                entity.Kns_ID = item["Kns_ID"].ToObject<long>();
                entity.Kns_PID = item["Kns_PID"].ToObject<long>();
                entity.Kns_Order = item["Kns_Order"].ToObject<int>();
                list.Add(entity);
            }
            Business.Do<IKnowledge>().SortUpdateTaxis(list);
            return true;
        }
        #endregion

        #region 知识内容
        /// <summary>
        /// 分页获取知识内容
        /// </summary>
        /// <param name="couid">课程id</param>
        /// <param name="kns">知识库分类id</param>
        /// <param name="isuse">是否启用</param>
        /// <param name="search">用于检索的字符串</param>
        /// <param name="size">每页多少条</param>
        /// <param name="index">第几页</param>
        /// <returns></returns>
        [HttpGet]
        public ListResult Pager(long couid, long kns, bool? isuse, string search, int size, int index)
        {
            int count;
            Song.Entities.Knowledge[] kls = null;
            kls = Business.Do<IKnowledge>().KnowledgePager(couid, kns, search, isuse, size, index, out count);
            ListResult result = new ListResult(kls);
            result.Index = index;
            result.Size = size;
            result.Total = count;
            return result;
        }
        /// <summary>
        /// 获取知识
        /// </summary>
        /// <param name="id">知识id</param>
        /// <returns></returns>
        [HttpGet]
        public Song.Entities.Knowledge ForID(long id)
        {
            return Business.Do<IKnowledge>().KnowledgeSingle(id);
        }
        /// <summary>
        /// 获取知识
        /// </summary>
        /// <param name="uid">知识id</param>
        /// <returns></returns>
        [HttpGet]
        public Song.Entities.Knowledge ForUID(string uid)
        {
            return Business.Do<IKnowledge>().KnowledgeSingle(uid);
        }
        /// <summary>
        /// 删除知识
        /// </summary>
        /// <param name="id">知识id</param>
        /// <returns></returns>
        [HttpDelete]
        [Teacher, Admin]
        public int Delete(string id)
        {
            int i = 0;
            if (string.IsNullOrWhiteSpace(id)) return i;
            List<long> list = id.ToList<long>();
            foreach (long s in list)
                i += Business.Do<IKnowledge>().KnowledgeDelete(s);
            return i;
        }
        /// <summary>
        /// 添加
        /// </summary>
        /// <param name="entity"></param>
        /// <returns></returns>
        [Admin]
        [HttpPost]
        [HtmlClear(Not = "entity")]
        public Song.Entities.Knowledge Add(Song.Entities.Knowledge entity)
        {
            Business.Do<IKnowledge>().KnowledgeAdd(entity);
            return entity;
        }
        /// <summary>
        /// 修改知识内容
        /// </summary>
        /// <param name="entity">知识的实体</param>
        /// <returns></returns>
        [HttpPut, HttpPost]
        [HtmlClear(Not = "entity")]
        public bool Modify(Song.Entities.Knowledge entity)
        {
            Song.Entities.Knowledge old = Business.Do<IKnowledge>().KnowledgeSingle(entity.Kn_ID);
            if (old == null) throw new Exception("Not found entity for Knowledge！");

            old.Copy<Song.Entities.Knowledge>(entity);
            Business.Do<IKnowledge>().KnowledgeSave(old);
            return true;
        }
        #endregion
    }
}
