local cache: Cache = {
    Stores = {},
    States = {},
    Watchers = {},
    Elements = {},
}

type Cache = {
    Stores: {},
    States: {},
    Watchers: {},
    Elements: {
        [Instance]: {
            Reactive: {
                [string]: {
                    Unsubscribe: () -> (),
                    Dep: {},
                },
            },
            Events: {
                [string]: {
                    Function: (...any) -> (),
                    Connection: RBXScriptConnection,
                },
            },
            Modes: {},
        },
    },
}

function cache:DispatchWatchers()
    for _, watcher in cache.Watchers do
        watcher()
    end
end

return cache
