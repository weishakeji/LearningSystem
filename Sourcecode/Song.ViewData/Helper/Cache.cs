using System;
using System.Runtime.Caching;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Data.HashFunction.FNV;
using System.Data.HashFunction;

namespace Song.ViewData.Helper
{
    /// <summary>
    /// 缓存管理接口（泛型版）
    /// </summary>
    public interface ICacheManager
    {
        /// <summary>
        /// 创建缓存键
        /// </summary>
        /// <param name="key"></param>
        /// <returns>哈希加密后的字符串</returns>
        string CreateKey(string key);
        /// <summary>设置缓存（绝对过期）</summary>
        void Set<T>(string key, T value, TimeSpan expiry);
        /// <summary>设置缓存（过期时间）</summary>
        /// <param name="key"></param>
        /// <param name="value"></param>
        /// <param name="minute">分钟数</param>
        void Set<T>(string key, T value, int minute);

        /// <summary>获取缓存，不存在或过期返回 default(T)</summary>
        T Get<T>(string key);

        /// <summary>尝试获取缓存</summary>
        bool TryGet<T>(string key, out T value);

        /// <summary>判断是否存在且未过期</summary>
        bool Exists(string key);

        /// <summary>移除指定缓存</summary>
        void Remove(string key);

        /// <summary>获取剩余有效期（过期或不存在返回 null）</summary>
        TimeSpan? GetRemainingExpiry(string key);
    }
    public class MemoryCacheManager : ICacheManager
    {
        /// <summary>
        /// 创建缓存键
        /// </summary>
        /// <param name="key"></param>
        /// <returns>哈希加密后的字符串</returns>
        public string CreateKey(string key)
        {
            if (key == null) return string.Empty;
            IFNV1a fnv1a = FNV1aFactory.Instance.Create();
            IHashValue hashValue = fnv1a.ComputeHash(Encoding.UTF8.GetBytes(key));
            return hashValue.AsHexString();
        }
        // 使用独立命名的 MemoryCache 实例，避免和默认实例冲突
        private readonly MemoryCache _cache = MemoryCache.Default;

        public void Set<T>(string key, T value, TimeSpan expiry)
        {
            if (string.IsNullOrEmpty(key)) throw new ArgumentNullException(nameof(key));

            var policy = new CacheItemPolicy
            {
                AbsoluteExpiration = DateTimeOffset.UtcNow.Add(expiry)
            };

            // 包装一层，记录过期时间点，便于 GetRemainingExpiry
            var entry = new CacheEntry
            {
                Value = value,
                ExpireAt = DateTime.UtcNow.Add(expiry)
            };

            _cache.Set(key, entry, policy);
        }
        /// <summary>设置缓存（过期时间）</summary>
        /// <param name="key"></param>
        /// <param name="value"></param>
        /// <param name="minute">分钟数</param>
        public void Set<T>(string key, T value, int minute)
        {
            Set<T>(key, value, TimeSpan.FromMinutes(minute));
        }
        public T Get<T>(string key)
        {
            if (string.IsNullOrEmpty(key)) return default(T);
            var entry = _cache.Get(key) as CacheEntry;
            if (entry == null) return default(T);

            return entry.Value is T typed ? typed : default(T);
        }

        public bool TryGet<T>(string key, out T value)
        {
            value = default(T);
            if (string.IsNullOrEmpty(key)) return false;

            var entry = _cache.Get(key) as CacheEntry;
            if (entry == null) return false;

            if (entry.Value is T typed)
            {
                value = typed;
                return true;
            }
            return false;
        }

        public bool Exists(string key)
        {
            if (string.IsNullOrEmpty(key)) return false;
            return _cache.Contains(key);
        }

        public void Remove(string key)
        {
            if (string.IsNullOrEmpty(key)) return;
            _cache.Remove(key);
        }

        public TimeSpan? GetRemainingExpiry(string key)
        {
            var entry = _cache.Get(key) as CacheEntry;
            if (entry == null) return null;

            var remain = entry.ExpireAt - DateTime.UtcNow;
            return remain > TimeSpan.Zero ? remain : (TimeSpan?)null;
        }

        /// <summary>
        /// 内部包装类型，记录值与过期时间点
        /// </summary>
        private class CacheEntry
        {
            public object Value { get; set; }
            public DateTime ExpireAt { get; set; }
        }
    }
}
