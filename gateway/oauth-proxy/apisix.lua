local core = require "apisix.core"
local access = require("apisix.plugins.oauth_proxy.access")

local schema = {
    type = "object",
    properties = {
        encryption_key = {
            type = "string",
            minLength = 64,
            maxLength = 64
        },
        cookie_name_prefix = {
            type = "string",
            minLength = 1,
            maxLength = 20
        }
    },
    required = {
        "encryption_key",
        "cookie_name_prefix"
    }
}

local _M = {
    version = 1.0,
    priority = 1000,
    name = "oauth-proxy",
    schema = schema,
}

function _M.check_schema(conf)
    return core.schema.check(schema, conf)
end

function _M.access(conf, ctx)
    access.run(conf)
end

return _M
