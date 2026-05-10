-- Server-side logging helper
-- Set Config.Debug = true in config.lua to enable verbose logs

function Log(category, message, src)
    if not Config.Debug then return end
    local prefix = ("[devkit_blackmarkets] [%s]"):format(category)
    if src then
        print(("%s [src:%s] %s"):format(prefix, src, message))
    else
        print(("%s %s"):format(prefix, message))
    end
end
