/**
 * CacheHelper class
 * Handles caching operations
 */
public with sharing class CacheHelper {
    
    /**
     * Get value from cache
     * @param key - Cache key
     * @return Cached value
     */
    public static String getCacheValue(String key) {
        Cache.OrgPartition partition = Cache.Org.getPartition('local.cachePartition');
        return (String)partition.get(key);
    }
    
    /**
     * Put value in cache
     * @param key - Cache key
     * @param value - Value to cache
     */
    public static void putCacheValue(String key, String value) {
        Cache.OrgPartition partition = Cache.Org.getPartition('local.cachePartition');
        partition.put(key, value);
    }
    
    /**
     * Remove from cache
     * @param key - Cache key
     */
    public static void removeCacheValue(String key) {
        Cache.OrgPartition partition = Cache.Org.getPartition('local.cachePartition');
        partition.remove(key);
    }
}
