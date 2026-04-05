import { defineStore } from 'pinia'
import { ref } from 'vue'
import { supabase } from '@/lib/supabase'

export const useResourceStore = defineStore('resource', () => {
     const categories = ref([])
     const isLoading = ref(false)
     const error = ref(null)

     const fetchAllData = async () => {
          isLoading.value = true
          error.value = null

          try {
               const { data, error: supabaseError } = await supabase
                    .from('ResourceCategories')
                    .select(
                         `
          id,
          name,
          sortOrder,
          ResourceTypes (
            *,
            ImageGallery (*)
          )
        `
                    )
                    .order('sortOrder', { ascending: true })

               if (supabaseError) throw supabaseError

               categories.value = data
               return data
          } catch (e) {
               error.value = e.message
               console.error('Lỗi khi tải dữ liệu:', e.message)
               throw e
          } finally {
               isLoading.value = false
          }
     }

     const getCategoriesOnly = () => {
          return categories.value.map((cat) => ({
               id: cat.id,
               name: cat.name,
               sortOrder: cat.sortOrder,
          }))
     }

     const getResourceTypesByCategoryId = (categoryId) => {
          const category = categories.value.find((cat) => cat.id === parseInt(categoryId))
          return category
               ? category.ResourceTypes.map((item) => ({
                      id: item.id,
                      nameHtml: item.nameHtml,
                      thumbnailListUrl: item.thumbnailListUrl,
                 }))
               : []
     }

     const getResourceTypeById = (id) => {
          let result = null
          const targetId = parseInt(id)

          for (const category of categories.value) {
               const resource = category.ResourceTypes.find((rt) => rt.id === targetId)
               if (resource) {
                    result = {
                         id: resource.id,
                         categoryId: resource.categoryId,
                         nameHtml: resource.nameHtml,
                         thumbnailDetailUrl: resource.thumbnailDetailUrl,
                         soilProfileUrl: resource.soilProfileUrl,
                         descriptionHtml: resource.descriptionHtml,
                         ImageGallery: resource.ImageGallery || [],
                    }
                    break
               }
          }
          return result
     }

     return {
          categories,
          isLoading,
          error,
          fetchAllData,
          getCategoriesOnly,
          getResourceTypesByCategoryId,
          getResourceTypeById,
     }
})
