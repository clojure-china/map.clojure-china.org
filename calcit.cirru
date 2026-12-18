
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {} $ :default
    {} (:description "|Clojure China community map browser application") (:init-fn 'app.main/main!) (:mode :js) (:reload-fn 'app.main/reload!) (:target :browser)
      :feature-policy $ {}
      :modules $ [] |respo.calcit/ |reel.calcit/
      :type-slots $ {} $ :dispatch-op 'app.schema/Op
  :files $ {}
    'app.comp.container $ %{} 'FileEntry
      :defs $ {}
        'address $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn address (a-text a-link)
            a $ {} (:style style-link) (:href a-link) (:inner-text a-text) (:target |_blank)
          :examples $ []
          :schema $ quote $ Fn String String (-> respo.schema/Element)
        'comp-container $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-container (reel)
            let
                store $ :store reel
              div
                {} $ :style style-container
                div
                  {} $ :style style-header
                  <> "|Clojure 中文社区地图"
                div
                  {} $ :style style-hint
                  a
                    {}
                      :href |https://github.com/clojure-china/map.clojure-china.org
                      :target |_blank
                      :style style-a
                    <> "|Fork 这个页面"
                div
                  {} $ :style $ {}
                  div
                    {} $ :style style-section
                    div
                      {} $ :style style-category
                      <> "|站点"
                    div
                      {} $ :style style-resources
                      address "|Clojure 中文论坛" |http://clojure-china.org
                      address "|Clojurians.org 博客" |http://blog.clojurians.org/
                      address "|GitHub clojure-china" |https://github.com/clojure-china
                  div
                    {} $ :style style-section
                    div
                      {} $ :style style-category
                      <> "|资讯"
                    div
                      {} $ :style style-resources
                      address "|微博 @clojure-china" |http://weibo.com/clojurechina
                      address "|Twitter @clojure-china" |https://twitter.com/clojurechina
                  div
                    {} $ :style style-section
                    div
                      {} $ :style style-category
                      <> "|聊天"
                    div
                      {} $ :style style-resources
                      address "|微信群" |http://clojure-china.org/t/clojure-wechat-group/393
                      address "|QQ群 130107204" |http://qun.qq.com/
                      address "|Beary Chat" |https://clojure.bearychat.com/
                  div
                    {} $ :style style-section
                    div
                      {} $ :style style-category
                      <> "|其他"
                    div
                      {} $ :style style-resources
                      address "|百度 Clojure 贴吧" |http://tieba.baidu.com/p/3645714413
                      address "|豆瓣 Clojure 小组" |https://www.douban.com/group/159669/
                      address "|Slack clojure-china channel" |https://clojurians.slack.com/messages/clojure-china
                      address "|知乎 Clojure 标签" |https://www.zhihu.com/topic/19597039/hot
                  div $ {} $ :style style-section
          :examples $ []
          :schema $ quote $ Fn (reel.typed/State app.schema/Op app.schema/Store) (-> respo.schema/Component)
        'style-a $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def style-a
            {}
              :color $ hsl 200 40 70
              :text-decoration |none
          :examples $ []
          :schema $ quote $ Map Tag String
        'style-category $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def style-category
            {} (:font-size |32px) (:font-weight |bold) (:line-height |4)
          :examples $ []
          :schema $ quote $ Map Tag String
        'style-container $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def style-container
            {} $ :font-family "|Helvetica Neue, PingFang SC, Microsoft Yahei, 微软雅黑, STXihei, 华文细黑, sans-serif"
          :examples $ []
          :schema $ quote $ Map Tag String
        'style-header $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def style-header
            {}
              :color $ hsl 0 0 100
              :font-size |30px
              :text-align |center
              :background-color $ hsl 89 67 57
              :line-height |160px
              :height |160px
          :examples $ []
          :schema $ quote $ Map Tag String
        'style-hint $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def style-hint
            {} (:text-align |center) (:font-size |12px) (:line-height |3)
              :background-color $ hsl 120 40 92
          :examples $ []
          :schema $ quote $ Map Tag String
        'style-link $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def style-link
            {} (:line-height |2.4) (:font-size |18px) (:text-decoration |none) (:display |block)
          :examples $ []
          :schema $ quote $ Map Tag String
        'style-resources $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def style-resources
            {} $ :padding-left |40px
          :examples $ []
          :schema $ quote $ Map Tag String
        'style-section $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def style-section
            {} (:margin |auto) (:padding |40px) (:max-width |400px)
          :examples $ []
          :schema $ quote $ Map Tag String
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.container
          :require
            respo.util.format :refer $ hsl
            respo.core :refer $ defcomp <> div a
    'app.config $ %{} 'FileEntry
      :defs $ {}
        'cdn? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def cdn?
            = |true $
              get-env |cdn
              , .unwrap-or |false
          :examples $ []
          :schema $ quote Bool
        'dev? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def dev?
            = |dev $
              get-env |mode
              , .unwrap-or |release
          :examples $ []
          :schema $ quote Bool
        'site $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def site
            {} (:dev-ui |http://localhost:8100/main-fonts.css) (:release-ui |http://cdn.tiye.me/favored-fonts/main-fonts.css)
              :cdn-url |https://cos-sh.tiye.me/clojure-china/map.clojure-china.org/
              :title "|Clojure 中文社区地图, ClojureScript, 函数式编程"
              :icon |http://cdn.tiye.me/logo/cljs.png
              :storage-key |map.clj.im
          :examples $ []
          :schema $ quote $ Map Tag String
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.config
    'app.main $ %{} 'FileEntry
      :defs $ {}
        '*reel $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *reel
            typed/State :base schema/store :store schema/store :records ([]) :pointer None :stopped? false :display? false :merged? false
          :examples $ []
          :schema $ quote $ Ref (typed/State schema/Op schema/Store)
        'dispatch! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn dispatch! (op)
            when config/dev? $ println |Dispatch: op
            dispatch-resolved! op
          :examples $ []
          :schema $ quote $ Fn schema/Op (-> Unit) (:features :io :state)
        'dispatch-resolved! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn dispatch-resolved! (op)
            reset! *reel $ match op
              (reel.typed/Control control) (typed/apply-control updater @*reel control)
              (app.schema/Op action)
                typed/record-op updater @*reel action (generate-id!) (now-ms)
            render-app!
          :examples $ []
          :schema $ quote $ Fn schema/ResolvedOp (-> Unit) (:features :io :js-ffi :state)
        'main! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn main! ()
            println "|Running mode:" $ if config/dev? |dev |release
            render-app!
            listen-devtools! |a on-control!
            match
              browser/storage-get $
                get config/site :storage-key
                , .unwrap
              (:some raw)
                dispatch! $ schema/Op :hydrate-storage $ schema/decode-store-text raw
              (:none) &unit
            browser/add-event-listener! |beforeunload $ fn (event) (persist-storage!)
            browser/set-interval! persist-storage! 60000
            println "|App started."
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'mount-target $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def mount-target
            .unwrap $ dom/query-selector |.app
          :examples $ []
          :schema $ quote respo.dom/DomElement
        'on-control! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn on-control! (control)
            when config/dev? $ println |Dispatch: control
            dispatch-resolved! control
          :examples $ []
          :schema $ quote $ Fn typed/Control (-> Unit) (:features :io :state)
        'persist-storage! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn persist-storage! ()
            browser/storage-set!
                get config/site :storage-key
                , .unwrap
              format-cirru-edn $ :store @*reel
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :js-ffi :state)
        'reload! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn reload! ()
            if (js-nullish? build-errors)
              do (clear-cache!)
                reset! *reel $ typed/refresh updater @*reel schema/store
                render-app!
                (js-cast hud! (Fn String String (-> Unit)))
                  , |ok~ |Ok
              (js-cast hud! (Fn String (JsNullish JsObject) (-> Unit)))
                , |error build-errors
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn render-app! ()
            render-with! mount-target
              fn () $ comp-container @*reel
              , dispatch!
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.main
          :require
            respo.core :refer $ render-with! clear-cache!
            app.comp.container :refer $ comp-container
            app.updater :refer $ updater
            app.schema :as schema
            reel.util :refer $ listen-devtools!
            reel.typed :as typed
            js-ffi.browser :as browser
            js-ffi.shared :refer $ now-ms
            app.config :as config
            |./calcit.build-errors.mjs :default build-errors
            |bottom-tip :default hud!
            respo.ffi.browser :as dom
    'app.schema $ %{} 'FileEntry
      :defs $ {}
        'Op $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum Op
            :states (List Tag) String
            :content String
            :hydrate-storage app.schema/Store
          :examples $ []
          :schema $ quote EnumDef
        'ResolvedOp $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion ResolvedOp Op reel.typed/Control
          :examples $ []
          :schema $ quote UnionDef
        'StateValue $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion StateValue Bool Number String Tag (List StateValue) (Map respo.schema/CoordKey StateValue)
          :examples $ []
        'Store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct Store
            :states $ Map respo.schema/CoordKey StateValue
            :content String
          :examples $ []
          :schema $ quote StructDef
        'decode-store $ %{} 'CodeEntry
          :doc "|Restore legacy Maps or parsed Struct archives by validating named fields into the current Store constructor. The single struct-to-map conversion is an actual archive boundary, not a type assertion; unrelated legacy keys remain ignored."
          :code $ quote $ defn decode-store (raw)
            let
                fields $ if (map? raw) raw $ match (try-struct->map raw)
                  (:some fields-map) fields-map
                  (:none) (raise |Saved-store-must-be-a-Map-or-Struct)
              decode-map-as
                {}
                  :states $ .unwrap $ get fields :states
                  :content $ .unwrap $ get fields :content
                , Store
          :examples $ []
          :schema $ quote $ Fn Dynamic (-> Store) (:open :decode)
          :tests $ [] $ %{} 'TestEntry (:name |legacy-map-and-struct-archive)
            :code $ quote $ let
                decoded $ decode-store $ {}
                  :states $ {}
                  :content "|历史存档 🐈"
                  :unused |legacy-extra
                restored $ decode-store-text $ format-cirru-edn decoded
              assert= "|历史存档 🐈" $ :content decoded
              assert= "|历史存档 🐈" $ :content restored
              assert= ({}) (:states restored)
        'decode-store-text $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn decode-store-text (raw)
            match (try-parse-cirru-edn-as raw Store)
              (:ok store-val) store-val
              (:err _)
                match
                  try-parse-cirru-edn-as raw $ Map Tag app.schema/StateValue
                  (:ok map-val) (decode-store map-val)
                  (:err msg)
                    raise $ str "|Failed to parse saved store: " msg
          :examples $ []
          :schema $ quote $ Fn String (-> Store) (:open :decode)
        'store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def store
            Store :states ({}) :content |
          :examples $ []
          :schema $ quote Store
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.schema
    'app.updater $ %{} 'FileEntry
      :defs $ {} $ 'updater
        %{} 'CodeEntry (:doc |)
          :code $ quote $ defn updater (store op op-id op-time)
            match op
              (:states cursor data)
                struct-with store $ :states $ decode-map-as
                  update-state-tree (:states store) cursor data
                  Map respo.schema/CoordKey app.schema/StateValue
              (:content content)
                struct-with store $ :content content
              (:hydrate-storage data) data
          :examples $ []
          :schema $ quote $ Fn app.schema/Store app.schema/Op String Number (-> app.schema/Store) (:features :js-ffi)
          :tests $ [] $ %{} 'TestEntry (:name |cursor-preserves-content)
            :code $ quote $ let
                base $ app.schema/Store :states ({}) :content |keep
                next $ updater base
                  app.schema/Op :states ([] :editor) |draft
                  , |test 0
              assert= |keep $ :content next
              assert= |draft $ match
                .get (:states next) :editor
                (:some branch)
                  match branch
                    (Map m)
                      match (.get m :data)
                        (:some v)
                          match v
                            (String s) s
                            _ $ raise "|Expected String :data"
                        (:none) (raise "|Expected :data")
                    _ $ raise "|Expected editor Map"
                (:none) (raise "|Expected :editor")
              assert= ({}) (:states base)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.updater
          :require $ respo.cursor :refer $ update-state-tree
