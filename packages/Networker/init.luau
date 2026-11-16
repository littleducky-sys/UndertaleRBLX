local server = require(script.Parent.NetworkerServer)
local client = require(script.Parent.NetworkerClient)

export type Server = server.NetworkerServer
export type Client = client.NetworkerClient

return {
	server = server,
	client = client,
}
