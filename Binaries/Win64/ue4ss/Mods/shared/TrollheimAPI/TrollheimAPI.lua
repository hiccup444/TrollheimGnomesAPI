local api = require("TrollheimAPI.core").api
require("TrollheimAPI.lifecycle")
require("TrollheimAPI.gameplay")
api.version = "1.0.0"
api.referenceBuild = 27233514
api.settings = require("TrollheimAPI.settings")
api.events = require("TrollheimAPI.events")
api.worldData = require("TrollheimAPI.world_data")
api.scope = require("TrollheimAPI.scope")
api.observe = require("TrollheimAPI.observe")
return api
